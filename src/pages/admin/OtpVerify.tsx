import { useState, useEffect } from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';
import { useAuth } from '../../contexts/AuthContext';

export function OtpVerify() {
  const { user, otpVerified, otpLoading, otpPhone, verifyOtp, resendOtp, logout, loading: authLoading } = useAuth();
  const navigate = useNavigate();
  const location = useLocation();
  const [code, setCode] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);
  const [resendCooldown, setResendCooldown] = useState(0);
  const [devCode, setDevCode] = useState<string | null>(null);

  // If already verified, redirect
  useEffect(() => {
    if (otpVerified && user) {
      const from = location.state?.from?.pathname || '/admin';
      navigate(from, { replace: true });
    }
  }, [otpVerified, user, navigate, location]);

  // Resend cooldown timer
  useEffect(() => {
    if (resendCooldown > 0) {
      const timer = setInterval(() => setResendCooldown(c => c - 1), 1000);
      return () => clearInterval(timer);
    }
  }, [resendCooldown]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (code.length !== 6) {
      setError('6 haneli kodu girin');
      return;
    }
    setError('');
    setLoading(true);

    const result = await verifyOtp(code);
    if (!result.success) {
      setError(result.error || 'Doğrulama başarısız');
    }
    setLoading(false);
  };

  const handleResend = async () => {
    if (resendCooldown > 0) return;
    setError('');
    setLoading(true);

    const result = await resendOtp();
    if (!result.success) {
      setError(result.error || 'Kod gönderilemedi');
    } else if (result.devCode) {
      setDevCode(result.devCode);
      setError(`[DEV] Yeni kod: ${result.devCode}`);
    }
    setResendCooldown(60);
    setLoading(false);
  };

  if (authLoading) {
    return (
      <div className="min-h-screen bg-background flex items-center justify-center py-12 px-4">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  if (!user) {
    return (
      <div className="min-h-screen bg-background flex items-center justify-center py-12 px-4">
        <Card className="w-full max-w-md animate-fade-in">
          <CardContent className="pt-8">
            <div className="text-center mb-8">
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-1">Oturum Bulunamadı</h1>
              <p className="text-gray-600 dark:text-gray-400">Lütfen tekrar giriş yapın</p>
            </div>
            <Button variant="primary" size="lg" className="w-full" onClick={() => navigate('/admin/login')}>
              Giriş Sayfasına Dön
            </Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background flex items-center justify-center py-12 px-4">
      <Card className="w-full max-w-md animate-fade-in">
        <CardContent className="pt-8">
          <div className="text-center mb-8">
            <div className="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-primary/10 text-primary mb-4 mx-auto">
              <svg className="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z" />
              </svg>
            </div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-1">Telefon Doğrulama</h1>
            <p className="text-gray-600 dark:text-gray-400">İzgören Akademi Yönetim Paneli</p>
          </div>

          <div className="mb-6 p-4 bg-surface dark:bg-surface-dark rounded-xl text-sm text-center">
            <p className="font-medium text-dark dark:text-light mb-1">Doğrulama kodu gönderildi</p>
            <p className="text-gray-600 dark:text-gray-400">
              {user.email} adresli hesap için
            </p>
            <p className="font-mono text-lg font-medium text-primary mt-1">
              *** *** {otpPhone?.slice(-4) || '****'}
            </p>
          </div>

          {devCode && (
            <div className="mb-4 p-3 bg-amber-50 dark:bg-amber-900/20 border border-amber-200 dark:border-amber-800 rounded-xl text-amber-700 dark:text-amber-400 text-sm font-mono">
              [DEV MODE] Test kodu: <strong>{devCode}</strong>
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-5">
            <Input
              label="6 Haneli Kod"
              type="text"
              placeholder="123456"
              value={code}
              onChange={(e) => setCode(e.target.value.replace(/\D/g, '').slice(0, 6))}
              required
              maxLength={6}
              autoFocus
              inputMode="numeric"
            />

            {error && (
              <div className="p-3 bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-xl text-red-700 dark:text-red-300 text-sm">
                {error}
              </div>
            )}

            <Button type="submit" size="lg" className="w-full" disabled={loading || otpLoading}>
              {loading || otpLoading ? 'Doğrulanıyor...' : 'Doğrula'}
            </Button>
          </form>

          <div className="mt-4 text-center">
            <Button
              variant="ghost"
              size="sm"
              onClick={handleResend}
              disabled={resendCooldown > 0 || loading || otpLoading}
              className="w-full"
            >
              {resendCooldown > 0
                ? `Yeni kod gönder (${resendCooldown}s)`
                : 'Kodu yeniden gönder'}
            </Button>
          </div>

          <div className="mt-6 pt-4 border-t border-border dark:border-border-dark">
            <Button variant="ghost" size="sm" className="w-full text-red-600 dark:text-red-400" onClick={logout}>
              Çıkış Yap ve Giriş Sayfasına Dön
            </Button>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}