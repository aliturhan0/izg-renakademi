import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../../lib/supabase';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid,
  Tooltip, Legend, ResponsiveContainer
} from 'recharts';

interface Company {
  id: string;
  name: string;
}

interface Inventory {
  id: string;
  title: string;
  company_id: string;
}

interface ReportData {
  companyName: string;
  inventoryTitle: string;
  totalParticipants: number;
  completedCount: number;
  completionRate: number;
  scaleAverages: Record<string, number>;
}

const COLORS = ['#ea580c', '#dc2626', '#000000', '#6b7280', '#9ca3af', '#f97316', '#ef4444', '#374151'];

export function Reports() {
  const [companies, setCompanies] = useState<Company[]>([]);
  const [inventories, setInventories] = useState<Inventory[]>([]);
  const [selectedCompanyId, setSelectedCompanyId] = useState('');
  const [selectedInventoryId, setSelectedInventoryId] = useState('');
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState<{ type: 'success' | 'error'; text: string } | null>(null);
  const [reportData, setReportData] = useState<ReportData[]>([]);

  const fetchCompanies = useCallback(async () => {
    const { data } = await supabase.from('companies').select('id, name').order('name');
    if (data) setCompanies(data);
  }, []);

  const fetchInventories = useCallback(async () => {
    const { data } = await supabase.from('inventories').select('id, title, company_id').order('title');
    if (data) setInventories(data);
  }, []);

  useEffect(() => {
    fetchCompanies();
    fetchInventories();
  }, [fetchCompanies, fetchInventories]);

  const fetchReportData = useCallback(async () => {
    if (!selectedInventoryId && !selectedCompanyId) return;
    setLoading(true);
    setMessage(null);

    try {
      let inventoryIds: string[] = [];

      if (selectedInventoryId) {
        inventoryIds = [selectedInventoryId];
      } else if (selectedCompanyId) {
        const companyInventories = inventories.filter(i => i.company_id === selectedCompanyId);
        inventoryIds = companyInventories.map(i => i.id);
      }

      const allReports: ReportData[] = [];

      for (const invId of inventoryIds) {
        const inventory = inventories.find(i => i.id === invId);
        if (!inventory) continue;

        const { data: participants } = await supabase
          .from('participants')
          .select(`
            id,
            full_name,
            completed_at,
            assignment_id,
            assignments:assignment_id (
              token,
              company_id,
              companies:company_id (name),
              inventories:inventory_id (title)
            ),
            results (
              scale_id,
              normalized_score,
              scales:name
            )
          `)
          .eq('assignments.inventories.id', invId);

        if (!participants || participants.length === 0) continue;

        const total = participants.length;
        const completed = participants.filter(p => p.completed_at);
        const completedCount = completed.length;
        const completionRate = total > 0 ? (completedCount / total) * 100 : 0;

        const scaleAverages: Record<string, number[]> = {};
        completed.forEach(p => {
          (p.results || []).forEach((r: any) => {
            const name = r.scales?.name || r.scale_id;
            if (!scaleAverages[name]) scaleAverages[name] = [];
            scaleAverages[name].push(r.normalized_score || 0);
          });
        });

        const avgScores: Record<string, number> = {};
        Object.entries(scaleAverages).forEach(([name, scores]) => {
          avgScores[name] = scores.length > 0
            ? scores.reduce((a, b) => a + b, 0) / scores.length
            : 0;
        });

        // Get company from assignment's company relationship
        const assignmentRaw = participants[0]?.assignments;
        const assignment = Array.isArray(assignmentRaw) ? assignmentRaw[0] : assignmentRaw;
        const companies = (assignment as any)?.companies;
        const companyName = Array.isArray(companies) ? companies[0]?.name : companies?.name || 'Bilinmeyen';

        allReports.push({
          companyName,
          inventoryTitle: inventory.title,
          totalParticipants: total,
          completedCount,
          completionRate,
          scaleAverages: avgScores,
        });
      }

      setReportData(allReports);
    } catch (err) {
      console.error('Fetch report error:', err);
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Rapor yüklenemedi' });
    } finally {
      setLoading(false);
    }
  }, [selectedCompanyId, selectedInventoryId, inventories]);

  useEffect(() => {
    fetchReportData();
  }, [fetchReportData]);

  const filteredInventories = inventories.filter(
    i => !selectedCompanyId || i.company_id === selectedCompanyId
  );

  const chartData = reportData.map((r) => ({
    name: r.inventoryTitle,
    completionRate: Math.round(r.completionRate * 10) / 10,
    ...r.scaleAverages,
  }));

  const scaleNames = [...new Set(reportData.flatMap(r => Object.keys(r.scaleAverages)))];

  return (
    <div className="max-w-6xl mx-auto space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-dark dark:text-light">Raporlar</h1>
        <p className="text-gray-600 dark:text-gray-400 mt-1">Şirket ve envanter bazlı tamamlanma ve ölçek ortalamaları</p>
      </div>

      {/* Filters */}
      <Card>
        <CardTitle>Filtreler</CardTitle>
        <CardContent className="pt-4 space-y-4">
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Şirket</label>
              <select
                className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                value={selectedCompanyId}
                onChange={(e) => {
                  setSelectedCompanyId(e.target.value);
                  setSelectedInventoryId('');
                }}
              >
                <option value="">Tüm şirketler</option>
                {companies.map(c => (
                  <option key={c.id} value={c.id}>{c.name}</option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Envanter</label>
              <select
                className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                value={selectedInventoryId}
                onChange={(e) => setSelectedInventoryId(e.target.value)}
              >
                <option value="">Tüm envanterler (şirket filtresine göre)</option>
                {filteredInventories.map(i => (
                  <option key={i.id} value={i.id}>{i.title}</option>
                ))}
              </select>
              {filteredInventories.length === 0 && selectedCompanyId && (
                <p className="text-sm text-amber-600 dark:text-amber-400 mt-1">Bu şirkete ait envanter yok</p>
              )}
            </div>

            <div className="flex items-end">
              <Button onClick={fetchReportData} disabled={loading} className="w-full sm:w-auto">
                {loading ? 'Yükleniyor...' : 'Raporu Getir'}
              </Button>
            </div>
          </div>

          {message && (
            <div className={`p-3 rounded-xl text-sm ${
              message.type === 'success'
                ? 'bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 text-green-700 dark:text-green-300'
                : 'bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 text-red-700 dark:text-red-300'
            }`}>
              {message.text}
            </div>
          )}
        </CardContent>
      </Card>

      {/* Summary Cards */}
      {reportData.length > 0 && (() => {
        const totalParticipants = reportData.reduce((a, b) => a + b.totalParticipants, 0);
        const totalCompleted = reportData.reduce((a, b) => a + b.completedCount, 0);
        const avgRate = reportData.length > 0
          ? reportData.reduce((a, b) => a + b.completionRate, 0) / reportData.length
          : 0;
        const inventoryCount = reportData.length;
        return (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            <Card>
              <CardContent className="pt-6 text-center">
                <p className="text-3xl font-bold text-primary dark:text-primary">{totalParticipants}</p>
                <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">Toplam Katılımcı</p>
              </CardContent>
            </Card>
            <Card>
              <CardContent className="pt-6 text-center">
                <p className="text-3xl font-bold text-green-600 dark:text-green-400">{totalCompleted}</p>
                <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">Tamamlayan</p>
              </CardContent>
            </Card>
            <Card>
              <CardContent className="pt-6 text-center">
                <p className="text-3xl font-bold text-blue-600 dark:text-blue-400">{avgRate.toFixed(1)}%</p>
                <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">Ort. Tamamlanma</p>
              </CardContent>
            </Card>
            <Card>
              <CardContent className="pt-6 text-center">
                <p className="text-3xl font-bold text-purple-600 dark:text-purple-400">{inventoryCount}</p>
                <p className="text-sm text-gray-500 dark:text-gray-400 mt-1">Envanter Sayısı</p>
              </CardContent>
            </Card>
          </div>
        );
      })()}

      {/* Completion Rate Chart */}
      {reportData.length > 0 && (
        <Card>
          <CardTitle>Tamamlanma Oranı (%)</CardTitle>
          <CardContent className="pt-4">
            <div className="h-64">
              <ResponsiveContainer width="100%" height="100%">
                <BarChart data={chartData} layout="vertical">
                  <CartesianGrid strokeDasharray="3 3" stroke="#e5e7eb" />
                  <XAxis type="number" domain={[0, 100]} tickFormatter={v => `${v}%`} />
                  <YAxis type="category" dataKey="name" width={180} tick={{ fontSize: 12 }} />
                  <Tooltip
                    formatter={(value) => [`%${Number(value).toFixed(1)}`, 'Tamamlanma']}
                    contentStyle={{
                      backgroundColor: 'var(--background)',
                      border: '1px solid var(--border)',
                      borderRadius: '8px',
                    }}
                  />
                  <Legend />
                  <Bar dataKey="completionRate" name="Tamamlanma %" fill="#ea580c" radius={[0, 4, 4, 0]} />
                </BarChart>
              </ResponsiveContainer>
            </div>
          </CardContent>
        </Card>
      )}

      {/* Scale Averages Chart */}
      {reportData.length > 0 && scaleNames.length > 0 && (
        <Card>
          <CardTitle>Ölçek Ortalamaları (Normalize 0-100)</CardTitle>
          <CardContent className="pt-4">
            <div className="h-80">
              <ResponsiveContainer width="100%" height="100%">
                <BarChart data={chartData} layout="vertical">
                  <CartesianGrid strokeDasharray="3 3" stroke="#e5e7eb" />
                  <XAxis type="number" domain={[0, 100]} tickFormatter={v => `${v}`} />
                  <YAxis type="category" dataKey="name" width={180} tick={{ fontSize: 12 }} />
                  <Tooltip
                    formatter={(value, name) => [Number(value).toFixed(1), String(name)]}
                    contentStyle={{
                      backgroundColor: 'var(--background)',
                      border: '1px solid var(--border)',
                      borderRadius: '8px',
                    }}
                  />
                  <Legend />
                  {scaleNames.map((scale, i) => (
                    <Bar
                      key={scale}
                      dataKey={scale}
                      name={scale}
                      fill={COLORS[i % COLORS.length]}
                      radius={[0, 4, 4, 0]}
                    />
                  ))}
                </BarChart>
              </ResponsiveContainer>
            </div>
          </CardContent>
        </Card>
      )}

      {/* Detailed Table */}
      {reportData.length > 0 && (
        <Card>
          <CardTitle>Detaylı Tablo</CardTitle>
          <CardContent className="pt-4">
            <div className="overflow-x-auto">
              <table className="w-full text-sm">
                <thead>
                  <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
                    <th className="p-3 font-medium">Şirket</th>
                    <th className="p-3 font-medium">Envanter</th>
                    <th className="p-3 font-medium text-center">Toplam</th>
                    <th className="p-3 font-medium text-center">Tamamlayan</th>
                    <th className="p-3 font-medium text-center">Tamamlanma %</th>
                    {scaleNames.map(name => (
                      <th key={name} className="p-3 font-medium text-center">{name}</th>
                    ))}
                  </tr>
                </thead>
                <tbody>
                  {reportData.map((r, i) => (
                    <tr key={i} className="border-b border-border/50 dark:border-border-dark/50">
                      <td className="p-3 font-medium text-dark dark:text-light">{r.companyName}</td>
                      <td className="p-3 text-gray-600 dark:text-gray-400">{r.inventoryTitle}</td>
                      <td className="p-3 text-center text-gray-700 dark:text-gray-300">{r.totalParticipants}</td>
                      <td className="p-3 text-center text-green-600 dark:text-green-400">{r.completedCount}</td>
                      <td className="p-3 text-center text-blue-600 dark:text-blue-400 font-medium">{r.completionRate.toFixed(1)}%</td>
                      {scaleNames.map(name => (
                        <td key={name} className="p-3 text-center text-gray-700 dark:text-gray-300">
                          {r.scaleAverages[name] ? r.scaleAverages[name].toFixed(1) : '-'}
                        </td>
                      ))}
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
          </CardContent>
        </Card>
      )}

      {reportData.length === 0 && !loading && (
        <Card>
          <CardContent className="pt-12 text-center">
            <svg className="w-16 h-16 mx-auto text-gray-300 dark:text-gray-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            <p className="text-gray-500 dark:text-gray-400">Rapor verisi bulunamadı. Filtreleri seçip "Raporu Getir" butonuna basın.</p>
          </CardContent>
        </Card>
      )}
    </div>
  );
}