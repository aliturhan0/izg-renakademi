import { useState, useEffect, useRef } from 'react';
import { useNavigate, useLocation } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';
import { useAuth } from '../../contexts/AuthContext';

export function OtpVerify() {
  const { user, mfaEnrolled, mfaVerified, mfaLoading, enrollMfa, verifyMfa, challengeMfa, logout, loading: authLoading } = useAuth();
  const navigate = useNavigate();
  const location = useLocation();
  const [code, setCode] = useState('');
  const [error, setError] = useState('');
  const [loading, setLoading] = useState(false);
  const [qrCode, setQrCode] = useState<string | null>(null);
  const [secret, setSecret] = useState<string | null>(null);
  const [showSecret, setShowSecret] = useState(false);
  const [enrolledFactorId, setEnrolledFactorId] = useState<string | null>(null);
  const [needsQrRegeneration, setNeedsQrRegeneration] = useState(false);
  const initializedRef = useRef<{ userId: string; enrolled: boolean } | null>(null);

  // If already verified, redirect immediately
  useEffect(() => {
    if (mfaVerified && user) {
      setEnrolledFactorId(null);
      const from = location.state?.from?.pathname || '/admin';
      navigate(from, { replace: true });
    }
  }, [mfaVerified, user, navigate, location]);

  // Auto-enroll if not enrolled, or challenge if enrolled - run ONCE per user/session
  useEffect(() => {
    if (!user || authLoading || mfaLoading) return;
    if (mfaVerified) return; // Already verified, redirect will handle

    if (initializedRef.current?.userId === user.id && initializedRef.current?.enrolled === mfaEnrolled) {
      return;
    }

    const init = async () => {
      if (!mfaEnrolled) {
        const result = await enrollMfa();
        if (result.success && result.qrCode) {
          setQrCode(result.qrCode);
          setSecret(result.secret || null);
          if (result.factorId) setEnrolledFactorId(result.factorId);
          setNeedsQrRegeneration(false);
        } else if (result.success && result.factorId) {
          setEnrolledFactorId(result.factorId);
          setNeedsQrRegeneration(true);
          if (result.error) setError(result.error);
          // If alreadyVerified (fallback), redirect
          if (result.alreadyVerified) {
            const from = location.state?.from?.pathname || '/admin';
            navigate(from, { replace: true });
            return;
          }
        } else {
          setError(result.error || 'MFA kaydı başlatılamadı');
          setNeedsQrRegeneration(false);
        }
      } else {
        const result = await challengeMfa();
        if (!result.success) {
          setError(result.error || 'Challenge oluşturulamadı');
        }
      }
      initializedRef.current = { userId: user.id, enrolled: mfaEnrolled };
    };
    init();
  }, [user, mfaEnrolled, authLoading, mfaLoading, mfaVerified, enrollMfa, challengeMfa, navigate, location]);

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (code.length !== 6) {
      setError('6 haneli kodu girin');
      return;
    }
    setError('');
    setLoading(true);

    const result = await verifyMfa(code, enrolledFactorId || undefined);
    if (!result.success) {
      setError(result.error || 'Doğrulama başarısız');
    }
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

  if (!mfaEnrolled && qrCode) {
    return (
      <div className="min-h-screen bg-background flex items-center justify-center py-12 px-4">
        <Card className="w-full max-w-md animate-fade-in">
          <CardContent className="pt-8">
            <div className="text-center mb-8">
              <div className="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-primary/10 text-primary mb-4 mx-auto">
                <svg className="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                </svg>
              </div>
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-1">İki Faktörlü Doğrulama Kurulumu</h1>
              <p className="text-gray-600 dark:text-gray-400">Google Authenticator ile güvenli giriş</p>
            </div>

            <div className="mb-6 p-4 bg-surface dark:bg-surface-dark rounded-xl text-sm text-center">
              <p className="font-medium text-dark dark:text-light mb-2">Google Authenticator uygulamasıyla QR kodu tarayın</p>
              <p className="text-gray-600 dark:text-gray-400 text-xs">Veya aşağıdaki gizli anahtarı elle girin</p>
            </div>

            <div className="mb-6 flex justify-center">
              <img
                src={qrCode}
                alt="MFA QR Code"
                className="w-48 h-48 rounded-lg border border-border dark:border-border-dark bg-white dark:bg-gray-800 p-2"
              />
            </div>

            <div className="mb-6 p-4 bg-surface dark:bg-surface-dark rounded-xl">
              <div className="flex items-center justify-between mb-2">
                <span className="text-sm font-medium text-gray-600 dark:text-gray-400">Gizli Anahtar</span>
                <Button variant="ghost" size="sm" onClick={() => setShowSecret(!showSecret)}>
                  {showSecret ? 'Gizle' : 'Göster'}
                </Button>
              </div>
              {showSecret && secret && (
                <div className="font-mono text-sm text-primary break-all bg-white dark:bg-gray-800 p-3 rounded-lg border border-border dark:border-border-dark">
                  {secret}
                </div>
              )}
            </div>

            <form onSubmit={handleSubmit} className="space-y-5">
              <Input
                label="Google Authenticator'dan 6 Haneli Kod"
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

              <Button type="submit" size="lg" className="w-full" disabled={loading || mfaLoading}>
                {loading || mfaLoading ? 'Doğrula ve Giriş Yap...' : 'Doğrula ve Giriş Yap'}
              </Button>
            </form>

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

  if (!mfaEnrolled && enrolledFactorId && needsQrRegeneration) {
    return (
      <div className="min-h-screen bg-background flex items-center justify-center py-12 px-4">
        <Card className="w-full max-w-md animate-fade-in">
          <CardContent className="pt-8">
            <div className="text-center mb-8">
              <div className="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-primary/10 text-primary mb-4 mx-auto">
                <svg className="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                </svg>
              </div>
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-1">İki Faktörlü Doğrulama Kurulumu</h1>
              <p className="text-gray-600 dark:text-gray-400">Google Authenticator ile güvenli giriş</p>
            </div>

            <div className="mb-6 p-4 bg-amber-50 dark:bg-amber-900/20 border border-amber-200 dark:border-amber-800 rounded-xl text-sm text-center">
              <p className="font-medium text-amber-800 dark:text-amber-200 mb-2">⚠ QR kodu üretilemedi</p>
              <p className="text-amber-700 dark:text-amber-300">
                Mevcut MFA faktörü var ancak QR kodu gösterilemiyor.
                "QR Kodu Yeniden Oluştur" butonuyla yeni QR kod alın.
              </p>
            </div>

            <div className="mb-6 p-4 bg-surface dark:bg-surface-dark rounded-xl">
              <div className="flex items-center justify-between mb-2">
                <span className="text-sm font-medium text-gray-600 dark:text-gray-400">Faktör ID</span>
              </div>
              <div className="font-mono text-sm text-primary break-all bg-white dark:bg-gray-800 p-3 rounded-lg border border-border dark:border-border-dark">
                {enrolledFactorId}
              </div>
            </div>

            <div className="mb-6 space-y-3">
              <Button
                variant="primary"
                size="lg"
                className="w-full"
                onClick={async () => {
                  setNeedsQrRegeneration(false);
                  setError('');
                  const result = await enrollMfa();
                  if (result.success && result.qrCode) {
                    setQrCode(result.qrCode);
                    setSecret(result.secret || null);
                    if (result.factorId) setEnrolledFactorId(result.factorId);
                  } else if (result.success && result.factorId) {
                    setEnrolledFactorId(result.factorId);
                    setNeedsQrRegeneration(true);
                    if (result.error) setError(result.error);
                    if (result.alreadyVerified) {
                      const from = location.state?.from?.pathname || '/admin';
                      navigate(from, { replace: true });
                    }
                  } else {
                    setError(result.error || 'QR kodu oluşturulamadı');
                  }
                }}
                disabled={mfaLoading}
              >
                {mfaLoading ? 'Oluşturuluyor...' : 'QR Kodu Yeniden Oluştur'}
              </Button>
              <Button variant="ghost" size="sm" className="w-full text-red-600 dark:text-red-400" onClick={logout}>
                Çıkış Yap ve Giriş Sayfasına Dön
              </Button>
            </div>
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
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-1">İki Faktörlü Doğrulama</h1>
            <p className="text-gray-600 dark:text-gray-400">İzgören Akademi Yönetim Paneli</p>
          </div>

          <div className="mb-6 p-4 bg-surface dark:bg-surface-dark rounded-xl text-sm text-center">
            <p className="font-medium text-dark dark:text-light mb-1">Google Authenticator'dan 6 haneli kodu girin</p>
            <p className="text-gray-600 dark:text-gray-400">{user.email} adresli hesap</p>
          </div>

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

            <Button type="submit" size="lg" className="w-full" disabled={loading || mfaLoading}>
              {loading || mfaLoading ? 'Doğrulanıyor...' : 'Doğrula ve Giriş Yap'}
            </Button>
          </form>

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