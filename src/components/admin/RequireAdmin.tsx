import { Navigate, Outlet, useLocation } from 'react-router-dom';
import { useAuth } from '../../contexts/AuthContext';

export function RequireAdmin() {
  const { user, loading, isAdmin, adminLoading, mfaVerified } = useAuth();
  const location = useLocation();

  if (loading || adminLoading) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <div className="animate-pulse-soft text-primary text-xl">Yetki kontrol ediliyor...</div>
      </div>
    );
  }

  if (!user || !isAdmin) {
    return <Navigate to="/admin/login" replace state={{ from: location }} />;
  }

  if (!mfaVerified) {
    return <Navigate to="/admin/verify" replace state={{ from: location }} />;
  }

  return <Outlet />;
}