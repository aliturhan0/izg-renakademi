import { Navigate, Outlet, useLocation } from 'react-router-dom';
import { useAuth } from '../../contexts/AuthContext';
import { supabase } from '../../lib/supabase';
import { useEffect, useState } from 'react';

export function RequireAdmin() {
  const { user, loading, isAdmin, adminLoading, mfaVerified } = useAuth();
  const location = useLocation();
  const [aalChecked, setAalChecked] = useState(false);
  const [isAal2, setIsAal2] = useState(false);

  // Check AAL level from session
  useEffect(() => {
    if (user) {
      const checkAal = async () => {
        try {
          const { data: { session } } = await supabase.auth.getSession();
          const aal = (session?.user as any)?.aal || 'aal1';
          setIsAal2(aal === 'aal2');
        } catch {
          setIsAal2(false);
        } finally {
          setAalChecked(true);
        }
      };
      checkAal();
    } else {
      setAalChecked(true);
    }
  }, [user]);

  if (loading || adminLoading || !aalChecked) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <div className="animate-pulse-soft text-primary text-xl">Yetki kontrol ediliyor...</div>
      </div>
    );
  }

  if (!user || !isAdmin) {
    return <Navigate to="/admin/login" replace state={{ from: location }} />;
  }

  // Must have AAL2 (MFA verified)
  if (!isAal2 || !mfaVerified) {
    return <Navigate to="/admin/verify" replace state={{ from: location }} />;
  }

  return <Outlet />;
}