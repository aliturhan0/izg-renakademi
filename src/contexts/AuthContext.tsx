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
  enrollMfa: () => Promise<{ success: boolean; error?: string; qrCode?: string | null; secret?: string; alreadyVerified?: boolean }>;
  verifyMfa: (code: string) => Promise<{ success: boolean; error?: string }>;
  challengeMfa: () => Promise<{ success: boolean; error?: string }>;
  logout: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | null>(null);

const TIMEOUT_MS = 8000;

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

  // Check admin profile - returns true if admin profile exists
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

  // Check MFA enrollment status
  const checkMfaEnrolled = useCallback(async () => {
    try {
      const { data, error } = await supabase.auth.mfa.listFactors();
      if (error) throw error;
      const hasTotp = data.totp?.some(f => f.status === 'verified') ?? false;
      setMfaEnrolled(hasTotp);
      return hasTotp;
    } catch (err) {
      console.error('MFA check error:', err);
      setMfaEnrolled(false);
      return false;
    }
  }, []);

  // Initial session + auth listener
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
        // Synchronously verify admin profile BEFORE returning success
        const hasAdmin = await checkAdmin(data.user.id);
        if (!hasAdmin) {
          await supabase.auth.signOut();
          setUser(null);
          setIsAdmin(false);
          return { success: false, error: 'Admin yetkisi bulunamadı (admin_profiles kaydı eksik)' };
        }
        // Check MFA enrollment
        const enrolled = await checkMfaEnrolled();
        setMfaVerified(false);
        return { success: true, requiresMfa: enrolled };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [checkAdmin, checkMfaEnrolled]);

  const enrollMfa = useCallback(async () => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      // Check existing factors first (with timeout)
      const { data: factors, error: listError } = await withTimeout(
        supabase.auth.mfa.listFactors(),
        TIMEOUT_MS,
        'MFA faktör listesi alınamadı'
      );
      if (listError) throw listError;

      // If verified TOTP factor already exists, don't enroll again - proceed to challenge/verify
      const verifiedTotp = factors.totp?.find(f => (f.status as string) === 'verified');
      if (verifiedTotp) {
        return { success: true, qrCode: null, secret: undefined, alreadyVerified: true };
      }

      // Unenroll any unverified TOTP factors before enrolling new one
      const unverifiedTotp = factors.totp?.find(f => (f.status as string) === 'unverified');
      if (unverifiedTotp) {
        const { error: unenrollError } = await withTimeout(
          supabase.auth.mfa.unenroll({ factorId: unverifiedTotp.id }),
          TIMEOUT_MS,
          'Eski MFA faktörü silinemedi'
        );
        if (unenrollError) throw unenrollError;
      }

      // Try enroll with unique friendlyName to avoid "already exists" race condition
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
        // If "already exists" error, retry once with unique name
        if (error.message?.includes('already exists') && attempt === 0) continue;
        throw error;
      }
      if (enrollError) throw enrollError;

      // data.totp contains { qr_code, secret, uri }
      return {
        success: true,
        qrCode: enrollData.totp?.qr_code,
        secret: enrollData.totp?.secret
      };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'MFA kaydı başarısız' };
    } finally {
      setMfaLoading(false);
    }
  }, [user]);

  const verifyMfa = useCallback(async (code: string) => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };
    setMfaLoading(true);
    try {
      // First list factors to get the factor ID (with timeout)
      const { data: factors, error: listError } = await withTimeout(
        supabase.auth.mfa.listFactors(),
        TIMEOUT_MS,
        'MFA faktör listesi alınamadı'
      );
      if (listError) throw listError;

      const totpFactor = factors.totp?.find(f => f.status === 'verified' || f.status === 'unverified');
      if (!totpFactor) {
        return { success: false, error: 'MFA faktörü bulunamadı' };
      }

      // Verify the factor (this completes enrollment if unverified, or challenges if verified)
      const { error } = await withTimeout(
        supabase.auth.mfa.challengeAndVerify({
          factorId: totpFactor.id,
          code,
        }),
        TIMEOUT_MS,
        'Doğrulama zaman aşımına uğradı'
      );
      if (error) throw error;

      // Check AAL level using getAuthenticatorAssuranceLevel (with timeout)
      const { data } = await withTimeout(
        supabase.auth.mfa.getAuthenticatorAssuranceLevel(),
        TIMEOUT_MS,
        'AAL seviyesi alınamadı'
      );
      const verified = data?.currentLevel === 'aal2';
      setMfaVerified(verified);
      if (!verified) {
        return { success: false, error: 'Doğrulama başarısız, lütfen tekrar deneyin' };
      }
      // Update enrolled status and refresh session
      setMfaEnrolled(true);
      await checkMfaEnrolled();
      return { success: true };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Doğrulama hatası' };
    } finally {
      setMfaLoading(false);
    }
  }, [user, checkMfaEnrolled]);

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

      const totpFactor = factors.totp?.find(f => f.status === 'verified');
      if (!totpFactor) {
        return { success: false, error: 'Doğrulanmış MFA faktörü bulunamadı' };
      }

      const { error } = await withTimeout(
        supabase.auth.mfa.challenge({ factorId: totpFactor.id }),
        TIMEOUT_MS,
        'Challenge oluşturulamadı'
      );
      if (error) throw error;

      // Challenge created, now user needs to provide code via verifyMfa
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