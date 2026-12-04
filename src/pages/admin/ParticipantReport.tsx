import { useState, useEffect } from 'react';
import { useParams, Link } from 'react-router-dom';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis, Legend
} from 'recharts';
import { useParticipantReport } from '../../hooks/useParticipantReport';
import { analyzeParticipant, type OverallAnalysis } from '../../lib/scoring';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';

const CHART_COLORS = ['#F97316', '#DC2626', '#EA580C', '#B91C1C', '#F59E0B'];

interface InstructorNote {
  scaleId: string;
  calibratedScore?: number;
  note: string;
}

export function ParticipantReport() {
  const { id } = useParams<{ id: string }>();
  const { participant, responses, results, scales, questions, scoreBands, inventory, loading, error } =
    useParticipantReport(id || null);

  const [printMode, setPrintMode] = useState(false);
  const [instructorNotes, setInstructorNotes] = useState<InstructorNote[]>([]);
  const [expandedScaleId, setExpandedScaleId] = useState<string | null>(null);

  const analysis: OverallAnalysis | null = results.length > 0 && questions.length > 0 && scales.length > 0
    ? analyzeParticipant(questions, responses, scales, scoreBands, results)
    : null;

  const reportData = scales.map(scale => {
    const result = results.find(r => r.scale_id === scale.id);
    const scaleQuestions = questions.filter(q => q.scale_id === scale.id);
    const maxPossible = scaleQuestions.length * 5;
    const scaleAnalysis = analysis?.scaleAnalyses.find(a => a.scaleId === scale.id);
    return {
      scaleName: scale.name,
      normalizedScore: result?.normalized_score || 0,
      rawScore: result?.raw_score || 0,
      maxPossible,
      bandLabel: result?.band_label ?? null,
      bandComment: result?.band_comment ?? null,
      consistencyRatio: scaleAnalysis?.consistencyRatio ?? 100,
      calibratedScore: scaleAnalysis?.calibratedScore ?? result?.normalized_score ?? 0,
      biasLabel: scaleAnalysis?.biasLabel ?? 'consistent',
      conflictingPairs: scaleAnalysis?.conflictingPairs ?? [],
    };
  });

  const radarData = reportData.map((d, idx) => ({
    name: d.scaleName,
    score: d.normalizedScore,
    fullMark: 100,
    color: CHART_COLORS[idx % CHART_COLORS.length],
  }));

  const handlePrint = () => {
    setPrintMode(true);
    setTimeout(() => {
      window.print();
      setPrintMode(false);
    }, 100);
  };

  useEffect(() => {
    if (printMode) {
      setTimeout(() => {
        window.dispatchEvent(new Event('resize'));
      }, 50);
    }
  }, [printMode]);

  const handleNoteChange = (scaleId: string, field: 'calibratedScore' | 'note', value: string | number) => {
    setInstructorNotes(prev => {
      const existing = prev.find(n => n.scaleId === scaleId);
      const updated = { ...existing, scaleId, [field]: field === 'calibratedScore' ? Number(value) : value } as InstructorNote;
      if (existing) {
        return prev.map(n => n.scaleId === scaleId ? updated : n);
      }
      return [...prev, updated];
    });
  };

  const getBiasBadge = (label: 'consistent' | 'under' | 'over') => {
    switch (label) {
      case 'under':
        return <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-blue-100 text-blue-700 dark:bg-blue-900/30 dark:text-blue-400">Kendini Düşük Değerlendirme</span>;
      case 'over':
        return <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400">Kendini Yüksek Gösterme</span>;
      default:
        return <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400">Tutarlı Profil</span>;
    }
  };

  const formatScore = (val: number) => `${val.toFixed(1)}`;

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-pulse-soft text-primary text-xl">Rapor yükleniyor...</div>
      </div>
    );
  }

  if (error || !participant) {
    return (
      <div className="text-center py-12">
        <svg className="w-16 h-16 mx-auto text-red-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
        </svg>
        <h2 className="text-xl font-bold text-dark dark:text-light mb-2">Rapor Bulunamadı</h2>
        <p className="text-gray-600 dark:text-gray-400 mb-6">{error || 'Katılımcı verisi yüklenemedi'}</p>
        <Link to="/admin/participants">
          <Button variant="outline">Katılımcılara Dön</Button>
        </Link>
      </div>
    );
  }

  const fullName = participant.full_name;
  const companyName = inventory?.company_name || '';
  const inventoryTitle = inventory?.title || '';
  const completedDate = participant.completed_at
    ? new Date(participant.completed_at).toLocaleDateString('tr-TR', { day: 'numeric', month: 'long', year: 'numeric' })
    : 'Tamamlanmamış';

  return (
    <div className="max-w-6xl mx-auto space-y-6 pb-12">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-6 no-print">
        <div>
          <Link to="/admin/participants" className="text-sm text-gray-500 dark:text-gray-400 hover:text-primary mb-1 inline-block">
            ← Katılımcılara Dön
          </Link>
          <h1 className="text-2xl font-bold text-dark dark:text-light">
            {printMode ? '' : 'Bireysel Rapor: '}{fullName}
          </h1>
        </div>
        <div className="flex items-center gap-3">
          <Button variant="outline" onClick={handlePrint} className="no-print">
            <svg className="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z" />
            </svg>
            PDF / Yazdır
          </Button>
        </div>
      </div>

      {/* Participant Info */}
      <Card className={printMode ? 'border-none shadow-none' : ''}>
        <CardContent className="pt-6">
          <div className="grid grid-cols-1 sm:grid-cols-4 gap-4 text-sm">
            <div>
              <p className="text-gray-500 dark:text-gray-400">Ad Soyad</p>
              <p className="font-medium text-dark dark:text-light">{fullName}</p>
            </div>
            <div>
              <p className="text-gray-500 dark:text-gray-400">Şirket</p>
              <p className="font-medium text-dark dark:text-light">{companyName}</p>
            </div>
            <div>
              <p className="text-gray-500 dark:text-gray-400">Envanter</p>
              <p className="font-medium text-dark dark:text-light">{inventoryTitle}</p>
            </div>
            <div>
              <p className="text-gray-500 dark:text-gray-400">Tamamlanma</p>
              <p className="font-medium text-dark dark:text-light">{completedDate}</p>
            </div>
          </div>
        </CardContent>
      </Card>

      {/* Overall Summary Cards */}
      {analysis && (
        <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
          <Card>
            <CardContent className="pt-6 text-center">
              <p className="text-sm text-gray-500 dark:text-gray-400 mb-1">Ham Puan (0-100)</p>
              <p className="text-3xl font-bold text-dark dark:text-light">{formatScore(analysis.overallNormalizedScore)}</p>
              <p className="text-xs text-gray-400 dark:text-gray-500 mt-1">{analysis.overallRawScore} / {analysis.overallMaxPossible} ham</p>
            </CardContent>
          </Card>
          <Card>
            <CardContent className="pt-6 text-center">
              <p className="text-sm text-gray-500 dark:text-gray-400 mb-1">Kalibre Puan (0-100)</p>
              <p className="text-3xl font-bold text-primary">{formatScore(analysis.overallCalibratedScore)}</p>
              <p className="text-xs text-gray-400 dark:text-gray-500 mt-1">
                {analysis.overallBiasLabel === 'under' ? '↑ Düşük değerlendirme düzeltildi' :
                 analysis.overallBiasLabel === 'over' ? '↓ Yüksek gösterim düzeltildi' : 'Değişiklik yok'}
              </p>
            </CardContent>
          </Card>
          <Card>
            <CardContent className="pt-6 text-center">
              <p className="text-sm text-gray-500 dark:text-gray-400 mb-1">Tutarlılık Oranı</p>
              <p className="text-3xl font-bold text-dark dark:text-light">%{analysis.overallConsistencyRatio}</p>
              <p className="text-xs text-gray-400 dark:text-gray-500 mt-1">
                {getBiasBadge(analysis.overallBiasLabel)}
              </p>
            </CardContent>
          </Card>
        </div>
      )}

      {/* Charts */}
      {reportData.some(d => d.normalizedScore > 0) ? (
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          {/* Bar Chart */}
          <Card className={printMode ? 'border-none shadow-none' : ''}>
            <CardTitle>Ölçek Puanları (0-100)</CardTitle>
            <CardContent>
              <div className="h-72">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={reportData} layout="vertical">
                    <CartesianGrid strokeDasharray="3 3" stroke="#E7E5E4" />
                    <XAxis type="number" domain={[0, 100]} stroke="#6B7280" fontSize={11} />
                    <YAxis
                      type="category"
                      dataKey="scaleName"
                      width={140}
                      stroke="#6B7280"
                      fontSize={11}
                    />
                    <Tooltip
                      formatter={(value) => [`%${(value as number ?? 0).toFixed(1)}`, 'Normalize Puan']}
                      labelFormatter={(name) => String(name)}
                    />
                    <Bar
                      dataKey="normalizedScore"
                      fill="#F97316"
                      radius={[0, 4, 4, 0]}
                      maxBarSize={40}
                      label={{
                        position: 'right',
                        offset: 5,
                        formatter: (v) => `%${(v as number).toFixed(1)}`,
                        fontSize: 11,
                        fontWeight: 'bold',
                      }}
                    />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            </CardContent>
          </Card>

          {/* Radar Chart */}
          <Card className={printMode ? 'border-none shadow-none' : ''}>
            <CardTitle>Profil Grafiği (Radar)</CardTitle>
            <CardContent>
              <div className="h-72">
                <ResponsiveContainer width="100%" height="100%">
                  <RadarChart
                    cx="50%"
                    cy="50%"
                    innerRadius={30}
                    outerRadius={110}
                    data={radarData}
                  >
                    <PolarGrid gridType="polygon" stroke="#E7E5E4" />
                    <PolarAngleAxis
                      dataKey="name"
                      stroke="#6B7280"
                      fontSize={11}
                      tickLine={false}
                    />
                    <PolarRadiusAxis
                      angle={30}
                      domain={[0, 100]}
                      tickCount={5}
                      stroke="#6B7280"
                      fontSize={10}
                      tickFormatter={(v) => `%${v}`}
                    />
                    <Tooltip
                      formatter={(value) => [`%${(value as number ?? 0).toFixed(1)}`, 'Puan']}
                    />
                    <Legend />
                    <Radar
                      name="Aday"
                      dataKey="score"
                      stroke="#F97316"
                      fill="#F97316"
                      fillOpacity={0.15}
                      strokeWidth={2}
                      dot={false}
                    />
                    <Radar
                      name="Ortalama"
                      dataKey="fullMark"
                      stroke="#9CA3AF"
                      strokeDasharray="5 5"
                      strokeWidth={1}
                      dot={false}
                    />
                  </RadarChart>
                </ResponsiveContainer>
              </div>
            </CardContent>
          </Card>
        </div>
      ) : (
        <Card className={printMode ? 'border-none shadow-none' : ''}>
          <CardContent className="pt-6 text-center py-8">
            <svg className="w-16 h-16 mx-auto text-gray-300 dark:text-gray-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
            </svg>
            <h3 className="text-lg font-medium text-dark dark:text-light mb-2">Henüz veri yok</h3>
            <p className="text-gray-500 dark:text-gray-400">Katılımcı envanteri tamamlamamış veya sonuç hesaplanmamış.</p>
          </CardContent>
        </Card>
      )}

      {/* Detailed Scale Table with Instructor Inputs */}
      <Card className={printMode ? 'border-none shadow-none' : ''}>
        <CardTitle className="flex items-center justify-between">
          <span>Detaylı Ölçek Sonuçları</span>
          {analysis && (
            <span className="text-sm text-gray-500 dark:text-gray-400">
              Genel Tutarlılık: %{analysis.overallConsistencyRatio} • {getBiasBadge(analysis.overallBiasLabel)}
            </span>
          )}
        </CardTitle>
        <CardContent>
          <div className="overflow-x-auto">
            <table className="w-full text-sm">
              <thead>
                <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
                  <th className="pb-3 font-medium">Ölçek</th>
                  <th className="pb-3 font-medium text-center">Ham Puan</th>
                  <th className="pb-3 font-medium text-center">Normalize (0-100)</th>
                  <th className="pb-3 font-medium text-center">Kalibre (0-100)</th>
                  <th className="pb-3 font-medium text-center">Tutarlılık</th>
                  <th className="pb-3 font-medium">Eğilim</th>
                  <th className="pb-3 font-medium">Bant</th>
                  <th className="pb-3 font-medium">Eğitmen Notu / Kalibrasyon</th>
                  <th className="pb-3 font-medium">İşlem</th>
                </tr>
              </thead>
              <tbody>
                {reportData.map((d) => {
                  const note = instructorNotes.find(n => n.scaleId === scales.find(s => s.name === d.scaleName)?.id);
                  const scaleId = scales.find(s => s.name === d.scaleName)?.id || '';
                  const isExpanded = expandedScaleId === scaleId;
                  return (
                    <tr key={d.scaleName} className="border-b border-border/50 dark:border-border-dark/50">
                      <td className="py-3 font-medium text-dark dark:text-light">{d.scaleName}</td>
                      <td className="py-3 text-center text-gray-600 dark:text-gray-400">{d.rawScore} / {d.maxPossible}</td>
                      <td className="py-3 text-center">
                        <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-primary/10 text-primary dark:bg-primary/20">
                          %{d.normalizedScore.toFixed(1)}
                        </span>
                      </td>
                      <td className="py-3 text-center">
                        <span className="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-primary text-white dark:bg-primary/80">
                          %{d.calibratedScore.toFixed(1)}
                        </span>
                      </td>
                      <td className="py-3 text-center">
                        <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${
                          d.consistencyRatio >= 80 ? 'bg-green-100 text-green-700' :
                          d.consistencyRatio >= 60 ? 'bg-amber-100 text-amber-700' : 'bg-red-100 text-red-700'
                        } dark:bg-opacity-30`}>
                          %{d.consistencyRatio}
                        </span>
                      </td>
                      <td className="py-3">{getBiasBadge(d.biasLabel)}</td>
                      <td className="py-3 text-gray-600 dark:text-gray-400">{d.bandLabel || '-'}</td>
                      <td className="py-3">
                        <div className="flex flex-col gap-1">
                          <Input
                            type="number"
                            placeholder="Kalibre puan (0-100)"
                            value={note?.calibratedScore || ''}
                            onChange={(e) => handleNoteChange(scaleId, 'calibratedScore', e.target.value)}
                            className="text-xs h-8"
                            min={0}
                            max={100}
                            step={0.1}
                          />
                          <Input
                            placeholder="Eğitmen notu..."
                            value={note?.note || ''}
                            onChange={(e) => handleNoteChange(scaleId, 'note', e.target.value)}
                            className="text-xs h-8"
                          />
                        </div>
                      </td>
                      <td className="py-3">
                        <Button
                          variant="ghost"
                          size="sm"
                          onClick={() => setExpandedScaleId(isExpanded ? null : scaleId)}
                          className="text-primary"
                        >
                          {isExpanded ? 'Kapat' : d.conflictingPairs.length > 0 ? 'Çelişkileri Göster' : 'Çelişki yok'}
                        </Button>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        </CardContent>
      </Card>

      {/* Conflicting Pairs Detail (Expanded Rows) */}
      {reportData.some(d => d.conflictingPairs.length > 0) && (
        <div className="space-y-4">
          {reportData.map((d) => {
            const scaleId = scales.find(s => s.name === d.scaleName)?.id || '';
            const isExpanded = expandedScaleId === scaleId;
            if (!isExpanded || d.conflictingPairs.length === 0) return null;
            return (
              <Card key={d.scaleName} className="bg-amber-50 dark:bg-amber-900/10 border-amber-200 dark:border-amber-800">
                <CardContent className="pt-2 pb-6">
                  <div className="flex items-center justify-between mb-3">
                    <h4 className="font-medium text-amber-800 dark:text-amber-300">
                      {d.scaleName} — Çelişen Soru Çiftleri ({d.conflictingPairs.length})
                    </h4>
                    <Button variant="ghost" size="sm" onClick={() => setExpandedScaleId(null)}>Kapat</Button>
                  </div>
                  <div className="space-y-2">
                    {d.conflictingPairs.slice(0, 3).map((pair, idx) => (
                      <div key={idx} className="p-3 bg-white dark:bg-surface rounded-lg border border-amber-100 dark:border-amber-800">
                        <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-sm">
                          <div>
                            <p className="font-medium text-dark dark:text-light">{pair.question1Text}</p>
                            <p className="text-gray-600 dark:text-gray-400">Yanıt: {pair.question1Value} / 5</p>
                          </div>
                          <div>
                            <p className="font-medium text-dark dark:text-light">{pair.question2Text}</p>
                            <p className="text-gray-600 dark:text-gray-400">Yanıt: {pair.question2Value} / 5 (ters: {6 - pair.question2Value})</p>
                          </div>
                        </div>
                        <p className="mt-2 text-xs text-amber-700 dark:text-amber-400">
                          Sapma: {pair.deviation} puan — {'Düzenli ve ters maddede aday kendisiyle çelişiyor.'}
                        </p>
                      </div>
                    ))}
                  </div>
                </CardContent>
              </Card>
            );
          })}
        </div>
      )}

      {/* Print footer */}
      {printMode && (
        <div className="text-center text-sm text-gray-500 dark:text-gray-400 mt-8 pt-4 border-t border-border dark:border-border-dark">
          <p>İzgören Akademi Bursa - Kişilik ve Yetenek Envanteri Raporu (Eğitmen Görünümü)</p>
          <p>Oluşturulma: {new Date().toLocaleDateString('tr-TR')}</p>
        </div>
      )}
    </div>
  );
}