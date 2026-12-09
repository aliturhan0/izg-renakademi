import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../../lib/supabase';
import { QRCodeSVG } from 'qrcode.react';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';
import { format } from 'date-fns';
import { tr } from 'date-fns/locale';

interface Company {
  id: string;
  name: string;
}

interface Inventory {
  id: string;
  title: string;
  company_id: string;
}

export function LinkGenerator() {
  const [companies, setCompanies] = useState<Company[]>([]);
  const [inventories, setInventories] = useState<Inventory[]>([]);
  const [selectedCompanyId, setSelectedCompanyId] = useState('');
  const [selectedInventoryId, setSelectedInventoryId] = useState('');
  const [token, setToken] = useState('');
  const [generatedLink, setGeneratedLink] = useState('');
  const [qrCodeUrl, setQrCodeUrl] = useState('');
  const [loading, setLoading] = useState(false);
  const [message, setMessage] = useState<{ type: 'success' | 'error'; text: string } | null>(null);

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

  const handleGenerate = async () => {
    if (!selectedInventoryId) {
      setMessage({ type: 'error', text: 'Lütfen bir envanter seçin' });
      return;
    }

    setLoading(true);
    setMessage(null);

    try {
      const newToken = crypto.randomUUID();
      const expiresAt = new Date();
      expiresAt.setDate(expiresAt.getDate() + 30);

      const { error } = await supabase
        .from('assignments')
        .insert({
          inventory_id: selectedInventoryId,
          company_id: selectedCompanyId || null,
          token: newToken,
          expires_at: expiresAt.toISOString(),
          status: 'active',
        });

      if (error) throw error;

      const baseUrl = window.location.origin;
      const link = `${baseUrl}/t/${newToken}`;
      const qrUrl = `${baseUrl}/t/${newToken}`;

      setToken(newToken);
      setGeneratedLink(link);
      setQrCodeUrl(qrUrl);
      setMessage({ type: 'success', text: 'Link ve QR kod başarıyla oluşturuldu' });
    } catch (err) {
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Oluşturma hatası' });
    } finally {
      setLoading(false);
    }
  };

  const copyToClipboard = async (text: string) => {
    try {
      await navigator.clipboard.writeText(text);
      setMessage({ type: 'success', text: 'Kopyalandı!' });
      setTimeout(() => setMessage(null), 2000);
    } catch {
      setMessage({ type: 'error', text: 'Kopyalama başarısız' });
    }
  };

  const downloadQR = async () => {
    if (!qrCodeUrl) return;
    try {
      const canvas = document.createElement('canvas');
      const qrSize = 512;
      canvas.width = qrSize;
      canvas.height = qrSize;
      const ctx = canvas.getContext('2d');
      if (!ctx) return;

      // Create QR code using qrcode.react's internal logic
      const response = await fetch(`/api/qr?data=${encodeURIComponent(qrCodeUrl)}&size=${qrSize}`);
      if (!response.ok) throw new Error('QR generation failed');

      const blob = await response.blob();
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `qr-${token}.png`;
      a.click();
      URL.revokeObjectURL(url);
      setMessage({ type: 'success', text: 'QR kod indirildi' });
    } catch {
      // Fallback: use qrcode.react to render and download
      setMessage({ type: 'error', text: 'İndirme başarısız, tarayıcıdan "Resmi Kaydet" yapın' });
    }
  };

  const filteredInventories = inventories.filter(
    i => !selectedCompanyId || i.company_id === selectedCompanyId
  );

  return (
    <div className="max-w-3xl mx-auto space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-dark dark:text-light">Link / QR Oluşturucu</h1>
        <p className="text-gray-600 dark:text-gray-400 mt-1">Envanter ve şirket seçerek katılımcı linki ve QR kod oluşturun</p>
      </div>

      {/* Selection Form */}
      <Card>
        <CardTitle>Yeni Link Oluştur</CardTitle>
        <CardContent className="pt-6 space-y-4">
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

          <Button size="lg" onClick={handleGenerate} disabled={loading || !selectedInventoryId} className="w-full sm:w-auto">
            {loading ? 'Oluşturuluyor...' : 'Link + QR Oluştur'}
          </Button>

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

      {/* Generated Link & QR */}
      {(generatedLink || qrCodeUrl) && (
        <Card>
          <CardTitle>Oluşturulan Link ve QR Kod</CardTitle>
          <CardContent className="pt-6 space-y-6">
            {/* Link */}
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">Katılımcı Linki</label>
              <div className="flex gap-2">
                <Input
                  value={generatedLink}
                  readOnly
                  className="flex-1 bg-surface dark:bg-surface-dark"
                />
                <Button variant="outline" onClick={() => copyToClipboard(generatedLink)} size="sm">
                  Kopyala
                </Button>
              </div>
              <p className="text-xs text-gray-500 dark:text-gray-400 mt-1">
                Bu link 30 gün geçerlidir. Katılımcı girişi yapmadan envanteri doldurabilir.
              </p>
            </div>

            {/* QR Code */}
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-2">QR Kod</label>
              <div className="flex flex-col sm:flex-row items-center gap-6">
                <div className="p-4 bg-light dark:bg-surface-dark rounded-xl border border-border dark:border-border-dark">
                  <QRCodeSVG
                    value={qrCodeUrl}
                    size={200}
                    level="M"
                    includeMargin={true}
                    bgColor={window.matchMedia('(prefers-color-scheme: dark)').matches ? '#111111' : '#FFFFFF'}
                    fgColor="#F97316"
                  />
                </div>
                <div className="flex flex-col gap-2">
                  <Button variant="outline" onClick={() => copyToClipboard(generatedLink)} className="w-full sm:w-auto">
                    Linki Kopyala
                  </Button>
                  <Button variant="outline" onClick={downloadQR} className="w-full sm:w-auto">
                    QR İndir (PNG)
                  </Button>
                  <Button variant="ghost" onClick={() => window.open(generatedLink, '_blank')} className="w-full sm:w-auto">
                    Test Et
                  </Button>
                </div>
              </div>
              <p className="text-xs text-gray-500 dark:text-gray-400 mt-2">
                QR kodu sağ tıklayıp "Resmi Farklı Kaydet" ile de indirebilirsiniz.
              </p>
            </div>
          </CardContent>
        </Card>
      )}

      {/* Existing Assignments */}
      <Card>
        <CardTitle className="flex items-center justify-between">
          Mevcut Atamalar
          <Button variant="ghost" size="sm" onClick={() => window.location.reload()}>
            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
            </svg>
          </Button>
        </CardTitle>
        <CardContent className="pt-0">
          <ExistingAssignments />
        </CardContent>
      </Card>
    </div>
  );
}

