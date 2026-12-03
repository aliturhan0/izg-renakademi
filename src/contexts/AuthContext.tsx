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
  login: (email: string, password: string) => Promise<{ success: boolean; error?: string }>;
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
        return { success: true };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [checkAdmin]);

  const logout = useCallback(async () => {
    await supabase.auth.signOut();
    setUser(null);
    setIsAdmin(false);
  }, []);

  return (
    <AuthContext.Provider value={{ user, loading, isAdmin, adminLoading, login, logout }}>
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