import { useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';

export function InfoForm() {
  const { token } = useParams<{ token: string }>();
  const navigate = useNavigate();
  const { inventory, assignment, loading: invLoading, error: invError } = useInventory(token || '');
  const { createParticipant, loading: partLoading } = useParticipant(assignment?.id || null);

  const [formData, setFormData] = useState({
    fullName: '',
    position: '',
    department: '',
  });
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [submitting, setSubmitting] = useState(false);

  if (invLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  if (invError) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">⚠️</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Erişim Hatası</h1>
            <p className="text-gray-600 dark:text-gray-400 mb-6">{invError}</p>
            <Button variant="ghost" onClick={() => window.history.back()}>
              Geri Dön
            </Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  const validate = () => {
    const newErrors: Record<string, string> = {};
    if (!formData.fullName.trim()) {
      newErrors.fullName = 'Ad soyad zorunludur';
    }
    setErrors(newErrors);
    return Object.keys(newErrors).length === 0;
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!validate() || !assignment) return;

    setSubmitting(true);
    try {
      await createParticipant(formData.fullName.trim(), formData.position.trim() || undefined, formData.department.trim() || undefined, token);
      navigate(`/t/${token}/q/0`);
    } catch (err) {
      console.error('Participant creation failed:', err);
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="min-h-screen bg-background py-12 px-4">
      <ProgressBar value={40} max={100} label="İlerleme" className="max-w-xl mx-auto mb-8 px-4" />
      <div className="max-w-xl mx-auto">
        <Card className="animate-fade-in">
          <CardContent className="pt-6">
            <div className="text-center mb-8">
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Bilgileriniz</h1>
              <p className="text-gray-600 dark:text-gray-400">
                Bu bilgiler sadece raporlamada kullanılır, kimseyle paylaşılmaz.
              </p>
            </div>

            <form onSubmit={handleSubmit} className="space-y-5">
              <Input
                label="Ad Soyad *"
                placeholder="Örn: Ali Yılmaz"
                value={formData.fullName}
                onChange={(e) => setFormData({ ...formData, fullName: e.target.value })}
                error={errors.fullName}
                autoFocus
                required
              />

              <Input
                label="Pozisyon (İsteğe bağlı)"
                placeholder="Örn: Yazılım Geliştirici"
                value={formData.position}
                onChange={(e) => setFormData({ ...formData, position: e.target.value })}
              />

              <Input
                label="Departman (İsteğe bağlı)"
                placeholder="Örn: Teknoloji"
                value={formData.department}
                onChange={(e) => setFormData({ ...formData, department: e.target.value })}
              />

              <div className="pt-4">
                <Button type="submit" size="lg" className="w-full" disabled={submitting || partLoading}>
                  {submitting ? 'Kaydediliyor...' : 'Devam Et'}
                </Button>
              </div>
            </form>
          </CardContent>
        </Card>

        <Card variant="outlined" className="mt-4 animate-slide-up">
          <CardContent className="pt-6 text-center">
            <p className="text-sm text-gray-500 dark:text-gray-400">
              Envanter: <span className="font-medium text-dark dark:text-light">{inventory?.title}</span>
            </p>
            <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">
              Tahmini süre: {inventory?.estimated_minutes} dakika · {inventory?.question_count} soru
            </p>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}