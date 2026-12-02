import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import { useNavigate, useLocation } from 'react-router-dom';

export function useAdminAuth() {
  const [user, setUser] = useState<{ id: string; email: string } | null>(null);
  const [loading, setLoading] = useState(true);
  const navigate = useNavigate();
  const location = useLocation();

  useEffect(() => {
    let mounted = true;

    const initAuth = async () => {
      // First check localStorage for immediate UI
      const stored = localStorage.getItem('izgoren_admin');
      if (stored) {
        try {
          const parsed = JSON.parse(stored);
          setUser(parsed);
        } catch {
          localStorage.removeItem('izgoren_admin');
        }
      }

      // Then restore actual Supabase session
      const { data: { session } } = await supabase.auth.getSession();

      if (mounted) {
        if (session?.user) {
          const adminUser = { id: session.user.id, email: session.user.email || '' };
          setUser(adminUser);
          localStorage.setItem('izgoren_admin', JSON.stringify(adminUser));
        } else {
          setUser(null);
          localStorage.removeItem('izgoren_admin');
        }
        setLoading(false);
      }
    };

    initAuth();

    // Listen for auth state changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (mounted) {
        if (session?.user) {
          const adminUser = { id: session.user.id, email: session.user.email || '' };
          setUser(adminUser);
          localStorage.setItem('izgoren_admin', JSON.stringify(adminUser));
        } else {
          setUser(null);
          localStorage.removeItem('izgoren_admin');
        }
        setLoading(false);
      }
    });

    return () => {
      mounted = false;
      subscription.unsubscribe();
    };
  }, []);

  const login = useCallback(async (email: string, password: string) => {
    setLoading(true);
    try {
      const { data, error } = await supabase.auth.signInWithPassword({
        email,
        password,
      });

      if (error) throw error;

      if (data.user) {
        const adminUser = { id: data.user.id, email: data.user.email || '' };
        setUser(adminUser);
        localStorage.setItem('izgoren_admin', JSON.stringify(adminUser));
        navigate('/admin');
        return { success: true };
      }
      throw new Error('Giriş başarısız');
    } catch (err) {
      return { success: false, error: err instanceof Error ? err.message : 'Giriş hatası' };
    } finally {
      setLoading(false);
    }
  }, [navigate]);

  const logout = useCallback(async () => {
    await supabase.auth.signOut();
    setUser(null);
    localStorage.removeItem('izgoren_admin');
    navigate('/admin/login');
  }, [navigate]);

  const requireAuth = useCallback(() => {
    if (!user && location.pathname !== '/admin/login') {
      navigate('/admin/login');
      return false;
    }
    return true;
  }, [user, location.pathname, navigate]);

  return { user, loading, login, logout, requireAuth };
}