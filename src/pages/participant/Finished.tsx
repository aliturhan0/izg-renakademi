import { useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';

export function Finished() {
  const { token } = useParams<{ token: string }>();
  const { assignment, loading: invLoading, error: invError } = useInventory(token || '');
  const { participant, loading: partLoading } = useParticipant(assignment?.id || null);

  if (invLoading || partLoading) {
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
            <Button variant="ghost" onClick={() => window.history.back()}>Geri Dön</Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background py-12 px-4">
      <div className="max-w-2xl mx-auto text-center">
        <Card className="animate-fade-in mb-6">
          <CardContent className="pt-8">
            <div className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-green-100 dark:bg-green-900/30 text-green-600 dark:text-green-400 mb-6">
              <svg className="w-10 h-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
              </svg>
            </div>
            <h1 className="text-3xl font-bold text-dark dark:text-light mb-2">Tüm Adımlar Tamamlandı!</h1>
            <p className="text-gray-600 dark:text-gray-400 text-lg mb-2">
              {participant?.full_name || 'Katılımcı'}, envanteri ve gelişim planınız başarıyla kaydedildi.
            </p>
            <p className="text-sm text-gray-500 dark:text-gray-400">
              Raporunuz yöneticinizle paylaşıldı. Teşekkürler!
            </p>
          </CardContent>
        </Card>

        <Card variant="outlined" className="animate-slide-up">
          <CardContent className="pt-6">
            <p className="text-gray-600 dark:text-gray-400 mb-4">
              Bu pencereyi kapatabilirsiniz.
            </p>
            <Button variant="ghost" onClick={() => window.close()}>
              Pencereyi Kapat
            </Button>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}