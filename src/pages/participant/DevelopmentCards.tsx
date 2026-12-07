import { useState, useEffect, useMemo } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { Input } from '../../components/ui/Input';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';
import { calculateScores, analyzeParticipant } from '../../lib/scoring';
import type { Scale, Question } from '../../types';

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
    // Step 3 fields
    lowScoreItems: string;
    whyGoal: string;
    ifThenBehavior1: string;
    ifThenBehavior2: string;
    customBehavior: string;
    howToMeasure: string;
    howToUseStrengths: string;
    supporters: string;
    summary: string;
  }>>([]);

  const allQuestions = getAllQuestions();
  const scales = inventory?.scales || [];
  const scoreBands = scales.flatMap(s => s.score_bands || []);

  // Compute analysis with useMemo to avoid re-running on every render
  const computedData = useMemo(() => {
    if (!inventory || !participant || responses.length === 0) return null;
    const calculatedResults = calculateScores(allQuestions, responses, scales, scoreBands);
    const results = analyzeParticipant(
      allQuestions,
      responses,
      scales,
      scoreBands,
      calculatedResults
    );

    return results.scaleAnalyses.map(a => {
      const scale = getScaleById(a.scaleId)!;
      const scaleQuestions = scale.questions || [];
      const responseMap = new Map(responses.map(r => [r.question_id, r.value]));
      type ScoredItem = { question: Question; value: number; score: number };
      const tempItems = scaleQuestions.map((q: Question) => {
        const value = responseMap.get(q.id);
        if (value === undefined) return null;
        let score = value;
        if (q.reverse_score) score = 6 - value;
        return { question: q, value, score } as ScoredItem | null;
      });
      const scoredItems: ScoredItem[] = [];
      for (const x of tempItems) {
        if (x !== null) scoredItems.push(x);
      }
      scoredItems.sort((a: ScoredItem, b: ScoredItem) => a.score - b.score);
      const lowItems = scoredItems.slice(0, 3).map((item: ScoredItem) =>
        `${item.question.text} (${item.value}/5${item.question.reverse_score ? ' Ters' : ''})`
      ).join('\n');

      return {
        scale,
        normalizedScore: a.normalizedScore,
        biasLabel: a.biasLabel,
        calibratedScore: a.calibratedScore,
        lowScoreItems: lowItems,
        whyGoal: '',
        ifThenBehavior1: '',
        ifThenBehavior2: '',
        customBehavior: '',
        howToMeasure: '',
        howToUseStrengths: '',
        supporters: '',
        summary: '',
      };
    });
  }, [inventory, participant, responses, allQuestions, scales, scoreBands, getScaleById]);

  // Initialize scaleData only once when computedData is available
  useEffect(() => {
    if (computedData && scaleData.length === 0) {
      setScaleData(computedData);
    }
  }, [computedData, scaleData.length]);

  const handleInputChange = (scaleId: string, field: string, value: string) => {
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
        target_text: d.whyGoal || null,
        behavior_text: d.ifThenBehavior1 || d.ifThenBehavior2 || d.customBehavior || null,
        development_text: d.howToMeasure || d.summary || null,
        low_score_items: d.lowScoreItems || null,
        why_goal: d.whyGoal || null,
        if_then_behavior_1: d.ifThenBehavior1 || null,
        if_then_behavior_2: d.ifThenBehavior2 || null,
        custom_behavior: d.customBehavior || null,
        how_to_measure: d.howToMeasure || null,
        how_to_use_strengths: d.howToUseStrengths || null,
        supporters: d.supporters || null,
        summary: d.summary || null,
      }));
      await saveParticipantCards(cards);
      setSaved(true);
      setTimeout(() => navigate(`/t/${token}/finished`), 1000);
    } catch (err) {
      console.error('Save cards failed:', err);
    } finally {
      setSaving(false);
    }
  };

  const handleSkip = () => {
    navigate(`/t/${token}/finished`);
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
      <ProgressBar value={100} max={100} label="3. Adım: Hedef Koy + Gelişim Kartı" className="max-w-4xl mx-auto mb-8 px-4" height="md" />

      <div className="max-w-4xl mx-auto space-y-6">
        <Card className="animate-fade-in">
          <CardContent className="pt-6">
            <div className="text-center mb-8">
              <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Kişisel Gelişim Planı</h1>
              <p className="text-gray-600 dark:text-gray-400">
                Her yetkinlik için düşük puanlı maddeleri inceleyin, hedef koyun ve gelişim kartınızı tamamlayın.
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

                    {/* 1. Düşük puanlı cümleler */}
                    {d.lowScoreItems && (
                      <div className="mb-4 p-3 bg-amber-50 dark:bg-amber-900/20 border border-amber-200 dark:border-amber-800 rounded-xl">
                        <label className="block text-sm font-medium text-amber-800 dark:text-amber-200 mb-1">
                          📉 Bu Yetkinlikte Düşük Puan Aldığınız Maddeler
                        </label>
                        <div className="text-sm text-amber-700 dark:text-amber-300 whitespace-pre-wrap bg-white dark:bg-gray-800 p-3 rounded-lg">
                          {d.lowScoreItems}
                        </div>
                      </div>
                    )}

                    {/* 2. Neden / 3 aylık hedef */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        🎯 Neden bu yetkinliği geliştirmek istiyorum? (3 aylık hedefim)
                      </label>
                      <textarea
                        className="w-full min-h-[70px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Takımımla daha etkili iletişim kurarak proje teslimat sürelerimizi %20 kısaltmak istiyorum."
                        value={d.whyGoal}
                        onChange={(e) => handleInputChange(d.scale.id, 'whyGoal', e.target.value)}
                        rows={2}
                      />
                    </div>

                    {/* 3. "Ne zaman ... olduğunda, ... yapacağım." - 2 davranış */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">
                        🔁 If-Then Planları: "Ne zaman ... olduğunda, ... yapacağım." (2 adet)
                      </label>
                      <div className="space-y-2">
                        <Input
                          label="1. Plan"
                          placeholder='Örn: Ne zaman toplantıda kararsızlık hissettiğimde, soru sormayı ve özetlemeyi yapacağım.'
                          value={d.ifThenBehavior1}
                          onChange={(e) => handleInputChange(d.scale.id, 'ifThenBehavior1', e.target.value)}
                        />
                        <Input
                          label="2. Plan"
                          placeholder='Örn: Ne zaman e-posta yanıtlamayı ertelediğimde, 5 dakika içinde kısa yanıt verip takip edeceğimi not alacağım.'
                          value={d.ifThenBehavior2}
                          onChange={(e) => handleInputChange(d.scale.id, 'ifThenBehavior2', e.target.value)}
                        />
                      </div>
                    </div>

                    {/* 4. Özel davranış */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        ✨ Özel Davranış: Kendinize özel bir davranış daha ekleyin
                      </label>
                      <textarea
                        className="w-full min-h-[60px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Her Cuma 15 dk takım geri bildirimi toplayacağım."
                        value={d.customBehavior}
                        onChange={(e) => handleInputChange(d.scale.id, 'customBehavior', e.target.value)}
                        rows={2}
                      />
                    </div>

                    {/* 5. Nasıl anlayacağım */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        📏 Nasıl anlayacağım? (Ölçüm yöntemi)
                      </label>
                      <textarea
                        className="w-full min-h-[60px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Haftalık 1-1 toplantı notları, proje teslimat süreleri, takım anketi."
                        value={d.howToMeasure}
                        onChange={(e) => handleInputChange(d.scale.id, 'howToMeasure', e.target.value)}
                        rows={2}
                      />
                    </div>

                    {/* 6. Güçlü yanımı nasıl kullanacağım */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        💪 Güçlü yanımı nasıl kullanacağım?
                      </label>
                      <textarea
                        className="w-full min-h-[60px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Analitik düşünme becerimi kullanarak sorunları kök neden analizleriyle çözeceğim."
                        value={d.howToUseStrengths}
                        onChange={(e) => handleInputChange(d.scale.id, 'howToUseStrengths', e.target.value)}
                        rows={2}
                      />
                    </div>

                    {/* 7. Destekçilerim */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        🤝 Destekçilerim (Kim beni destekleyebilir?)
                      </label>
                      <textarea
                        className="w-full min-h-[60px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Yöneticim (haftalık kontrol), Mentorüm (aylık koçluk), Takım arkadaşlarım (günlük geri bildirim)."
                        value={d.supporters}
                        onChange={(e) => handleInputChange(d.scale.id, 'supporters', e.target.value)}
                        rows={2}
                      />
                    </div>

                    {/* 8. Gelişim kartım özeti */}
                    <div className="mb-4">
                      <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">
                        📋 Gelişim Kartım Özeti (Kendinize not)
                      </label>
                      <textarea
                        className="w-full min-h-[70px] px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-white dark:bg-gray-800 text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent resize-y text-sm"
                        placeholder="Örn: Bu yetkinlikte ilerleme için if-then planlarımı uygulayacağım, ölçümleri haftalık takip edeceğim, destekçilerimden geri bildirim alacağım."
                        value={d.summary}
                        onChange={(e) => handleInputChange(d.scale.id, 'summary', e.target.value)}
                        rows={3}
                      />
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
                Atla ve Bitir
              </Button>
              <Button variant="primary" size="lg" onClick={handleSave} disabled={saving}>
                {saving ? 'Kaydediliyor...' : saved ? 'Kaydedildi ✓' : 'Kaydet ve Tamamla'}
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