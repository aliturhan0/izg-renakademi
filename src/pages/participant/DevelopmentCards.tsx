import { useState, useEffect } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';
import { analyzeParticipant } from '../../lib/scoring';
import type { Scale } from '../../types';

export function DevelopmentCards() {
  const { token } = useParams<{ token: string }>();
  const navigate = useNavigate();
  const { inventory, assignment, loading: invLoading, error: invError, getAllQuestions, getScaleById } = useInventory(token || '');
  const { participant, responses, loading: partLoading, saveParticipantCards } = useParticipant(assignment?.id || null);

  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);
  const [scaleData, setScaleData] = useState<Array<{
    scale: Scale;
    normalizedScore: number;
    biasLabel: 'consistent' | 'under' | 'over';
    calibratedScore: number;
    target: string;
    behavior: string;
    development: string;
  }>>([]);

  const allQuestions = getAllQuestions();
  const scales = inventory?.scales || [];
  const scoreBands = scales.flatMap(s => s.score_bands || []);

  useEffect(() => {
    if (inventory && participant && responses.length > 0) {
      const results = analyzeParticipant(
        allQuestions,
        responses,
        scales,
        scoreBands,
        []
      );

      const data = results.scaleAnalyses.map(a => {
        const scale = getScaleById(a.scaleId)!;
        return {
          scale,
          normalizedScore: a.normalizedScore,
          biasLabel: a.biasLabel,
          calibratedScore: a.calibratedScore,
          target: '',
          behavior: '',
          development: '',
        };
      });
      setScaleData(data);
    }
  }, [inventory, participant, responses, allQuestions, scales, scoreBands, getScaleById]);

  const handleInputChange = (scaleId: string, field: 'target' | 'behavior' | 'development', value: string) => {
    setScaleData(prev => prev.map(d =>
      d.scale.id === scaleId ? { ...d, [field]: value } : d
    ));
  };

  const handleSave = async () => {
    if (!participant) return;
    setSaving(true);
    try {
      const cards = scaleData.map(d => ({
        participant_id: participant.id,
        scale_id: d.scale.id,
        target_text: d.target || null,
        behavior_text: d.behavior || null,
        development_text: d.development || null,
      }));
      await saveParticipantCards(cards);
      setSaved(true);
      setTimeout(() => navigate(`/t/${token}/done`), 1000);
    } catch (err) {
      console.error('Save cards failed:', err);
    } finally {
      setSaving(false);
    }
  };

  const handleSkip = () => {
    navigate(`/t/${token}/done`);
  };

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

  if (!inventory || !participant) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">❓</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Veri Bulunamadı</h1>
            <Button variant="primary" onClick={() => navigate(`/t/${token}`)}>Başa Dön</Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  const getBiasLabel = (label: 'consistent' | 'under' | 'over') => {
    switch (label) {
      case 'under': return 'Kendini Düşük Değerlendirme';
      case 'over': return 'Kendini Yüksek Gösterme';
      default: return 'Dengeli Profil';
    }
  };

  const getBiasColor = (label: 'consistent' | 'under' | 'over') => {
    switch (label) {
      case 'under': return 'bg-blue-100 text-blue-700 dark:bg-blue-900/30 dark:text-blue-400';
      case 'over': return 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400';
      default: return 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400';
    }
  };

  return (
    <div className="min-h-screen bg-background py-8 px-4">
      <ProgressBar value={100} max={100} label="3. Adım: Hedef / Davranış / Gelişim Kartları" className="max-w-4xl mx-auto mb-8 px-4" height="md" />

      <div className="max-w-4xl mx-auto space-y-6">
        <Card className="animate-fade-in">
          <CardContent className="pt-6">
            <div className="text-center mb-8">
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Kişisel Gelişim Planı</h1>
              <p className="text-gray-600 dark:text-gray-400">
                Her yetkinlik için hedeflerinizi, mevcut davranışlarınızı ve gelişim alanlarınızı yazın.
                Bu kartlar raporunuzda görünecek ve yöneticinizle paylaşılacaktır.
              </p>
            </div>

            <div className="space-y-6">
              {scaleData.map((d) => (
                <Card key={d.scale.id} variant="outlined" className="bg-gradient-to-br from-surface/50 to-background animate-slide-up">
                  <CardContent className="pt-5">
                    <div className="flex items-center justify-between mb-4">
                      <div>
                        <h3 className="text-lg font-semibold text-dark dark:text-light">{d.scale.name}</h3>
                        <div className="flex items-center gap-3 mt-1 text-sm">
                          <span className="text-gray-500 dark:text-gray-400">Normalize: %{d.normalizedScore.toFixed(1)}</span>
                          <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${getBiasColor(d.biasLabel)}`}>
                            {getBiasLabel(d.biasLabel)}
                          </span>
                          <span className="text-primary font-medium">Kalibre: %{d.calibratedScore.toFixed(1)}</span>
                        </div>
                      </div>
                    </div>

                    <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          🎯 Hedef: Ne ulaşmak istiyorum?
                        </label>
                        <textarea
                          className="w-full min-h-[80px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                          placeholder="Örn: Takımımla daha etkili iletişim kurup, projeleri zamanında teslim etmek istiyorum."
                          value={d.target}
                          onChange={(e) => handleInputChange(d.scale.id, 'target', e.target.value)}
                          rows={3}
                        />
                      </div>

                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          📋 Davranış: Şu an nasıl davranıyorum?
                        </label>
                        <textarea
                          className="w-full min-h-[80px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                          placeholder="Örn: Toplantılarda bazen dinlemekten ziyade konuşmaya odaklanıyorum, detayları kaçırıyorum."
                          value={d.behavior}
                          onChange={(e) => handleInputChange(d.scale.id, 'behavior', e.target.value)}
                          rows={3}
                        />
                      </div>

                      <div>
                        <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                          🌱 Gelişim: Ne yapmalıyım?
                        </label>
                        <textarea
                          className="w-full min-h-[80px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                          placeholder="Örn: Aktif dinleme tekniklerini uygulayacağım, haftalık 1-1 toplantılar planlayacağım."
                          value={d.development}
                          onChange={(e) => handleInputChange(d.scale.id, 'development', e.target.value)}
                          rows={3}
                        />
                      </div>
                    </div>
                  </CardContent>
                </Card>
              ))}

              {scaleData.length === 0 && (
                <div className="text-center py-12 text-gray-500 dark:text-gray-400">
                  <p>Ölçek verisi hesaplanıyor...</p>
                </div>
              )}
            </div>

            <div className="flex items-center justify-end gap-4 mt-8 pt-6 border-t border-border dark:border-border-dark">
              <Button variant="ghost" onClick={handleSkip} disabled={saving}>
                Atla ve Sonuçları Göster
              </Button>
              <Button variant="primary" size="lg" onClick={handleSave} disabled={saving}>
                {saving ? 'Kaydediliyor...' : saved ? 'Kaydedildi ✓' : 'Kaydet ve Sonuçları Göster'}
              </Button>
            </div>
          </CardContent>
        </Card>

        {saved && (
          <Card className="bg-green-50 dark:bg-green-900/20 border-green-200 dark:border-green-800 animate-fade-in">
            <CardContent className="pt-6 text-center">
              <div className="text-4xl mb-2">✅</div>
              <h3 className="text-lg font-medium text-green-800 dark:text-green-300 mb-1">Gelişim kartlarınız kaydedildi!</h3>
              <p className="text-green-700 dark:text-green-400 text-sm">Yönlendiriliyorsunuz...</p>
            </CardContent>
          </Card>
        )}
      </div>
    </div>
  );
}