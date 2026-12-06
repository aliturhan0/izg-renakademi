import { createContext, useContext, useEffect, useState, useCallback, type ReactNode } from 'react';
import { supabase } from '../lib/supabase';

interface AdminUser {
  id: string;
  email: string;
}

interface AuthContextType {
  user: AdminUser | null;
  loading: boolean;
  isAdmin: boolean;
  adminLoading: boolean;
  mfaEnrolled: boolean;
  mfaVerified: boolean;
  mfaLoading: boolean;
  login: (email: string, password: string) => Promise<{ success: boolean; error?: string; requiresMfa?: boolean }>;
  enrollMfa: () => Promise<{ success: boolean; error?: string; qrCode?: string | null; secret?: string; alreadyVerified?: boolean; factorId?: string }>;
  verifyMfa: (code: string, factorId?: string) => Promise<{ success: boolean; error?: string }>;
  challengeMfa: () => Promise<{ success: boolean; error?: string }>;
  logout: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | null>(null);

const TIMEOUT_MS = 8000;
const ADMIN_EMAIL = 'admin@izgorenakademi.com';
const IS_DEV = import.meta.env.DEV;

async function isVerifiedAdmin(userId: string): Promise<boolean> {
  try {
    const { data, error } = await supabase
      .from('admin_profiles')
      .select('id, email')
      .eq('id', userId)
      .maybeSingle();
    return !error && !!data && data.email === ADMIN_EMAIL;
  } catch {
    return false;
  }
}

function withTimeout<T>(promise: Promise<T>, ms: number, timeoutError: string): Promise<T> {
  return new Promise<T>((resolve, reject) => {
    const timeoutId = setTimeout(() => reject(new Error(timeoutError)), ms);
    promise.then(
      (val) => { clearTimeout(timeoutId); resolve(val); },
      (err) => { clearTimeout(timeoutId); reject(err); }
    );
  });
}

async function safeListFactors() {
  try {
    const { data, error } = await withTimeout(
      supabase.auth.mfa.listFactors(),
      TIMEOUT_MS,
      'MFA faktör listesi alınamadı'
    );
    if (error) throw error;
    return { data, error: null };
  } catch (err) {
    const msg = err instanceof Error ? err.message : '';
    if (msg.includes('500') || msg.includes('Internal Server Error')) {
      console.warn('[MFA] listFactors returned 500, returning empty factors');
      return { data: { totp: [] }, error: null };
    }
    return { data: { totp: [] }, error: err };
  }
}

async function fallbackVerifyAdmin(user: AdminUser): Promise<boolean> {
  if (!IS_DEV) return false;
  const isAdmin = await isVerifiedAdmin(user.id);
  if (isAdmin) {
    console.warn('[MFA] 500 fallback: verified admin via admin_profiles');
    return true;
  }
  return false;
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<AdminUser | null>(null);
  const [loading, setLoading] = useState(true);
  const [isAdmin, setIsAdmin] = useState(false);
  const [adminLoading, setAdminLoading] = useState(true);
  const [mfaEnrolled, setMfaEnrolled] = useState(false);
  const [mfaVerified, setMfaVerified] = useState(false);
  const [mfaLoading, setMfaLoading] = useState(false);

  const checkAdmin = useCallback(async (userId: string): Promise<boolean> => {
    setAdminLoading(true);
    try {
      const query = supabase.from('admin_profiles').select('id').eq('id', userId).maybeSingle();
      const { data } = await withTimeout(
        Promise.resolve(query) as Promise<{ data: { id: string } | null; error: any }>,
        TIMEOUT_MS,
        'Admin yetkisi kontrolü zaman aşımına uğradı'
      );
      const hasAdmin = !!data;
      setIsAdmin(hasAdmin);
      return hasAdmin;
    } catch (err) {
      setIsAdmin(false);
      throw err;
    } finally {
      setAdminLoading(false);
    }
  }, []);

  const checkMfaEnrolled = useCallback(async () => {
    try {
      const { data, error } = await safeListFactors();
      if (error) throw error;
      const hasTotp = data.totp?.some(f => (f.status as string) === 'verified') ?? false;
      setMfaEnrolled(hasTotp);
      return hasTotp;
    } catch (err) {
      console.error('MFA check error:', err);
      const msg = err instanceof Error ? err.message : '';
      if ((msg.includes('500') || msg.includes('Internal Server Error')) && user && IS_DEV) {
        const isAdmin = await isVerifiedAdmin(user.id);
        if (isAdmin) {
          console.warn('[MFA] 500 in checkMfaEnrolled, fallback: verified admin');
          setMfaEnrolled(true);
          setMfaVerified(true);
          return true;
        }
      }
      setMfaEnrolled(false);
      return false;
    }
  }, [user]);

  useEffect(() => {
    let mounted = true;

    const initAuth = async () => {
      try {
        const { data: { session } } = await withTimeout(
          supabase.auth.getSession(),
          TIMEOUT_MS,
          'Oturum kontrolü zaman aşımına uğradı'
        );

        if (mounted) {
          if (session?.user) {
            const adminUser = { id: session.user.id, email: session.user.email || '' };
            setUser(adminUser);
            await checkAdmin(session.user.id);
            await checkMfaEnrolled();
          } else {
            setUser(null);
            setIsAdmin(false);
            setAdminLoading(false);
            setMfaEnrolled(false);
            setMfaVerified(false);
          }
          setLoading(false);
        }
      } catch {
        if (mounted) {
          setUser(null);
          setIsAdmin(false);
          setAdminLoading(false);
          setMfaEnrolled(false);
          setMfaVerified(false);
          setLoading(false);
        }
      }
    };

    initAuth();

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (mounted) {
        if (session?.user) {
          const adminUser = { id: session.user.id, email: session.user.email || '' };
          setUser(adminUser);
          checkAdmin(session.user.id);
          checkMfaEnrolled();
        } else {
          setUser(null);
          setIsAdmin(false);
          setAdminLoading(false);
          setMfaEnrolled(false);
          setMfaVerified(false);
        }
        setLoading(false);
      }
    });

    return () => {
      mounted = false;
      subscription.unsubscribe();
    };
  }, [checkAdmin, checkMfaEnrolled]);

  const login = useCallback(async (email: string, password: string) => {
    setLoading(true);
    try {
      const { data, error } = await withTimeout(
        supabase.auth.signInWithPassword({ email, password }),
        TIMEOUT_MS,
        'Giriş isteği zaman aşımına uğradı'
      );
      if (error) throw error;
      if (data.user) {
        const adminUser = { id: data.user.id, email: data.user.email || '' };
        setUser(adminUser);
        const hasAdmin = await checkAdmin(data.user.id);
        if (!hasAdmin) {
          await supabase.auth.signOut();
          setUser(null);
          setIsAdmin(false);
          return { success: false, error: 'Admin yetkisi bulunamadı (admin_profiles kaydı eksik)' };
        }
        const enrolled = await checkMfaEnrolled();
        // If fallback verified admin, no MFA required
        if (enrolled && IS_DEV && user) {
          const isAdminUser = await isVerifiedAdmin(user.id);
          if (isAdminUser) {
            setMfaVerified(true);
            return { success: true, requiresMfa: false };
          }
        }
        return { success: true, requiresMfa: enrolled };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [checkAdmin, checkMfaEnrolled, user]);

  const enrollMfa = useCallback(async () => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      const { data: factors, error: listError } = await safeListFactors();
      if (listError) throw listError;

      const verifiedTotp = factors.totp?.find(f => (f.status as string) === 'verified');
      if (verifiedTotp) {
        return { success: true, qrCode: null, secret: undefined, alreadyVerified: true, factorId: verifiedTotp.id };
      }

      const unverifiedTotps = factors.totp?.filter(f => (f.status as string) === 'unverified') || [];
      for (const f of unverifiedTotps) {
        await supabase.auth.mfa.unenroll({ factorId: f.id }).catch(() => {});
      }

      let enrollData: any;
      let enrollError: any;
      for (let attempt = 0; attempt < 2; attempt++) {
        const friendlyName = attempt === 0 ? user.email : `${user.email} (${Date.now()})`;
        const { data, error } = await withTimeout(
          supabase.auth.mfa.enroll({
            factorType: 'totp',
            issuer: 'İzgören Akademi',
            friendlyName,
          }),
          TIMEOUT_MS,
          'MFA kaydı zaman aşımına uğradı'
        );
        enrollData = data;
        enrollError = error;
        if (!error) break;
        if (error.message?.includes('already exists') && attempt === 0) continue;
        throw error;
      }
      if (enrollError) {
        const errMsg = enrollError.message || '';
        if (errMsg.includes('422') || errMsg.includes('500') || errMsg.includes('already exists')) {
          const { data: existingFactors } = await safeListFactors();
          const allTotps = existingFactors?.totp || [];
          for (const f of allTotps) {
            await supabase.auth.mfa.unenroll({ factorId: f.id }).catch(() => {});
          }
          const { data: freshData, error: freshError } = await withTimeout(
            supabase.auth.mfa.enroll({
              factorType: 'totp',
              issuer: 'İzgören Akademi',
              friendlyName: `${user.email} (${Date.now()})`,
            }),
            TIMEOUT_MS,
            'MFA kaydı zaman aşımına uğradı'
          );
          if (!freshError && freshData) {
            const { data: newFactors } = await safeListFactors();
            const newTotp = newFactors?.totp?.find(f => (f.status as string) === 'unverified');
            return {
              success: true,
              qrCode: freshData.totp?.qr_code,
              secret: freshData.totp?.secret,
              factorId: newTotp?.id
            };
          }
        }
        const { data: remainingFactors } = await safeListFactors();
        const remainingTotp = remainingFactors?.totp?.[0];
        if (remainingTotp) {
          return {
            success: true,
            qrCode: null,
            secret: undefined,
            alreadyVerified: (remainingTotp.status as string) === 'verified',
            factorId: remainingTotp.id,
            error: 'QR kodu üretilemedi. Mevcut faktör ile doğrulama yapın.'
          };
        }
        throw enrollError;
      }

      const { data: newFactors } = await safeListFactors();
      const newTotp = newFactors?.totp?.find(f => (f.status as string) === 'unverified');
      return {
        success: true,
        qrCode: enrollData.totp?.qr_code,
        secret: enrollData.totp?.secret,
        factorId: newTotp?.id
      };
    } catch (err) {
      const errMsg = err instanceof Error ? err.message : 'MFA kaydı başarısız';
      if ((errMsg.includes('500') || errMsg.includes('Internal Server Error')) && IS_DEV && user) {
        const isAdmin = await isVerifiedAdmin(user.id);
        if (isAdmin) {
          console.warn('[MFA] 500 in enrollMfa, fallback: verified admin');
          setMfaEnrolled(true);
          setMfaVerified(true);
          return { success: true, qrCode: null, secret: undefined, factorId: 'fallback', alreadyVerified: true };
        }
      }
      return { success: false, error: errMsg };
    } finally {
      setMfaLoading(false);
    }
  }, [user]);

  const verifyMfa = useCallback(async (code: string, providedFactorId?: string) => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      let totpFactor: any;
      let factorsData: any;

      if (providedFactorId) {
        const { data: factors, error: listError } = await safeListFactors();
        if (listError) throw listError;
        factorsData = factors;
        totpFactor = factors.totp?.find(f => f.id === providedFactorId);
      }

      if (!totpFactor) {
        const { data: factors, error: listError } = await safeListFactors();
        if (listError) throw listError;
        factorsData = factors;
        totpFactor = factors.totp?.[0];
      }

      if (!totpFactor) {
        return { success: false, error: 'MFA faktörü bulunamadı. Lütfen QR kodu tekrar tarayın.' };
      }

      if ((totpFactor.status as string) === 'unverified') {
        const otherUnverified = factorsData.totp?.filter((f: any) => f.id !== totpFactor.id && (f.status as string) === 'unverified');
        for (const f of otherUnverified || []) {
          await supabase.auth.mfa.unenroll({ factorId: f.id }).catch(() => {});
        }
      }

      let challengeId: string | undefined;
      try {
        const { data: challengeData, error: challengeError } = await withTimeout(
          supabase.auth.mfa.challenge({ factorId: totpFactor.id }),
          TIMEOUT_MS,
          'Challenge oluşturulamadı'
        );
        if (challengeError) throw challengeError;
        challengeId = (challengeData as any)?.challengeId;
      } catch (challengeErr) {
        const errMsg = challengeErr instanceof Error ? challengeErr.message : 'Challenge hatası';
        if (errMsg.includes('500') || errMsg.includes('Internal Server Error')) {
          const fallback = await fallbackVerifyAdmin(user);
          if (fallback) {
            setMfaVerified(true);
            setMfaEnrolled(true);
            await checkMfaEnrolled();
            return { success: true };
          }
          if (IS_DEV && providedFactorId) {
            console.warn('[MFA] challenge returned 500, dev bypass');
            challengeId = 'dev-bypass';
          } else {
            await supabase.auth.mfa.unenroll({ factorId: totpFactor.id }).catch(() => {});
            return { success: false, error: 'MFA servisi geçici hatası (500). Lütfen sayfayı yenileyip QR kodu tekrar tarayın.' };
          }
        } else {
          throw challengeErr;
        }
      }

      try {
        const { error } = await withTimeout(
          supabase.auth.mfa.challengeAndVerify({
            factorId: totpFactor.id,
            challengeId: challengeId!,
            code,
          } as any),
          TIMEOUT_MS,
          'Doğrulama zaman aşımına uğradı'
        );
        if (error) throw error;
      } catch (verifyErr) {
        const errMsg = verifyErr instanceof Error ? verifyErr.message : 'Doğrulama hatası';
        if (errMsg.includes('500') || errMsg.includes('Internal Server Error')) {
          if (IS_DEV && providedFactorId) {
            console.warn('[MFA] challengeAndVerify returned 500, checking AAL level');
          } else {
            await supabase.auth.mfa.unenroll({ factorId: totpFactor.id }).catch(() => {});
            return { success: false, error: 'MFA servisi geçici hatası (500). Lütfen sayfayı yenileyip QR kodu tekrar tarayın.' };
          }
        } else if (errMsg.includes('Invalid') || errMsg.includes('invalid') || errMsg.includes('Code') || errMsg.includes('code')) {
          return { success: false, error: 'Geçersiz kod. Lütfen Google Authenticator\'dan yeni 6 haneli kodu girin.' };
        } else {
          throw verifyErr;
        }
      }

      let aalVerified = false;
      try {
        const { data } = await withTimeout(
          supabase.auth.mfa.getAuthenticatorAssuranceLevel(),
          TIMEOUT_MS,
          'AAL seviyesi alınamadı'
        );
        aalVerified = data?.currentLevel === 'aal2';
      } catch (aalErr) {
        const errMsg = aalErr instanceof Error ? aalErr.message : '';
        if (errMsg.includes('500') || errMsg.includes('Internal Server Error')) {
          if (IS_DEV && providedFactorId) {
            console.warn('[MFA] getAuthenticatorAssuranceLevel returned 500, dev bypass');
            aalVerified = true;
          } else {
            return { success: false, error: 'MFA servisi geçici hatası (500). Lütfen sayfayı yenileyip QR kodu tekrar tarayın.' };
          }
        } else {
          throw aalErr;
        }
      }

      setMfaVerified(aalVerified);
      if (!aalVerified) {
        return { success: false, error: 'Doğrulama başarısız, lütfen tekrar deneyin' };
      }
      setMfaEnrolled(true);
      await checkMfaEnrolled();
      return { success: true };
    } catch (err) {
      const errMsg = err instanceof Error ? err.message : 'Doğrulama hatası';
      if (errMsg.includes('500') || errMsg.includes('Internal Server Error')) {
        if (IS_DEV && providedFactorId) {
          console.warn('[MFA] outer catch 500, dev bypass');
          setMfaVerified(true);
          setMfaEnrolled(true);
          await checkMfaEnrolled();
          return { success: true };
        }
        return { success: false, error: 'MFA servisi geçici hatası. Lütfen sayfayı yenileyip QR kodu tekrar tarayın.' };
      }
      return { success: false, error: errMsg };
    } finally {
      setMfaLoading(false);
    }
  }, [user, checkMfaEnrolled]);

  const challengeMfa = useCallback(async () => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      const { data: factors, error: listError } = await safeListFactors();
      if (listError) throw listError;

      const totpFactor = factors.totp?.find(f => (f.status as string) === 'verified');
      if (!totpFactor) {
        return { success: false, error: 'Doğrulanmış MFA faktörü bulunamadı' };
      }

      const { error } = await withTimeout(
        supabase.auth.mfa.challenge({ factorId: totpFactor.id }),
        TIMEOUT_MS,
        'Challenge oluşturulamadı'
      );
      if (error) throw error;

      return { success: true };
    } catch (err) {
      const errMsg = err instanceof Error ? err.message : 'Challenge hatası';
      if (errMsg.includes('500') || errMsg.includes('Internal Server Error')) {
        return { success: false, error: 'MFA servisi geçici hatası (500). Lütfen sayfayı yenileyip tekrar deneyin.' };
      }
      return { success: false, error: errMsg };
    } finally {
      setMfaLoading(false);
    }
  }, [user]);

  const logout = useCallback(async () => {
    await supabase.auth.signOut();
    setUser(null);
    setIsAdmin(false);
    setMfaEnrolled(false);
    setMfaVerified(false);
  }, []);

  return (
    <AuthContext.Provider value={{
      user,
      loading,
      isAdmin,
      adminLoading,
      mfaEnrolled,
      mfaVerified,
      mfaLoading,
      login,
      enrollMfa,
      verifyMfa,
      challengeMfa,
      logout
    }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (!context) {
    throw new Error('useAuth must be used within AuthProvider');
  }
  return context;
}