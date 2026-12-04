import { Navigate, Outlet, useLocation } from 'react-router-dom';
import { useAuth } from '../../contexts/AuthContext';
import { supabase } from '../../lib/supabase';
import { useEffect, useState } from 'react';

function withTimeout<T>(promise: Promise<T>, ms: number, timeoutError: string): Promise<T> {
  return new Promise<T>((resolve, reject) => {
    const timeoutId = setTimeout(() => reject(new Error(timeoutError)), ms);
    promise.then(
      (val) => { clearTimeout(timeoutId); resolve(val); },
      (err) => { clearTimeout(timeoutId); reject(err); }
    );
  });
}

export function RequireAdmin() {
  const { user, loading, isAdmin, adminLoading, mfaVerified } = useAuth();
  const location = useLocation();
  const [aalChecked, setAalChecked] = useState(false);
  const [isAal2, setIsAal2] = useState(false);

  // Check AAL level using getAuthenticatorAssuranceLevel (with timeout)
  useEffect(() => {
    if (user) {
      const checkAal = async () => {
        try {
          const { data } = await withTimeout(
            supabase.auth.mfa.getAuthenticatorAssuranceLevel(),
            8000,
            'AAL kontrolü zaman aşımına uğradı'
          );
          setIsAal2(data?.currentLevel === 'aal2');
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