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

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<AdminUser | null>(null);
  const [loading, setLoading] = useState(true);
  const [isAdmin, setIsAdmin] = useState(false);
  const [adminLoading, setAdminLoading] = useState(true);

  // Check admin profile - only sets adminLoading=true on FIRST call
  const checkAdmin = useCallback(async (userId: string, isInitial = false) => {
    if (isInitial) setAdminLoading(true);
    try {
      const { data } = await supabase
        .from('admin_profiles')
        .select('id')
        .eq('id', userId)
        .maybeSingle();
      setIsAdmin(!!data);
    } catch {
      setIsAdmin(false);
    } finally {
      setAdminLoading(false);
    }
  }, []);

  // Initial session + auth listener
  useEffect(() => {
    let mounted = true;

    const initAuth = async () => {
      const { data: { session } } = await supabase.auth.getSession();

      if (mounted) {
        if (session?.user) {
          const adminUser = { id: session.user.id, email: session.user.email || '' };
          setUser(adminUser);
          await checkAdmin(session.user.id, true); // initial = true
        } else {
          setUser(null);
          setIsAdmin(false);
          setAdminLoading(false);
        }
        setLoading(false);
      }
    };

    initAuth();

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (mounted) {
        if (session?.user) {
          const adminUser = { id: session.user.id, email: session.user.email || '' };
          setUser(adminUser);
          checkAdmin(session.user.id, false); // not initial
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
      const { data, error } = await supabase.auth.signInWithPassword({ email, password });
      if (error) throw error;
      if (data.user) {
        const adminUser = { id: data.user.id, email: data.user.email || '' };
        setUser(adminUser);
        // onAuthStateChange will fire and call checkAdmin
        return { success: true };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, []);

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