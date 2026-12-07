import { useState, useEffect, useMemo } from 'react';
import { useParams, Link } from 'react-router-dom';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  RadarChart, Radar, PolarGrid, PolarAngleAxis, PolarRadiusAxis, Legend, Cell
} from 'recharts';
import { useParticipantReport } from '../../hooks/useParticipantReport';
import { analyzeParticipant, getStrengthsAndDevelopmentAreas, type OverallAnalysis, type ScaleAnalysis } from '../../lib/scoring';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';

const SCALE_COLORS = [
  { main: '#6366F1', light: '#818CF8', dark: '#4F46E5', name: 'indigo' },   // Vizyoner Liderlik
  { main: '#06B6D4', light: '#22D3EE', dark: '#0891B2', name: 'cyan' },      // Etkileşim Becerileri
  { main: '#10B981', light: '#34D399', dark: '#059669', name: 'emerald' },    // Karar Verme
  { main: '#F59E0B', light: '#FBBF24', dark: '#D97706', name: 'amber' },      // Takım Geliştirme
  { main: '#EF4444', light: '#F87171', dark: '#DC2626', name: 'red' },        // Değişim Yönetimi
];

const RADAR_SERIES = [
  { dataKey: 'score', name: 'Normalize Puan', stroke: '#6366F1', fill: '#6366F1', fillOpacity: 0.24, strokeWidth: 2.5, strokeDasharray: '0' },
  { dataKey: 'calibratedScore', name: 'Kalibre Puan', stroke: '#10B981', fill: '#10B981', fillOpacity: 0.22, strokeWidth: 2.5, strokeDasharray: '5 5' },
  { dataKey: 'fullMark', name: 'Maksimum', stroke: '#9CA3AF', fill: 'none', fillOpacity: 0, strokeWidth: 1.5, strokeDasharray: '4 4' },
];

const getScaleColor = (idx: number) => SCALE_COLORS[idx % SCALE_COLORS.length].main;
const getScaleColorLight = (idx: number) => SCALE_COLORS[idx % SCALE_COLORS.length].light;

interface InstructorNote {
  scaleId: string;
  calibratedScore?: number;
  note: string;
}

