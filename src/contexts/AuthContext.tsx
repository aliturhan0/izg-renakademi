import { createContext, useContext, useEffect, useState, useCallback, type ReactNode } from 'react';
import { supabase } from '../lib/supabase';

interface AdminUser {
  id: string;
  email: string;
  phone?: string;
}

interface AuthContextType {
  user: AdminUser | null;
  loading: boolean;
  isAdmin: boolean;
  adminLoading: boolean;
  otpVerified: boolean;
  otpLoading: boolean;
  otpPhone: string | null;
  login: (email: string, password: string) => Promise<{ success: boolean; error?: string; requiresOtp?: boolean; phone?: string }>;
  verifyOtp: (code: string) => Promise<{ success: boolean; error?: string }>;
  resendOtp: () => Promise<{ success: boolean; error?: string; devCode?: string }>;
  logout: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | null>(null);

const TIMEOUT_MS = 8000;
const DEV_MODE = import.meta.env.DEV;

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
  const [otpVerified, setOtpVerified] = useState(false);
  const [otpLoading, setOtpLoading] = useState(false);
  const [otpPhone, setOtpPhone] = useState<string | null>(null);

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
          } else {
            setUser(null);
            setIsAdmin(false);
            setAdminLoading(false);
          }
          setLoading(false);
        }
      } catch {
        if (mounted) {
          setUser(null);
          setIsAdmin(false);
          setAdminLoading(false);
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
        } else {
          setUser(null);
          setIsAdmin(false);
          setAdminLoading(false);
        }
        setLoading(false);
      }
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
        // Synchronously verify admin profile BEFORE returning success
        const hasAdmin = await checkAdmin(data.user.id);
        if (!hasAdmin) {
          await supabase.auth.signOut();
          setUser(null);
          setIsAdmin(false);
          return { success: false, error: 'Admin yetkisi bulunamadı (admin_profiles kaydı eksik)' };
        }
        // Generate and send OTP
        const phone = '555-123-4567'; // Dev phone - in prod get from user profile
        setOtpPhone(phone);

        // Generate 6-digit code
        const code = String(Math.floor(100000 + Math.random() * 900000));

        if (DEV_MODE) {
          // Dev mode: store code in localStorage for testing
          localStorage.setItem(`otp_${data.user.id}`, code);
          console.log('[DEV] OTP code:', code);
        }

        const { error: otpError } = await supabase.rpc('create_admin_otp', {
          p_user_id: data.user.id,
          p_phone: phone,
          p_code: code,
          p_expires_minutes: 3
        });

        if (otpError && !DEV_MODE) {
          console.error('OTP create error:', otpError);
        }

        setOtpVerified(false);
        return { success: true, requiresOtp: true, phone };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [checkAdmin]);

  const verifyOtp = useCallback(async (code: string) => {
    if (!user) return { success: false, error: 'Oturum bulunamadı' };

    setOtpLoading(true);
    try {
      if (DEV_MODE) {
        const storedCode = localStorage.getItem(`otp_${user.id}`);
        if (storedCode && storedCode === code) {
          localStorage.removeItem(`otp_${user.id}`);
          setOtpVerified(true);
          return { success: true };
        }
        return { success: false, error: 'Geçersiz kod' };
      }

      const { data, error } = await supabase.rpc('verify_admin_otp', {
        p_user_id: user.id,
        p_code: code
      });

      if (error) throw error;

      if (data?.success) {
        setOtpVerified(true);
        return { success: true };
      }

      return { success: false, error: data?.error || 'Doğrulama başarısız' };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Doğrulama hatası' };
    } finally {
      setOtpLoading(false);
    }
  }, [user]);

  const resendOtp = useCallback(async () => {
    if (!user || !otpPhone) return { success: false, error: 'Oturum bulunamadı' };

    setOtpLoading(true);
    try {
      const code = String(Math.floor(100000 + Math.random() * 900000));

      if (DEV_MODE) {
        localStorage.setItem(`otp_${user.id}`, code);
        console.log('[DEV] OTP code (resend):', code);
        return { success: true, devCode: code };
      }

      const { data, error } = await supabase.rpc('resend_admin_otp', {
        p_user_id: user.id,
        p_phone: otpPhone,
        p_expires_minutes: 3
      });

      if (error) throw error;

      return { success: true, devCode: data?.dev_code };
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Kod gönderilemedi' };
    } finally {
      setOtpLoading(false);
    }
  }, [user, otpPhone]);

  const logout = useCallback(async () => {
    await supabase.auth.signOut();
    if (user) localStorage.removeItem(`otp_${user.id}`);
    setUser(null);
    setIsAdmin(false);
    setOtpVerified(false);
    setOtpPhone(null);
  }, [user]);

  return (
    <AuthContext.Provider value={{
      user,
      loading,
      isAdmin,
      adminLoading,
      otpVerified,
      otpLoading,
      login,
      verifyOtp,
      resendOtp,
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