function ExistingAssignments() {
  const [assignments, setAssignments] = useState<Array<{
    id: string;
    token: string;
    inventory_title: string;
    company_name: string;
    status: string;
    expires_at: string | null;
    created_at: string;
    max_participants: number | null;
    show_results: boolean;
  }>>([]);
  const [loading, setLoading] = useState(true);
  const [editingId, setEditingId] = useState<string | null>(null);
  const [editData, setEditData] = useState<{ max_participants: string; expires_at: string; show_results: boolean }>({
    max_participants: '',
    expires_at: '',
    show_results: false,
  });
  const [savingId, setSavingId] = useState<string | null>(null);
  const [message, setMessage] = useState<{ type: 'success' | 'error'; text: string } | null>(null);

  useEffect(() => {
    fetchAssignments();
  }, []);

  const fetchAssignments = async () => {
    try {
      const { data } = await supabase
        .from('assignments')
        .select(`
          id,
          token,
          status,
          expires_at,
          created_at,
          max_participants,
          show_results,
          inventories:title,
          companies:name
        `)
        .order('created_at', { ascending: false })
        .limit(20);

      if (data) {
        setAssignments(data.map(a => ({
          id: a.id,
          token: a.token,
          inventory_title: (a.inventories as any)?.title || 'Bilinmeyen',
          company_name: (a.companies as any)?.name || 'Genel',
          status: a.status,
          expires_at: a.expires_at,
          created_at: a.created_at,
          max_participants: a.max_participants,
          show_results: a.show_results,
        })));
      }
    } catch (err) {
      console.error('Fetch assignments error:', err);
    } finally {
      setLoading(false);
    }
  };

  const handleToggleStatus = async (assignmentId: string, currentStatus: string) => {
    const newStatus = currentStatus === 'active' ? 'expired' : 'active';
    try {
      const { error } = await supabase
        .from('assignments')
        .update({ status: newStatus })
        .eq('id', assignmentId);
      if (error) throw error;
      setMessage({ type: 'success', text: `Link ${newStatus === 'active' ? 'aktif' : 'pasif'} edildi` });
      fetchAssignments();
    } catch (err) {
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Durum değiştirme hatası' });
    }
  };

  const handleStartEdit = (a: typeof assignments[0]) => {
    setEditingId(a.id);
    setEditData({
      max_participants: a.max_participants?.toString() || '',
      expires_at: a.expires_at ? a.expires_at.slice(0, 16) : '',
      show_results: a.show_results,
    });
  };

  const handleCancelEdit = () => {
    setEditingId(null);
    setEditData({ max_participants: '', expires_at: '', show_results: false });
  };

  const handleSaveEdit = async (assignmentId: string) => {
    setSavingId(assignmentId);
    try {
      const updates: Record<string, any> = {};
      if (editData.max_participants !== '') {
        updates.max_participants = editData.max_participants ? parseInt(editData.max_participants, 10) : null;
      }
      if (editData.expires_at !== '') {
        updates.expires_at = editData.expires_at ? new Date(editData.expires_at).toISOString() : null;
      }
      updates.show_results = editData.show_results;

      const { error } = await supabase
        .from('assignments')
        .update(updates)
        .eq('id', assignmentId);
      if (error) throw error;
      setMessage({ type: 'success', text: 'Ayarlar kaydedildi' });
      handleCancelEdit();
      fetchAssignments();
    } catch (err) {
      setMessage({ type: 'error', text: err instanceof Error ? err.message : 'Kaydetme hatası' });
    } finally {
      setSavingId(null);
    }
  };

  const copyLink = (token: string) => {
    const link = `${window.location.origin}/t/${token}`;
    navigator.clipboard.writeText(link);
    setMessage({ type: 'success', text: 'Link kopyalandı!' });
    setTimeout(() => setMessage(null), 2000);
  };

  if (loading) {
    return <div className="flex items-center justify-center py-8"><div className="animate-pulse-soft text-primary">Yükleniyor...</div></div>;
  }

  if (assignments.length === 0) {
    return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Henüz atama yok</p>;
  }

  return (
    <div className="overflow-x-auto">
      {message && (
        <div className={`mb-4 p-3 rounded-xl text-sm ${
          message.type === 'success'
            ? 'bg-green-50 dark:bg-green-900/20 border border-green-200 dark:border-green-800 text-green-700 dark:text-green-300'
            : 'bg-red-50 dark:bg-red-900/20 border border-red-200 dark:border-red-800 text-red-700 dark:text-red-300'
        }`}>
          {message.text}
        </div>
      )}
      <table className="w-full text-sm">
        <thead>
          <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
            <th className="p-4 font-medium">Envanter</th>
            <th className="p-4 font-medium">Şirket</th>
            <th className="p-4 font-medium">Token</th>
            <th className="p-4 font-medium">Durum</th>
            <th className="p-4 font-medium">Katılımcı Limiti</th>
            <th className="p-4 font-medium">Sonuç Göster</th>
            <th className="p-4 font-medium">Sona Erme</th>
            <th className="p-4 font-medium">Oluşturma</th>
            <th className="p-4 font-medium">İşlemler</th>
          </tr>
        </thead>
        <tbody>
          {assignments.map(a => (
            <tr key={a.id} className="border-b border-border/50 dark:border-border-dark/50">
              <td className="p-4 text-gray-600 dark:text-gray-400">{a.inventory_title}</td>
              <td className="p-4 text-gray-600 dark:text-gray-400">{a.company_name}</td>
              <td className="p-4 font-mono text-xs text-gray-600 dark:text-gray-400">{a.token.slice(0, 8)}...</td>
              <td className="p-4">
                <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
                  a.status === 'active' ? 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400'
                  : a.status === 'completed' ? 'bg-blue-100 text-blue-700 dark:bg-blue-900/30 dark:text-blue-400'
                  : 'bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400'
                }`}>
                  {a.status === 'active' ? 'Aktif' : a.status === 'completed' ? 'Tamamlandı' : 'Süresi Doldu'}
                </span>
              </td>
              <td className="p-4 text-center text-gray-600 dark:text-gray-400">
                {a.max_participants ? a.max_participants : 'Sınırsız'}
              </td>
              <td className="p-4 text-center">
                <label className="inline-flex items-center">
                  <input
                    type="checkbox"
                    checked={a.show_results}
                    disabled={editingId === a.id}
                    className="w-4 h-4 text-primary border-border-dark rounded focus:ring-primary"
                    onChange={(e) => {
                      if (editingId !== a.id) {
                        setEditingId(a.id);
                        setEditData(prev => ({ ...prev, show_results: e.target.checked }));
                        handleSaveEdit(a.id);
                      }
                    }}
                  />
                </label>
              </td>
              <td className="p-4 text-gray-500 dark:text-gray-400">
                {a.expires_at ? format(new Date(a.expires_at), 'dd MMM yyyy HH:mm', { locale: tr }) : 'Sınırsız'}
              </td>
              <td className="p-4 text-gray-500 dark:text-gray-400">
                {format(new Date(a.created_at), 'dd MMM yyyy HH:mm', { locale: tr })}
              </td>
              <td className="p-4">
                {editingId === a.id ? (
                  <div className="flex flex-col gap-2">
                    <Input
                      type="number"
                      placeholder="Limitsiz"
                      value={editData.max_participants}
                      onChange={(e) => setEditData(prev => ({ ...prev, max_participants: e.target.value }))}
                      className="w-24"
                      min={1}
                    />
                    <Input
                      type="datetime-local"
                      value={editData.expires_at}
                      onChange={(e) => setEditData(prev => ({ ...prev, expires_at: e.target.value }))}
                      className="w-40"
                    />
                    <div className="flex gap-1">
                      <Button size="sm" onClick={() => handleSaveEdit(a.id)} disabled={savingId === a.id}>
                        {savingId === a.id ? 'Kaydediliyor...' : 'Kaydet'}
                      </Button>
                      <Button variant="ghost" size="sm" onClick={handleCancelEdit}>İptal</Button>
                    </div>
                  </div>
                ) : (
                  <div className="flex flex-wrap gap-2">
                    <Button
                      variant="ghost"
                      size="sm"
                      onClick={() => handleToggleStatus(a.id, a.status)}
                      className={a.status === 'active' ? 'text-red-600 hover:bg-red-50' : 'text-green-600 hover:bg-green-50'}
                    >
                      {a.status === 'active' ? 'Pasif Yap' : 'Aktif Et'}
                    </Button>
                    <Button variant="outline" size="sm" onClick={() => handleStartEdit(a)}>
                      <svg className="w-3.5 h-3.5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                      </svg>
                      Düzenle
                    </Button>
                    <Button variant="ghost" size="sm" onClick={() => copyLink(a.token)}>
                      <svg className="w-3.5 h-3.5 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z" />
                      </svg>
                      Kopyala
                    </Button>
                  </div>
                )}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}