export function ParticipantReport() {
  const { id } = useParams<{ id: string }>();
  const { participant, responses, results, scales, questions, scoreBands, participantCards, inventory, loading, error } =
    useParticipantReport(id || null);

  const [printMode, setPrintMode] = useState(false);
  const [instructorNotes, setInstructorNotes] = useState<InstructorNote[]>([]);
  const [expandedScaleId, setExpandedScaleId] = useState<string | null>(null);
  const [activeTab, setActiveTab] = useState<'overview' | 'details' | 'cards' | 'responses'>('overview');

  const analysis: OverallAnalysis | null = (results.length > 0 || responses.length > 0) && questions.length > 0 && scales.length > 0
    ? analyzeParticipant(questions, responses, scales, scoreBands, results)
    : null;

  const scaleAnalyses: ScaleAnalysis[] = analysis?.scaleAnalyses || [];

  const reportData = useMemo(() => scales.map((scale, idx) => {
    const result = results.find(r => r.scale_id === scale.id);
    const scaleAnalysis = scaleAnalyses.find(a => a.scaleId === scale.id);
    const scaleQuestions = questions.filter(q => q.scale_id === scale.id);
    const maxPossible = scaleQuestions.length * 5;
    return {
      scaleId: scale.id,
      scaleName: scale.name,
      normalizedScore: result?.normalized_score ?? scaleAnalysis?.normalizedScore ?? 0,
      rawScore: result?.raw_score ?? scaleAnalysis?.rawScore ?? 0,
      maxPossible,
      bandLabel: result?.band_label ?? null,
      bandComment: result?.band_comment ?? null,
      consistencyRatio: scaleAnalysis?.consistencyRatio ?? 100,
      calibratedScore: scaleAnalysis?.calibratedScore ?? result?.normalized_score ?? 0,
      biasLabel: scaleAnalysis?.biasLabel ?? 'consistent',
      conflictingPairs: scaleAnalysis?.conflictingPairs ?? [],
      colorIdx: idx,
      color: getScaleColor(idx),
      colorLight: getScaleColorLight(idx),
    };
  }), [scales, results, scaleAnalyses, questions]);

  const radarData = useMemo(() => reportData.map((d) => ({
    name: d.scaleName,
    score: d.normalizedScore,
    calibratedScore: d.calibratedScore,
    fullMark: 100,
    color: d.color,
  })), [reportData]);

  const { strengths, developmentAreas } = getStrengthsAndDevelopmentAreas(results, scales);

  const cardsMap = new Map(participantCards.map(c => [c.scale_id, c]));

  const hasData = reportData.some(d => d.normalizedScore > 0) || responses.length > 0;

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
        return <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400">Dengeli Profil</span>;
    }
  };

  const getBiasColor = (label: 'consistent' | 'under' | 'over') => {
    switch (label) {
      case 'under': return 'bg-blue-100 text-blue-700 dark:bg-blue-900/30 dark:text-blue-400';
      case 'over': return 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400';
      default: return 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400';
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

      {/* Tab Navigation */}
      <div className="flex gap-2 border-b border-border dark:border-border-dark no-print">
        {[
          { id: 'overview', label: 'Genel Bakış', icon: '📊' },
          { id: 'details', label: 'Detaylar', icon: '📋' },
          { id: 'cards', label: 'Gelişim Kartları', icon: '🎯' },
          { id: 'responses', label: 'Yanıtlar', icon: '📝' },
        ].map(tab => (
          <Button
            key={tab.id}
            variant={activeTab === tab.id ? 'primary' : 'ghost'}
            size="sm"
            onClick={() => setActiveTab(tab.id as typeof activeTab)}
            className="flex items-center gap-1"
          >
            <span>{tab.icon}</span> {tab.label}
          </Button>
        ))}
      </div>

      {/* OVERVIEW TAB */}
      {activeTab === 'overview' && hasData && analysis && (
        <>
          {/* Overall Summary Cards */}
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

          {/* Strengths & Development Areas */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <Card>
              <CardTitle className="flex items-center gap-2 text-green-600 dark:text-green-400">💪 Güçlü Yönler (En Yüksek 3)</CardTitle>
              <CardContent>
                {strengths.length > 0 ? (
                  <div className="space-y-3">
                    {strengths.map((s, idx) => {
                      const rd = reportData.find(r => r.scaleId === s.scale_id);
                      const c = rd?.color || '#6366F1';
                      const cl = rd?.colorLight || '#818CF8';
                      return (
                        <div key={s.scale_id} className="p-3 rounded-xl border" style={{ backgroundColor: `${cl}15`, borderColor: `${cl}40` }}>
                          <div className="flex items-center justify-between">
                            <span className="font-medium text-dark dark:text-light">{idx + 1}. {s.scaleName}</span>
                            <span className="text-sm font-semibold" style={{ color: c }}>%{s.normalized_score.toFixed(1)}</span>
                          </div>
                          <p className="text-xs text-gray-600 dark:text-gray-400 mt-1">{s.band_label}</p>
                        </div>
                      );
                    })}
                  </div>
                ) : (
                  <p className="text-gray-500 dark:text-gray-400 text-center py-4">Veri yetersiz</p>
                )}
              </CardContent>
            </Card>
            <Card>
              <CardTitle className="flex items-center gap-2 text-amber-600 dark:text-amber-400">🌱 Gelişim Alanları (En Düşük 3)</CardTitle>
              <CardContent>
                {developmentAreas.length > 0 ? (
                  <div className="space-y-3">
                    {developmentAreas.map((d, idx) => {
                      const rd = reportData.find(r => r.scaleId === d.scale_id);
                      const c = rd?.color || '#EF4444';
                      const cl = rd?.colorLight || '#F87171';
                      return (
                        <div key={d.scale_id} className="p-3 rounded-xl border" style={{ backgroundColor: `${cl}15`, borderColor: `${cl}40` }}>
                          <div className="flex items-center justify-between">
                            <span className="font-medium text-dark dark:text-light">{idx + 1}. {d.scaleName}</span>
                            <span className="text-sm font-semibold" style={{ color: c }}>%{d.normalized_score.toFixed(1)}</span>
                          </div>
                          <p className="text-xs text-gray-600 dark:text-gray-400 mt-1">{d.band_label}</p>
                        </div>
                      );
                    })}
                  </div>
                ) : (
                  <p className="text-gray-500 dark:text-gray-400 text-center py-4">Veri yetersiz</p>
                )}
              </CardContent>
            </Card>
          </div>

          {/* Charts */}
          <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
            {/* Bar Chart */}
            <Card className={printMode ? 'border-none shadow-none' : ''}>
              <CardTitle>Ölçek Puanları (Normalize 0-100)</CardTitle>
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
                        radius={[0, 4, 4, 0]}
                        maxBarSize={40}
                        label={{
                          position: 'right',
                          offset: 5,
                          formatter: (v) => `%${(v as number).toFixed(1)}`,
                          fontSize: 11,
                          fontWeight: 'bold',
                        }}
                      >
                        {reportData.map((d) => (
                          <Cell key={d.scaleId} fill={d.color} />
                        ))}
                      </Bar>
                    </BarChart>
                  </ResponsiveContainer>
                </div>
              </CardContent>
            </Card>

            {/* Radar Chart */}
            <Card className={printMode ? 'border-none shadow-none' : ''}>
              <CardTitle>Yetkinlik Haritası (Radar/Örümcek Grafiği)</CardTitle>
              <CardContent>
                <div className="h-72">
                  <ResponsiveContainer width="100%" height="100%">
                    <RadarChart
                      cx="50%"
                      cy="50%"
                      innerRadius={25}
                      outerRadius={100}
                      data={radarData}
                    >
                      <PolarGrid gridType="polygon" stroke="#D1D5DB" strokeWidth={1} />
                      <PolarAngleAxis
                        dataKey="name"
                        stroke="#374151"
                        fontSize={11}
                        fontWeight={500}
                        tickLine={false}
                      />
                      <PolarRadiusAxis
                        angle={30}
                        domain={[0, 100]}
                        tickCount={5}
                        stroke="#374151"
                        fontSize={10}
                        tickFormatter={(v) => `%${v}`}
                        axisLine={false}
                        tickLine={false}
                      />
                      <Tooltip
                        formatter={(value, name) => [`%${(value as number ?? 0).toFixed(1)}`, String(name)]}
                        contentStyle={{ backgroundColor: '#fff', border: '1px solid #E5E7EB', borderRadius: '8px', boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}
                      />
                      <Legend
                        layout="horizontal"
                        align="center"
                        verticalAlign="bottom"
                        iconType="circle"
                        iconSize={8}
                        formatter={(name) => name}
                        wrapperStyle={{ paddingTop: '8px', paddingBottom: '4px' }}
                      />
                      {RADAR_SERIES.map((series) => (
                        <Radar
                          key={series.dataKey}
                          name={series.name}
                          dataKey={series.dataKey}
                          stroke={series.stroke}
                          fill={series.fill}
                          fillOpacity={series.fillOpacity}
                          strokeWidth={series.strokeWidth}
                          strokeDasharray={series.strokeDasharray}
                          dot={false}
                        />
                      ))}
                    </RadarChart>
                  </ResponsiveContainer>
                </div>
                <div className="flex items-center justify-center gap-4 mt-3 text-sm flex-wrap">
                  <div className="flex items-center gap-1">
                    <div className="w-3 h-3 rounded" style={{ backgroundColor: RADAR_SERIES[0].stroke }} />
                    <span>{RADAR_SERIES[0].name}</span>
                  </div>
                  <div className="flex items-center gap-1">
                    <div className="w-3 h-3 rounded" style={{ backgroundColor: RADAR_SERIES[1].stroke }} />
                    <span>{RADAR_SERIES[1].name}</span>
                  </div>
                  <div className="flex items-center gap-1">
                    <div className="w-3 h-3 rounded" style={{ backgroundColor: RADAR_SERIES[2].stroke }} />
                    <span>{RADAR_SERIES[2].name}</span>
                  </div>
                </div>
              </CardContent>
            </Card>
          </div>
        </>
      )}

      {/* DETAILS TAB */}
      {activeTab === 'details' && hasData && (
        <>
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
                    <th className="pb-3 font-medium">Cevap Tarzı</th>
                    <th className="pb-3 font-medium">Bant</th>
                    <th className="pb-3 font-medium">Eğitmen Notu / Kalibrasyon</th>
                    <th className="pb-3 font-medium">İşlem</th>
                  </tr>
                </thead>
                <tbody>
                  {reportData.map((d) => {
                    const note = instructorNotes.find(n => n.scaleId === d.scaleId);
                    const isExpanded = expandedScaleId === d.scaleId;
                    return (
                      <tr key={d.scaleId} className="border-b border-border/50 dark:border-border-dark/50">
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
                        <td className="py-3">
                          <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${getBiasColor(d.biasLabel)}`}>
                            {getBiasBadge(d.biasLabel).props.children}
                          </span>
                        </td>
                        <td className="py-3 text-gray-600 dark:text-gray-400">{d.bandLabel || '-'}</td>
                        <td className="py-3">
                          <div className="flex flex-col gap-1">
                            <Input
                              type="number"
                              placeholder="Kalibre puan (0-100)"
                              value={note?.calibratedScore || ''}
                              onChange={(e) => handleNoteChange(d.scaleId, 'calibratedScore', e.target.value)}
                              className="text-xs h-8"
                              min={0}
                              max={100}
                              step={0.1}
                            />
                            <Input
                              placeholder="Eğitmen notu..."
                              value={note?.note || ''}
                              onChange={(e) => handleNoteChange(d.scaleId, 'note', e.target.value)}
                              className="text-xs h-8"
                            />
                          </div>
                        </td>
                        <td className="py-3">
                          <Button
                            variant="ghost"
                            size="sm"
                            onClick={() => setExpandedScaleId(isExpanded ? null : d.scaleId)}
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

        {/* Conflicting Pairs Detail */}
        {reportData.some(d => d.conflictingPairs.length > 0) && (
          <div className="space-y-4">
            {reportData.map((d) => {
              const isExpanded = expandedScaleId === d.scaleId;
              if (!isExpanded || d.conflictingPairs.length === 0) return null;
              return (
                <Card key={d.scaleId} className="bg-amber-50 dark:bg-amber-900/10 border-amber-200 dark:border-amber-800">
                  <CardContent className="pt-2 pb-6">
                    <div className="flex items-center justify-between mb-3">
                      <h4 className="font-medium text-amber-800 dark:text-amber-300">
                        {d.scaleName} — Çelişen Soru Çiftleri ({d.conflictingPairs.length})
                      </h4>
                      <Button variant="ghost" size="sm" onClick={() => setExpandedScaleId(null)}>Kapat</Button>
                    </div>
                    <div className="space-y-2">
                      {d.conflictingPairs.slice(0, 5).map((pair, idx) => (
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
                            Sapma: {pair.deviation} puan — Düzenli ve ters maddede aday kendisiyle çelişiyor.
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
        </>
      )}

      {/* CARDS TAB - 3rd Step Target/Behavior/Development Cards */}
      {activeTab === 'cards' && (
        <div className="space-y-4">
          {reportData.map((d) => {
            const card = cardsMap.get(d.scaleId);
            const scaleAnalysis = scaleAnalyses.find(a => a.scaleId === d.scaleId);
            return (
              <Card key={d.scaleId} variant="outlined" className="bg-gradient-to-br from-surface/50 to-background">
                <CardContent className="pt-5">
                  <div className="flex items-center justify-between mb-4">
                    <div>
                      <h3 className="text-lg font-semibold text-dark dark:text-light">{d.scaleName}</h3>
                      <div className="flex items-center gap-3 mt-1 text-sm">
                        <span className="text-gray-500 dark:text-gray-400">Normalize: %{d.normalizedScore.toFixed(1)}</span>
                        <span className={`inline-flex items-center px-2 py-0.5 rounded text-xs font-medium ${getBiasColor(d.biasLabel)}`}>
                          {getBiasBadge(d.biasLabel).props.children}
                        </span>
                        <span className="text-primary font-medium">Kalibre: %{d.calibratedScore.toFixed(1)}</span>
                        {scaleAnalysis && (
                          <span className="text-xs text-gray-500 dark:text-gray-400">Tutarlılık: %{scaleAnalysis.consistencyRatio}</span>
                        )}
                      </div>
                    </div>
                  </div>

                  <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div className="bg-blue-50 dark:bg-blue-900/20 border border-blue-200 dark:border-blue-800 rounded-xl p-4">
                      <label className="block text-sm font-medium text-blue-800 dark:text-blue-300 mb-2 flex items-center gap-1">
                        🎯 Hedef: Ne ulaşmak istiyorum?
                      </label>
                      <div className="min-h-[100px] p-3 bg-white dark:bg-gray-800 rounded-lg border border-blue-100 dark:border-blue-800 text-sm text-gray-700 dark:text-gray-300 whitespace-pre-wrap">
                        {card?.target_text || '<Katılımcı henüz doldurmadı>'}
                      </div>
                    </div>

                    <div className="bg-purple-50 dark:bg-purple-900/20 border border-purple-200 dark:border-purple-800 rounded-xl p-4">
                      <label className="block text-sm font-medium text-purple-800 dark:text-purple-300 mb-2 flex items-center gap-1">
                        📋 Davranış: Şu an nasıl davranıyorum?
                      </label>
                      <div className="min-h-[100px] p-3 bg-white dark:bg-gray-800 rounded-lg border border-purple-100 dark:border-purple-800 text-sm text-gray-700 dark:text-gray-300 whitespace-pre-wrap">
                        {card?.behavior_text || '<Katılımcı henüz doldurmadı>'}
                      </div>
                    </div>

                    <div className="bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 rounded-xl p-4">
                      <label className="block text-sm font-medium text-green-800 dark:text-green-300 mb-2 flex items-center gap-1">
                        🌱 Gelişim: Ne yapmalıyım?
                      </label>
                      <div className="min-h-[100px] p-3 bg-white dark:bg-gray-800 rounded-lg border border-green-100 dark:border-green-800 text-sm text-gray-700 dark:text-gray-300 whitespace-pre-wrap">
                        {card?.development_text || '<Katılımcı henüz doldurmadı>'}
                      </div>
                    </div>
                  </div>
                </CardContent>
              </Card>
            );
          })}
          {reportData.length === 0 && (
            <Card className="text-center py-12">
              <CardContent>
                <p className="text-gray-500 dark:text-gray-400">Ölçek verisi bulunamadı.</p>
              </CardContent>
            </Card>
          )}
        </div>
      )}

      {/* RESPONSES TAB - Participant's actual answers */}
      {activeTab === 'responses' && hasData && (
        <div className="space-y-6">
          {scales.map((scale) => {
            const scaleQs = questions.filter(q => q.scale_id === scale.id);
            const scaleResponsesData = scaleQs.map(q => {
              const response = responses.find(r => r.question_id === q.id);
              return {
                question: q,
                value: response?.value,
              };
            });

            return (
              <Card key={scale.id} variant="outlined">
                <CardTitle className="flex items-center justify-between">
                  <span>{scale.name}</span>
                  <span className="text-sm text-gray-500 dark:text-gray-400">
                    {scaleResponsesData.filter(r => r.value !== undefined).length} / {scaleQs.length} cevaplandı
                  </span>
                </CardTitle>
                <CardContent>
                  <div className="space-y-3">
                    {scaleResponsesData.map((r, idx) => (
                      <div
                        key={r.question.id}
                        className="p-4 bg-surface dark:bg-surface-dark rounded-xl border border-border dark:border-border-dark"
                      >
                        <div className="flex items-start justify-between gap-4">
                          <div className="flex-1">
                            <p className="text-sm font-medium text-dark dark:text-light mb-1">
                              <span className="text-gray-500 dark:text-gray-400 mr-2">S{idx + 1}.</span>
                              {r.question.text}
                            </p>
                            <p className="text-xs text-gray-500 dark:text-gray-400">
                              {r.question.reverse_score ? '🔄 Ters puanlanmalı madde' : '➡️ Düzenli madde'}
                            </p>
                          </div>
                          <div className="flex items-center gap-3">
                            {r.value !== undefined && (
                              <span className="inline-flex items-center px-3 py-1 rounded-full text-sm font-bold bg-primary text-white dark:bg-primary/80">
                                {r.value} / 5
                              </span>
                            )}
                            {r.value === undefined && (
                              <span className="text-sm text-gray-400 dark:text-gray-500">Cevaplanmamış</span>
                            )}
                            {r.question.reverse_score && r.value !== undefined && (
                              <span className="text-xs text-gray-500 dark:text-gray-400 bg-gray-100 dark:bg-gray-800 px-2 py-1 rounded">
                                Ters puan: {6 - r.value}
                              </span>
                            )}
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>
                </CardContent>
              </Card>
            );
          })}
        </div>
      )}

      {/* No Data State */}
      {!hasData && (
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