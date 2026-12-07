import { useEffect, useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';
import { analyzeParticipant } from '../../lib/scoring';
import {
  RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis,
  Legend, Tooltip, ResponsiveContainer, Cell
} from 'recharts';
import { getScaleColor } from '../../utils/chartColors';
import type { Question } from '../../types';

export function Results() {
  const { token } = useParams<{ token: string }>();
  const navigate = useNavigate();
  const { inventory, assignment, loading: invLoading, error: invError, getAllQuestions, getScaleById } = useInventory(token || '');
  const { participant, responses, loading: partLoading } = useParticipant(assignment?.id || null);

  const [analysis, setAnalysis] = useState<ReturnType<typeof analyzeParticipant> | null>(null);
  const [selectedScaleId, setSelectedScaleId] = useState<string | null>(null);

  const allQuestions = getAllQuestions();
  const scales = inventory?.scales || [];
  const scoreBands = scales.flatMap(s => s.score_bands || []);

  useEffect(() => {
    if (inventory && participant && responses.length > 0) {
      const calculated = analyzeParticipant(allQuestions, responses, scales, scoreBands, []);
      setAnalysis(calculated);
      if (calculated.scaleAnalyses.length > 0) {
        setSelectedScaleId(calculated.scaleAnalyses[0].scaleId);
      }
    }
  }, [inventory, participant, responses, allQuestions, scales, scoreBands]);

  const selectedScale = analysis?.scaleAnalyses.find(a => a.scaleId === selectedScaleId);
  const scaleInfo = selectedScaleId ? getScaleById(selectedScaleId) : null;

  const radarData = analysis?.scaleAnalyses.map(a => ({
    name: a.scaleName,
    calibrated: a.calibratedScore,
    normalized: a.normalizedScore,
    max: 100,
  })) || [];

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

  if (!analysis) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">📊</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Sonuç Hesaplanıyor</h1>
            <p className="text-gray-600 dark:text-gray-400 mb-6">Lütfen bekleyin...</p>
          </CardContent>
        </Card>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background py-8 px-4">
      <ProgressBar value={80} max={100} label="2. Adım: Sonuçları Gör" className="max-w-4xl mx-auto mb-8 px-4" height="md" />

      <div className="max-w-4xl mx-auto space-y-6">
        {/* Radar Chart */}
        <Card className="animate-fade-in">
          <CardContent className="pt-6">
            <h2 className="text-xl font-bold text-dark dark:text-light mb-4 text-center">Liderlik Yetkinlik Haritası</h2>
            <p className="text-sm text-gray-500 dark:text-gray-400 text-center mb-6">
              Kalibre puanlarınız (cewap tarzı düzeltmesi uygulanmış)
            </p>
            <div className="h-80">
              <ResponsiveContainer width="100%" height="100%">
                <RadarChart data={radarData}>
                  <PolarGrid gridType="polygon" stroke="#E5E7EB" />
                  <PolarAngleAxis
                    dataKey="name"
                    tick={{ fontSize: 11, fill: '#6B7280' }}
                  />
                  <PolarRadiusAxis
                    angle={90}
                    domain={[0, 100]}
                    tickCount={5}
                    tick={{ fontSize: 10, fill: '#9CA3AF' }}
                    axisLine={false}
                  />
                  <Tooltip
                    contentStyle={{ backgroundColor: '#fff', border: '1px solid #e5e7eb', borderRadius: '8px', boxShadow: '0 4px 6px -1px rgba(0,0,0,0.1)' }}
                    formatter={(value, name) => [`%${value}`, name]}
                  />
                  <Legend
                    layout="horizontal"
                    align="center"
                    verticalAlign="bottom"
                    iconType="circle"
                    iconSize={8}
                    wrapperStyle={{ paddingTop: 10 }}
                  />
                  <Radar
                    name="Kalibre Puan"
                    dataKey="calibrated"
                    strokeWidth={2.5}
                    fillOpacity={0.24}
                    stroke={getScaleColor('overall', 0)}
                    fill={getScaleColor('overall', 0)}
                    dot={false}
                  >
                    {radarData.map((_, idx) => (
                      <Cell key={`cell-${idx}`} fill={getScaleColor('overall', idx % 20)} />
                    ))}
                  </Radar>
                </RadarChart>
              </ResponsiveContainer>
            </div>
          </CardContent>
        </Card>

        {/* Scale Details */}
        <Card className="animate-slide-up">
          <CardContent className="pt-6">
            <div className="flex items-center justify-between mb-6">
              <h2 className="text-xl font-bold text-dark dark:text-light">Yetkinlik Detayları</h2>
              <div className="flex gap-2 flex-wrap">
                {analysis.scaleAnalyses.map(a => (
                  <button
                    key={a.scaleId}
                    onClick={() => setSelectedScaleId(a.scaleId)}
                    className={`px-3 py-1.5 rounded-full text-sm font-medium transition-colors ${
                      selectedScaleId === a.scaleId
                        ? 'bg-primary text-white shadow-sm'
                        : 'bg-surface dark:bg-surface-dark text-gray-600 dark:text-gray-400 hover:bg-primary/10'
                    }`}
                  >
                    {a.scaleName}
                  </button>
                ))}
              </div>
            </div>

            {selectedScale && scaleInfo && (
              <div className="space-y-6">
                {/* Score Cards */}
                <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                  <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                    <div className="text-3xl font-bold text-primary">{selectedScale.calibratedScore.toFixed(1)}%</div>
                    <div className="text-sm text-gray-500 dark:text-gray-400">Kalibre Puan</div>
                  </div>
                  <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                    <div className="text-3xl font-bold text-gray-600 dark:text-gray-400">{selectedScale.normalizedScore.toFixed(1)}%</div>
                    <div className="text-sm text-gray-500 dark:text-gray-400">Ham Normalize</div>
                  </div>
                  <div className="bg-surface dark:bg-surface-dark rounded-xl p-4 text-center">
                    <div className="text-3xl font-bold text-gray-600 dark:text-gray-400">{selectedScale.rawScore} / {selectedScale.maxPossible}</div>
                    <div className="text-sm text-gray-500 dark:text-gray-400">Ham Puan</div>
                  </div>
                </div>

                {/* Bias & Consistency */}
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="bg-surface dark:bg-surface-dark rounded-xl p-4">
                    <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Tutarlılık Oranı</div>
                    <div className="text-2xl font-bold text-dark dark:text-light">%{selectedScale.consistencyRatio}</div>
                  </div>
                  <div className="bg-surface dark:bg-surface-dark rounded-xl p-4">
                    <div className="text-sm text-gray-500 dark:text-gray-400 mb-1">Cevap Tarzı</div>
                    <span className={`inline-flex items-center px-3 py-1 rounded-full text-sm font-medium ${getBiasColor(selectedScale.biasLabel)}`}>
                      {getBiasLabel(selectedScale.biasLabel)}
                    </span>
                  </div>
                </div>

                {/* Band Label */}
                {selectedScale.bandLabel && (
                  <div className="bg-primary/5 dark:bg-primary/10 border border-primary/20 rounded-xl p-4">
                    <div className="text-sm font-medium text-primary mb-1">{selectedScale.bandLabel}</div>
                    <div className="text-sm text-gray-600 dark:text-gray-400">{selectedScale.bandComment}</div>
                  </div>
                )}

                {/* Low-scoring items for selected scale */}
                {(() => {
                  if (!scaleInfo) return null;
                  const scaleQuestions = (scaleInfo as any).questions || [];
                  if (scaleQuestions.length === 0) return null;
                  const responseMap = new Map(responses.map(r => [r.question_id, r.value]));
                  type ScoredItem = { question: Question; value: number; score: number };
                  const tempItems = scaleQuestions.map((q: Question) => {
                    const value = responseMap.get(q.id);
                    if (value === undefined) return null;
                    let score = value;
                    if (q.reverse_score) score = 6 - value;
                    return { question: q, value, score } as ScoredItem | null;
                  });
                  const scored: ScoredItem[] = [];
                  for (const x of tempItems) {
                    if (x !== null) scored.push(x);
                  }
                  scored.sort((a: ScoredItem, b: ScoredItem) => a.score - b.score);
                  return (
                    <div>
                      <h3 className="font-semibold text-dark dark:text-light mb-3">Bu Yetkinlikteki Maddeler (Puan: Düşük → Yüksek)</h3>
                      <div className="space-y-2 max-h-60 overflow-y-auto">
                        {scored.slice(0, 5).map((item: ScoredItem) => {
                          const q = item.question;
                          return (
                            <div key={q.id} className="bg-surface dark:bg-surface-dark rounded-lg p-3 border border-border/50 dark:border-border-dark/50">
                              <div className="flex items-start gap-3">
                                <span className="text-sm font-medium text-gray-500 dark:text-gray-400 min-w-[40px] text-right">
                                  {item!.value}/5
                                </span>
                                <span className="flex-1 text-sm text-dark dark:text-light">{q.text}</span>
                                {q.reverse_score && (
                                  <span className="text-xs px-2 py-0.5 bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400 rounded">Ters</span>
                                )}
                              </div>
                            </div>
                          );
                        })}
                      </div>
                    </div>
                  );
                })()}
              </div>
            )}

            {/* Strengths & Development Areas */}
            <div className="mt-8 pt-6 border-t border-border dark:border-border-dark">
              <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                  <h3 className="font-semibold text-green-700 dark:text-green-400 mb-3 flex items-center gap-2">
                    <span className="w-2 h-2 rounded-full bg-green-500"></span> Güçlü Yönler
                  </h3>
                  <div className="space-y-2">
                    {analysis.scaleAnalyses
                      .filter(a => a.normalizedScore >= 66)
                      .sort((a, b) => b.normalizedScore - a.normalizedScore)
                      .slice(0, 3)
                      .map(a => (
                        <div key={a.scaleId} className="bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-lg p-3">
                          <div className="font-medium text-green-800 dark:text-green-300">{a.scaleName}</div>
                          <div className="text-sm text-green-700 dark:text-green-400">%{a.normalizedScore.toFixed(1)} - {a.bandLabel || 'Güçlü'}</div>
                        </div>
                      ))}
                    {analysis.scaleAnalyses.filter(a => a.normalizedScore >= 66).length === 0 && (
                      <p className="text-sm text-gray-500 dark:text-gray-400">Belirgin güçlü yön tespit edilmedi.</p>
                    )}
                  </div>
                </div>
                <div>
                  <h3 className="font-semibold text-red-700 dark:text-red-400 mb-3 flex items-center gap-2">
                    <span className="w-2 h-2 rounded-full bg-red-500"></span> Gelişim Alanları
                  </h3>
                  <div className="space-y-2">
                    {analysis.scaleAnalyses
                      .filter(a => a.normalizedScore <= 33)
                      .sort((a, b) => a.normalizedScore - b.normalizedScore)
                      .slice(0, 3)
                      .map(a => (
                        <div key={a.scaleId} className="bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 rounded-lg p-3">
                          <div className="font-medium text-red-800 dark:text-red-300">{a.scaleName}</div>
                          <div className="text-sm text-red-700 dark:text-red-400">%{a.normalizedScore.toFixed(1)} - {a.bandLabel || 'Gelişim'}</div>
                        </div>
                      ))}
                    {analysis.scaleAnalyses.filter(a => a.normalizedScore <= 33).length === 0 && (
                      <p className="text-sm text-gray-500 dark:text-gray-400">Kritik gelişim alanı tespit edilmedi.</p>
                    )}
                  </div>
                </div>
              </div>
            </div>
          </CardContent>
        </Card>

        {/* Navigation */}
        <div className="flex items-center justify-between animate-slide-up">
          <Button variant="ghost" onClick={() => navigate(`/t/${token}/q/${allQuestions.length - 1}`)}>
            ← Geri (Soruları Gözden Geçir)
          </Button>
          <Button variant="primary" size="lg" onClick={() => navigate(`/t/${token}/development-cards`)}>
            Hedef Koymaya Geç →
          </Button>
        </div>
      </div>
    </div>
  );
}