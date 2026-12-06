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
const IS_DEV = import.meta.env.DEV;

function withTimeout<T>(promise: Promise<T>, ms: number, timeoutError: string): Promise<T> {
  return new Promise<T>((resolve, reject) => {
    const timeoutId = setTimeout(() => reject(new Error(timeoutError)), ms);
    promise.then(
      (val) => { clearTimeout(timeoutId); resolve(val); },
      (err) => { clearTimeout(timeoutId); reject(err); }
    );
  });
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
    } catch {
      setIsAdmin(false);
      return false;
    } finally {
      setAdminLoading(false);
    }
  }, []);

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
            if (IS_DEV) {
              setMfaEnrolled(true);
              setMfaVerified(true);
            }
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
      if (!mounted) return;
      if (session?.user) {
        const adminUser = { id: session.user.id, email: session.user.email || '' };
        setUser(adminUser);
        checkAdmin(session.user.id);
        if (IS_DEV) {
          setMfaEnrolled(true);
          setMfaVerified(true);
        }
      } else {
        setUser(null);
        setIsAdmin(false);
        setAdminLoading(false);
        setMfaEnrolled(false);
        setMfaVerified(false);
      }
      setLoading(false);
    });

    return () => {
      mounted = false;
      subscription.unsubscribe();
    };
  }, [checkAdmin]);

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
        if (IS_DEV) {
          setMfaEnrolled(true);
          setMfaVerified(true);
          return { success: true, requiresMfa: false };
        }
        return { success: true, requiresMfa: true };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [checkAdmin]);

  const enrollMfa = useCallback(async () => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      const { data, error } = await withTimeout(
        supabase.auth.mfa.enroll({
          factorType: 'totp',
          issuer: 'İzgören Akademi',
          friendlyName: user.email,
        }),
        TIMEOUT_MS,
        'MFA kaydı zaman aşımına uğradı'
      );
      if (error) throw error;
      const totp = data.totp as any;
      return {
        success: true,
        qrCode: totp?.qr_code,
        secret: totp?.secret,
        factorId: totp?.id
      };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'MFA kaydı başarısız' };
    } finally {
      setMfaLoading(false);
    }
  }, [user]);

  const verifyMfa = useCallback(async (code: string, providedFactorId?: string) => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      const { data: factors, error: listError } = await withTimeout(
        supabase.auth.mfa.listFactors(),
        TIMEOUT_MS,
        'MFA faktör listesi alınamadı'
      );
      if (listError) throw listError;

      const totpFactor = factors.totp?.find(f => f.id === providedFactorId) || factors.totp?.[0];
      if (!totpFactor) {
        return { success: false, error: 'MFA faktörü bulunamadı' };
      }

      const { data: challengeData, error: challengeError } = await withTimeout(
        supabase.auth.mfa.challenge({ factorId: totpFactor.id }),
        TIMEOUT_MS,
        'Challenge oluşturulamadı'
      );
      if (challengeError) throw challengeError;

      const { error: verifyError } = await withTimeout(
        supabase.auth.mfa.challengeAndVerify({
          factorId: totpFactor.id,
          challengeId: (challengeData as any)?.challengeId,
          code,
        } as any),
        TIMEOUT_MS,
        'Doğrulama zaman aşımına uğradı'
      );
      if (verifyError) throw verifyError;

      const { data: aalData } = await withTimeout(
        supabase.auth.mfa.getAuthenticatorAssuranceLevel(),
        TIMEOUT_MS,
        'AAL seviyesi alınamadı'
      );
      const verified = aalData?.currentLevel === 'aal2';
      setMfaVerified(verified);
      setMfaEnrolled(true);
      return { success: verified, error: verified ? undefined : 'Doğrulama başarısız' };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Doğrulama hatası' };
    } finally {
      setMfaLoading(false);
    }
  }, [user]);

  const challengeMfa = useCallback(async () => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      const { data: factors, error: listError } = await withTimeout(
        supabase.auth.mfa.listFactors(),
        TIMEOUT_MS,
        'MFA faktör listesi alınamadı'
      );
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
      return { success: false, error: err instanceof Error ? err.message : 'Challenge hatası' };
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