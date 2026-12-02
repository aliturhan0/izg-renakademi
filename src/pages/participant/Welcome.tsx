import { useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Checkbox } from '../../components/ui/Checkbox';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { useInventory } from '../../hooks/useInventory';

export function Welcome() {
  const { token } = useParams<{ token: string }>();
  const navigate = useNavigate();
  const { inventory, loading, error } = useInventory(token || '');
  const [consent, setConsent] = useState(false);
  const [submitting, setSubmitting] = useState(false);

  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">⚠️</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Erişim Hatası</h1>
            <p className="text-gray-600 dark:text-gray-400 mb-6">{error}</p>
            <Button variant="ghost" onClick={() => window.history.back()}>
              Geri Dön
            </Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  if (!inventory) return null;

  const handleStart = () => {
    if (!consent) return;
    setSubmitting(true);
    navigate(`/t/${token}/info`);
  };

  return (
    <div className="min-h-screen bg-background py-12 px-4">
      <ProgressBar value={20} max={100} label="İlerleme" className="max-w-3xl mx-auto mb-8 px-4" />
      <div className="max-w-3xl mx-auto">
        <Card className="mb-6 animate-fade-in">
          <CardContent className="pt-6">
            <div className="text-center mb-8">
              <div className="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-primary/10 text-primary mb-4">
                <svg className="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
              </div>
              <h1 className="text-3xl font-bold text-dark dark:text-light mb-2">{inventory.title}</h1>
              {inventory.description && (
                <p className="text-gray-600 dark:text-gray-400 text-lg">{inventory.description}</p>
              )}
            </div>

            <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
              <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                <div className="text-3xl font-bold text-primary">{inventory.estimated_minutes}</div>
                <div className="text-sm text-gray-600 dark:text-gray-400">Dakika</div>
              </div>
              <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                <div className="text-3xl font-bold text-primary">{inventory.question_count}</div>
                <div className="text-sm text-gray-600 dark:text-gray-400">Soru</div>
              </div>
              <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                <div className="text-3xl font-bold text-primary">5</div>
                <div className="text-sm text-gray-600 dark:text-gray-400">Ölçek</div>
              </div>
            </div>

            <div className="bg-amber-50 dark:bg-amber-900/20 border border-amber-200 dark:border-amber-800 rounded-xl p-4 mb-6">
              <h3 className="font-semibold text-amber-800 dark:text-amber-200 mb-2">KVKK Aydınlatma</h3>
              <p className="text-sm text-amber-700 dark:text-amber-300 whitespace-pre-wrap">{inventory.kvkk_text}</p>
            </div>

            <Checkbox
              label="Bu metni okudum, kişisel verilerimin işlenmesini kabul ediyorum."
              checked={consent}
              onChange={(e) => setConsent(e.target.checked)}
              required
            />
          </CardContent>
        </Card>

        <Card variant="outlined" className="animate-slide-up">
          <CardContent className="pt-6 text-center">
            <p className="text-sm text-gray-500 dark:text-gray-400 mb-4">
              Bu envanterde doğru/yanlış cevap yoktur. Kendinizi en iyi tanıyan seçeneği işaretleyin.
            </p>
            <Button size="lg" onClick={handleStart} disabled={!consent || submitting} className="w-full">
              {submitting ? 'Yükleniyor...' : 'Başla'}
            </Button>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}