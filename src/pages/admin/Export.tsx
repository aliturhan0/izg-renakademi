import { useState, useEffect, useCallback } from 'react';
import * as XLSX from 'xlsx';
import { supabase } from '../../lib/supabase';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';

interface Company {
  id: string;
  name: string;
}

interface Inventory {
  id: string;
  title: string;
  company_id: string;
}

interface ExportParticipant {
  id: string;
  full_name: string;
  email: string | null;
  position: string | null;
  department: string | null;
  company_name: string;
  inventory_title: string;
  completed_at: string | null;
  created_at: string;
  status: string;
  scale_scores: Record<string, { normalized: number; raw: number; band: string | null; comment: string | null }>;
}

export function ExportPage() {
  const [companies, setCompanies] = useState<Company[]>([]);
  const [inventories, setInventories] = useState<Inventory[]>([]);
  const [selectedCompanyId, setSelectedCompanyId] = useState('');
  const [selectedInventoryId, setSelectedInventoryId] = useState('');
  const [format, setFormat] = useState<'xlsx' | 'csv'>('xlsx');
  const [includeDetails, setIncludeDetails] = useState(true);
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState<{ type: 'success' | 'error'; text: string } | null>(null);
  const [previewData, setPreviewData] = useState<ExportParticipant[]>([]);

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

  const fetchPreviewData = useCallback(async () => {
    if (!selectedInventoryId) return;
    setLoading(true);
    try {
      const { data } = await supabase
        .from('participants')
        .select(`
          id,
          full_name,
          email,
          position,
          department,
          completed_at,
          created_at,
          assignments:inventory_id (
            token,
            inventories:title,
            companies:name
          ),
          results (
            scale_id,
            normalized_score,
            raw_score,
            band_label,
            band_comment,
            scales:name
          )
        `)
        .eq('assignments.inventory_id', selectedInventoryId)
        .order('created_at', { ascending: false });

      if (data) {
        const mapped = data.map(p => ({
          id: p.id,
          full_name: p.full_name,
          email: p.email,
          position: p.position,
          department: p.department,
          company_name: (p.assignments as any)?.inventories?.companies?.name || 'Bilinmeyen',
          inventory_title: (p.assignments as any)?.inventories?.title || 'Bilinmeyen',
          completed_at: p.completed_at,
          created_at: p.created_at,
          status: p.completed_at ? 'completed' : 'in_progress',
          scale_scores: Object.fromEntries(
            (p.results || []).map((r: any) => [
              r.scales?.name || r.scale_id,
              {
                normalized: r.normalized_score,
                raw: r.raw_score,
                band: r.band_label,
                comment: r.band_comment,
              }
            ])
          ),
        }));
        setPreviewData(mapped);
      }
    } catch (err) {
      console.error('Fetch preview error:', err);
    } finally {
      setLoading(false);
    }
  }, [selectedInventoryId]);

  useEffect(() => {
    if (selectedInventoryId) {
      fetchPreviewData();
    } else {
      setPreviewData([]);
    }
  }, [selectedInventoryId, selectedCompanyId]);

  const handleExport = async () => {
    if (!selectedInventoryId) {
      setMessage({ type: 'error', text: 'Lütfen bir envanter seçin' });
      return;
    }
    if (previewData.length === 0) {
      setMessage({ type: 'error', text: 'Dışa aktarılacak veri yok' });
      return;
    }

    setLoading(true);
    setMessage(null);

    try {
      const wsData = previewData.map(p => {
        const base = {
          'ID': p.id,
          'Ad Soyad': p.full_name,
          'E-posta': p.email || '',
          'Pozisyon': p.position || '',
          'Departman': p.department || '',
          'Şirket': p.company_name,
          'Envanter': p.inventory_title,
          'Durum': p.status === 'completed' ? 'Tamamlandı' : 'Devam Ediyor',
          'Kayıt Tarihi': new Date(p.created_at).toLocaleDateString('tr-TR'),
          'Tamamlanma Tarihi': p.completed_at ? new Date(p.completed_at).toLocaleDateString('tr-TR') : '',
        };

        if (includeDetails) {
          Object.entries(p.scale_scores).forEach(([scaleName, scores]) => {
            (base as any)[`${scaleName} - Normalize (0-100)`] = scores.normalized.toFixed(1);
            (base as any)[`${scaleName} - Ham Puan`] = scores.raw;
            (base as any)[`${scaleName} - Bant`] = scores.band || '';
            (base as any)[`${scaleName} - Yorum`] = scores.comment || '';
          });
        }

        return base;
      });

      const wb = XLSX.utils.book_new();
      const ws = XLSX.utils.json_to_sheet(wsData);
      XLSX.utils.book_append_sheet(wb, ws, 'Katılımcılar');

      if (format === 'csv') {
        const csv = XLSX.utils.sheet_to_csv(ws);
        const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = `export-${selectedInventoryId}-${Date.now()}.csv`;
        a.click();
        URL.revokeObjectURL(url);
      } else {
        XLSX.writeFile(wb, `export-${selectedInventoryId}-${Date.now()}.xlsx`);
      }

      setMessage({ type: 'success', text: `${previewData.length} kayıt ${format.toUpperCase()} olarak indirildi` });
    } catch (err) {
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Dışa aktarma hatası' });
    } finally {
      setLoading(false);
    }
  };

  const handleCompanyReport = async () => {
    if (!selectedCompanyId) {
      setMessage({ type: 'error', text: 'Lütfen bir şirket seçin' });
      return;
    }

    setLoading(true);
    setMessage(null);

    try {
      const { data: companyInventories } = await supabase
        .from('inventories')
        .select('id, title')
        .eq('company_id', selectedCompanyId);

      if (!companyInventories || companyInventories.length === 0) {
        setMessage({ type: 'error', text: 'Bu şirketin envanteri yok' });
        return;
      }

      const allData: any[] = [];
      const summaryData: any[] = [];

      for (const inv of companyInventories) {
        const { data: participants } = await supabase
          .from('participants')
          .select(`
            id,
            full_name,
            email,
            position,
            department,
            completed_at,
            created_at,
            assignments:inventory_id (token),
            results (
              scale_id,
              normalized_score,
              raw_score,
              band_label,
              band_comment,
              scales:name
            )
          `)
          .eq('assignments.inventory_id', inv.id);

        if (participants && participants.length > 0) {
          participants.forEach(p => {
            const base = {
              'Envanter': inv.title,
              'ID': p.id,
              'Ad Soyad': p.full_name,
              'E-posta': p.email || '',
              'Pozisyon': p.position || '',
              'Departman': p.department || '',
              'Durum': p.completed_at ? 'Tamamlandı' : 'Devam Ediyor',
              'Kayıt Tarihi': new Date(p.created_at).toLocaleDateString('tr-TR'),
              'Tamamlanma': p.completed_at ? new Date(p.completed_at).toLocaleDateString('tr-TR') : '',
            };
            (p.results || []).forEach((r: any) => {
              (base as any)[`${r.scales?.name || r.scale_id} - Normalize`] = r.normalized_score?.toFixed(1);
              (base as any)[`${r.scales?.name || r.scale_id} - Ham`] = r.raw_score;
              (base as any)[`${r.scales?.name || r.scale_id} - Bant`] = r.band_label || '';
              (base as any)[`${r.scales?.name || r.scale_id} - Yorum`] = r.band_comment || '';
            });
            allData.push(base);
          });

          const completed = participants.filter(p => p.completed_at);
          const total = participants.length;
          const completedCount = completed.length;

          const scaleAverages: Record<string, number[]> = {};
          completed.forEach(p => {
            (p.results || []).forEach((r: any) => {
              const name = r.scales?.name || r.scale_id;
              if (!scaleAverages[name]) scaleAverages[name] = [];
              scaleAverages[name].push(r.normalized_score || 0);
            });
          });

          const avgRow: any = {
            'Envanter': inv.title,
            'Toplam Katılımcı': total,
            'Tamamlayan': completedCount,
            'Tamamlanma Oranı (%)': total > 0 ? ((completedCount / total) * 100).toFixed(1) : '0',
          };
          Object.entries(scaleAverages).forEach(([name, scores]) => {
            avgRow[`${name} - Ortalama`] = scores.length > 0
              ? (scores.reduce((a, b) => a + b, 0) / scores.length).toFixed(1)
              : '-';
          });
          summaryData.push(avgRow);
        }
      }

      const wb = XLSX.utils.book_new();

      if (allData.length > 0) {
        const ws1 = XLSX.utils.json_to_sheet(allData);
        XLSX.utils.book_append_sheet(wb, ws1, 'Detaylı Veri');
      }

      if (summaryData.length > 0) {
        const ws2 = XLSX.utils.json_to_sheet(summaryData);
        XLSX.utils.book_append_sheet(wb, ws2, 'Şirket Özeti');
      }

      const company = companies.find(c => c.id === selectedCompanyId);
      XLSX.writeFile(wb, `company-report-${company?.name || selectedCompanyId}-${Date.now()}.xlsx`);

      setMessage({ type: 'success', text: `Şirket raporu oluşturuldu (${allData.length} kayıt, ${summaryData.length} envanter özeti)` });
    } catch (err) {
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Rapor hatası' });
    } finally {
      setLoading(false);
    }
  };

  const filteredInventories = inventories.filter(
    i => !selectedCompanyId || i.company_id === selectedCompanyId
  );

  return (
    <div className="max-w-4xl mx-auto space-y-6">
        <div>
          <h1 className="text-2xl font-bold text-dark dark:text-light">Excel / CSV Dışa Aktar</h1>
          <p className="text-gray-600 dark:text-gray-400 mt-1">Envanter veya şirket bazlı rapor indirin</p>
        </div>

        {/* Selection */}
        <Card>
          <CardTitle>Dışa Aktar Ayarları</CardTitle>
          <CardContent className="pt-6 space-y-4">
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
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
                  <option value="">Tümü / Şirket seçilmedi</option>
                  {companies.map(c => (
                    <option key={c.id} value={c.id}>{c.name}</option>
                  ))}
                </select>
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Envanter *</label>
                <select
                  className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                  value={selectedInventoryId}
                  onChange={(e) => setSelectedInventoryId(e.target.value)}
                  required
                >
                  <option value="">Envanter seçin</option>
                  {filteredInventories.map(i => (
                    <option key={i.id} value={i.id}>{i.title}</option>
                  ))}
                </select>
                {filteredInventories.length === 0 && selectedCompanyId && (
                  <p className="text-sm text-amber-600 dark:text-amber-400 mt-1">Bu şirkete ait envanter yok</p>
                )}
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Format</label>
                <select
                  className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                  value={format}
                  onChange={(e) => setFormat(e.target.value as 'xlsx' | 'csv')}
                >
                  <option value="xlsx">Excel (.xlsx)</option>
                  <option value="csv">CSV (.csv)</option>
                </select>
              </div>

              <div className="flex items-end">
                <label className="flex items-center gap-2 cursor-pointer">
                  <input
                    type="checkbox"
                    checked={includeDetails}
                    onChange={(e) => setIncludeDetails(e.target.checked)}
                    className="w-4 h-4 text-primary border-border-dark rounded focus:ring-primary"
                  />
                  <span className="text-sm text-gray-700 dark:text-gray-300">Ölçek detaylarını dahil et</span>
                </label>
              </div>
            </div>

            <div className="flex flex-wrap gap-3 pt-2">
              <Button size="lg" onClick={handleExport} disabled={loading || !selectedInventoryId || previewData.length === 0} className="w-full sm:w-auto">
                {loading ? 'Hazırlanıyor...' : `${previewData.length} kayıt ${format.toUpperCase()} indir`}
              </Button>
              <Button variant="outline" size="lg" onClick={handleCompanyReport} disabled={loading || !selectedCompanyId} className="w-full sm:w-auto">
                Şirket Toplu Raporu (XLSX)
              </Button>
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

        {/* Preview */}
        {previewData.length > 0 && (
          <Card>
            <CardTitle className="flex items-center justify-between">
              Önizleme ({previewData.length} kayıt)
              <span className="text-sm text-gray-500 dark:text-gray-400">İlk 10 kayıt gösteriliyor</span>
            </CardTitle>
            <CardContent className="pt-0">
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead>
                    <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
                      <th className="p-3 font-medium">Ad Soyad</th>
                      <th className="p-3 font-medium">Şirket</th>
                      <th className="p-3 font-medium">Durum</th>
                      <th className="p-3 font-medium">Kayıt</th>
                      {includeDetails && (
                        <>
                          <th className="p-3 font-medium">Ölçekler</th>
                        </>
                      )}
                    </tr>
                  </thead>
                  <tbody>
                    {previewData.slice(0, 10).map(p => (
                      <tr key={p.id} className="border-b border-border/50 dark:border-border-dark/50">
                        <td className="p-3 font-medium text-dark dark:text-light">{p.full_name}</td>
                        <td className="p-3 text-gray-600 dark:text-gray-400">{p.company_name}</td>
                        <td className="p-3">
                          <span className={`inline-flex items-center px-2 py-0.5 rounded-full text-xs font-medium ${
                            p.status === 'completed'
                              ? 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400'
                              : 'bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400'
                          }`}>
                            {p.status === 'completed' ? 'Tamamlandı' : 'Devam Ediyor'}
                          </span>
                        </td>
                        <td className="p-3 text-gray-500 dark:text-gray-400">
                          {new Date(p.created_at).toLocaleDateString('tr-TR')}
                        </td>
                        {includeDetails && (
                          <td className="p-3 text-gray-600 dark:text-gray-400 text-xs max-w-xs">
                            {Object.entries(p.scale_scores).map(([name, s]) => (
                              <div key={name} className="truncate">
                                {name}: %{s.normalized.toFixed(1)} ({s.band || '-'})
                              </div>
                            ))}
                          </td>
                        )}
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </CardContent>
          </Card>
        )}
      </div>
  );
}