import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';
import { useAdminAuth } from '../../hooks/useAdminAuth';

interface Company {
  id: string;
  name: string;
}

interface Inventory {
  id: string;
  company_id: string;
  title: string;
  description: string | null;
  estimated_minutes: number;
  kvkk_text: string;
  show_results_default: boolean;
  is_single_use: boolean;
  is_sample: boolean;
  question_count: number;
  created_at: string;
}

interface Scale {
  id: string;
  inventory_id: string;
  name: string;
  order_index: number;
  questions?: Question[];
  score_bands?: ScoreBand[];
}

interface Question {
  id: string;
  scale_id: string;
  text: string;
  type: 'likert' | 'multiple_choice';
  reverse_score: boolean;
  order_index: number;
  options_json: Record<string, unknown> | null;
}

interface ScoreBand {
  id: string;
  scale_id: string;
  min_score: number;
  max_score: number;
  label: string;
  comment: string;
}

export function Inventories() {
  const { requireAuth } = useAdminAuth();
  requireAuth();

  const [companies, setCompanies] = useState<Company[]>([]);
  const [inventories, setInventories] = useState<Inventory[]>([]);
  const [loading, setLoading] = useState(true);
  const [showModal, setShowModal] = useState(false);
  const [editingInventory, setEditingInventory] = useState<Inventory | null>(null);
  const [formData, setFormData] = useState({
    company_id: '',
    title: '',
    description: '',
    estimated_minutes: 20,
    kvkk_text: 'Kişisel verileriniz KVKK kapsamında işlenecek, sadece yetkili yöneticiler görebilecektir.',
    show_results_default: false,
    is_single_use: true,
    is_sample: false,
  });
  const [formError, setFormError] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [expandedInventory, setExpandedInventory] = useState<string | null>(null);

  useEffect(() => {
    fetchCompanies();
    fetchInventories();
  }, []);

  const fetchCompanies = async () => {
    const { data } = await supabase.from('companies').select('id, name').order('name');
    if (data) setCompanies(data);
  };

  const fetchInventories = async () => {
    try {
      setLoading(true);
      const { data, error } = await supabase
        .from('inventories')
        .select('*')
        .order('created_at', { ascending: false });
      if (error) throw error;
      setInventories(data || []);
    } catch (err) {
      console.error('Fetch inventories error:', err);
    } finally {
      setLoading(false);
    }
  };

  const fetchInventoryDetails = async (inventoryId: string) => {
    const inventory = inventories.find(i => i.id === inventoryId);
    if (!inventory) return;

    // Fetch scales with questions and score_bands
    const { data: scales } = await supabase
      .from('scales')
      .select(`
        *,
        questions:questions(*),
        score_bands:score_bands(*)
      `)
      .eq('inventory_id', inventoryId)
      .order('order_index');

    if (scales) {
      const enriched = { ...inventory, scales };
      setInventories(prev => prev.map(i => i.id === inventoryId ? enriched : i));
    }
  };

  const toggleExpand = (inventoryId: string) => {
    if (expandedInventory === inventoryId) {
      setExpandedInventory(null);
    } else {
      setExpandedInventory(inventoryId);
      fetchInventoryDetails(inventoryId);
    }
  };

  const openCreateModal = () => {
    setEditingInventory(null);
    setFormData({
      company_id: companies[0]?.id || '',
      title: '',
      description: '',
      estimated_minutes: 20,
      kvkk_text: 'Kişisel verileriniz KVKK kapsamında işlenecek, sadece yetkili yöneticiler görebilecektir.',
      show_results_default: false,
      is_single_use: true,
      is_sample: false,
    });
    setFormError('');
    setShowModal(true);
  };

  const openEditModal = (inventory: Inventory) => {
    setEditingInventory(inventory);
    setFormData({
      company_id: inventory.company_id,
      title: inventory.title,
      description: inventory.description || '',
      estimated_minutes: inventory.estimated_minutes,
      kvkk_text: inventory.kvkk_text,
      show_results_default: inventory.show_results_default,
      is_single_use: inventory.is_single_use,
      is_sample: inventory.is_sample,
    });
    setFormError('');
    setShowModal(true);
  };

  const closeModal = () => {
    setShowModal(false);
    setEditingInventory(null);
    setFormError('');
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setFormError('');
    if (!formData.title.trim()) {
      setFormError('Envanter başlığı zorunludur');
      return;
    }
    if (!formData.company_id) {
      setFormError('Şirket seçimi zorunludur');
      return;
    }

    setSubmitting(true);
    try {
      const payload = {
        company_id: formData.company_id,
        title: formData.title.trim(),
        description: formData.description.trim() || null,
        estimated_minutes: formData.estimated_minutes,
        kvkk_text: formData.kvkk_text,
        show_results_default: formData.show_results_default,
        is_single_use: formData.is_single_use,
        is_sample: formData.is_sample,
      };

      if (editingInventory) {
        const { error } = await supabase.from('inventories').update(payload).eq('id', editingInventory.id);
        if (error) throw error;
      } else {
        const { error } = await supabase.from('inventories').insert(payload);
        if (error) throw error;
      }
      closeModal();
      await fetchInventories();
    } catch (err: any) {
      setFormError(err.message || 'Bir hata oluştu');
    } finally {
      setSubmitting(false);
    }
  };

  const handleDelete = async (id: string) => {
    if (!window.confirm('Bu envanteri silmek istediğinizden emin misiniz? İlişkili ölçekler, sorular ve puan bantları da silinecektir.')) return;
    try {
      const { error } = await supabase.from('inventories').delete().eq('id', id);
      if (error) throw error;
      await fetchInventories();
    } catch (err: any) {
      alert('Silme hatası: ' + err.message);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold text-dark dark:text-light">Envanterler</h1>
          <p className="text-gray-600 dark:text-gray-400 mt-1">Envanter ekleyin, düzenleyin, ölçek/soru/past band yönetin</p>
        </div>
        <Button onClick={openCreateModal}>
          <svg className="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 4v16m8-8H4" />
          </svg>
          Yeni Envanter
        </Button>
      </div>

      <Card>
        <CardContent className="pt-0">
          {inventories.length === 0 ? (
            <div className="text-center py-12">
              <svg className="w-16 h-16 mx-auto text-gray-300 dark:text-gray-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4" />
              </svg>
              <h3 className="text-lg font-medium text-dark dark:text-light mb-1">Henüz envanter yok</h3>
              <p className="text-gray-500 dark:text-gray-400 mb-4">İlk envanteri eklemek için "Yeni Envanter" butonuna tıklayın</p>
              <Button onClick={openCreateModal}>Yeni Envanter Ekle</Button>
            </div>
          ) : (
            <div className="divide-y divide-border dark:divide-border-dark">
              {inventories.map(inventory => {
                const company = companies.find(c => c.id === inventory.company_id);
                const scales = (inventory as any).scales || [];
                const totalQuestions = scales.reduce((sum: number, s: Scale) => sum + (s.questions?.length || 0), 0);
                return (
                  <div key={inventory.id} className="hover:bg-surface/30 dark:hover:bg-surface-dark/30">
                    {/* Summary Row */}
                    <div className="p-4 flex items-center gap-4" onClick={() => toggleExpand(inventory.id)} style={{ cursor: 'pointer' }}>
                      <svg className={`w-5 h-5 text-primary flex-shrink-0 transition-transform ${expandedInventory === inventory.id ? 'rotate-90' : ''}`} fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
                      </svg>
                      <div className="flex-1 min-w-0">
                        <div className="flex items-center gap-3">
                          <h3 className="font-semibold text-dark dark:text-light truncate">{inventory.title}</h3>
                          {inventory.is_sample && <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400">Örnek</span>}
                          {inventory.is_single_use && <span className="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-blue-100 text-blue-700 dark:bg-blue-900/30 dark:text-blue-400">Tek Kullanımlık</span>}
                        </div>
                        <p className="text-sm text-gray-500 dark:text-gray-400 truncate">{inventory.description || 'Açıklama yok'}</p>
                      </div>
                      <div className="flex items-center gap-4 text-sm text-gray-600 dark:text-gray-400">
                        <span>{company?.name || 'Bilinmeyen Şirket'}</span>
                        <span>{scales.length} ölçek</span>
                        <span>{totalQuestions} soru</span>
                        <span>{inventory.estimated_minutes} dk</span>
                        <div className="flex items-center gap-2 ml-auto">
                          <Button variant="ghost" size="sm" onClick={(e) => { e.stopPropagation(); openEditModal(inventory); }}>
                            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" /></svg>
                          </Button>
                          <Button variant="ghost" size="sm" className="text-red-600 hover:bg-red-50 dark:hover:bg-red-900/20" onClick={(e) => { e.stopPropagation(); handleDelete(inventory.id); }}>
                            <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" /></svg>
                          </Button>
                        </div>
                      </div>
                    </div>

                    {/* Expanded Details */}
                    {expandedInventory === inventory.id && (
                      <div className="bg-surface/50 dark:bg-surface-dark/50 border-t border-border dark:border-border-dark animate-slide-down">
                        <div className="p-4">
                          {scales.length === 0 ? (
                            <p className="text-gray-500 dark:text-gray-400 text-center py-8">Bu envantere henüz ölçek eklenmedi. Admin panelde SQL ile ekleyin.</p>
                          ) : (
                            <div className="space-y-4">
                              {scales.map((scale: Scale) => (
                                <Card key={scale.id} className="bg-background dark:bg-surface-dark">
                                  <CardContent className="pt-4">
                                    <div className="flex items-center justify-between mb-3">
                                      <h4 className="font-medium text-dark dark:text-light">{scale.name} (Sıra: {scale.order_index})</h4>
                                      <span className="text-sm text-gray-500 dark:text-gray-400">
                                        {scale.questions?.length || 0} soru, {scale.score_bands?.length || 0} bant
                                      </span>
                                    </div>
                                    {scale.questions && scale.questions.length > 0 && (
                                      <div className="space-y-2 mb-3">
                                        <p className="text-xs font-medium text-gray-500 dark:text-gray-400 uppercase tracking-wider">Sorular:</p>
                                        {scale.questions.slice(0, 5).map((q: Question) => (
                                          <div key={q.id} className="flex items-center gap-2 text-sm text-gray-600 dark:text-gray-400 bg-surface/50 dark:bg-surface-dark/50 p-2 rounded">
                                            <span className="w-6 text-center">{q.order_index}.</span>
                                            <span className="flex-1 truncate">{q.text}</span>
                                            {q.reverse_score && <span className="text-xs px-1.5 py-0.5 bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400 rounded">Ters</span>}
                                          </div>
                                        ))}
                                        {scale.questions.length > 5 && (
                                          <p className="text-xs text-gray-500 dark:text-gray-400 ml-6">... ve {scale.questions.length - 5} soru daha</p>
                                        )}
                                      </div>
                                    )}
                                    {scale.score_bands && scale.score_bands.length > 0 && (
                                      <div className="space-y-1">
                                        <p className="text-xs font-medium text-gray-500 dark:text-gray-400 uppercase tracking-wider">Puan Bantları:</p>
                                        {scale.score_bands.map((band: ScoreBand) => (
                                          <div key={band.id} className="flex items-center gap-2 text-sm text-gray-600 dark:text-gray-400 bg-surface/50 dark:bg-surface-dark/50 p-2 rounded">
                                            <span className="font-mono w-24">{band.min_score}-{band.max_score}</span>
                                            <span className="font-medium text-primary dark:text-accent w-20">{band.label}</span>
                                            <span className="flex-1 truncate">{band.comment}</span>
                                          </div>
                                        ))}
                                      </div>
                                    )}
                                  </CardContent>
                                </Card>
                              ))}
                            </div>
                          )}
                        </div>
                      </div>
                    )}
                  </div>
                );
              })}
            </div>
          )}
        </CardContent>
      </Card>

      {/* Modal */}
      {showModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/50 animate-fade-in">
          <div className="w-full max-w-2xl bg-light dark:bg-surface-dark rounded-2xl shadow-xl animate-scale-in max-h-[90vh] overflow-y-auto">
            <div className="p-6">
              <h2 className="text-xl font-bold text-dark dark:text-light mb-6">
                {editingInventory ? 'Envanteri Düzenle' : 'Yeni Envanter'}
              </h2>
              <form onSubmit={handleSubmit}>
                {formError && (
                  <div className="mb-4 p-3 bg-red-50 dark:bg-red-900/30 border border-red-200 dark:border-red-800 rounded-lg text-red-700 dark:text-red-400 text-sm">
                    {formError}
                  </div>
                )}
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                  <Input
                    label="Şirket"
                    value={formData.company_id}
                    onChange={e => setFormData({ ...formData, company_id: e.target.value })}
                    required
                  >
                    {companies.map(c => (
                      <option key={c.id} value={c.id}>{c.name}</option>
                    ))}
                  </Input>
                  <Input
                    label="Başlık"
                    value={formData.title}
                    onChange={e => setFormData({ ...formData, title: e.target.value })}
                    placeholder="Örn: Kişilik ve Yetenek Envanteri"
                    required
                    autoFocus
                  />
                </div>
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                  <Input
                    label="Tahmini Süre (dk)"
                    type="number"
                    value={formData.estimated_minutes}
                    onChange={e => setFormData({ ...formData, estimated_minutes: parseInt(e.target.value) || 20 })}
                    min={1}
                  />
                </div>
                <div className="mb-4">
                  <label className="label">Açıklama</label>
                  <textarea
                    value={formData.description}
                    onChange={e => setFormData({ ...formData, description: e.target.value })}
                    rows={3}
                    className="input w-full"
                    placeholder="Envanter açıklaması..."
                  />
                </div>
                <div className="mb-4">
                  <label className="label">KVKK Metni</label>
                  <textarea
                    value={formData.kvkk_text}
                    onChange={e => setFormData({ ...formData, kvkk_text: e.target.value })}
                    rows={2}
                    className="input w-full"
                  />
                </div>
                <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
                  <label className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={formData.show_results_default}
                      onChange={e => setFormData({ ...formData, show_results_default: e.target.checked })}
                      className="checkbox"
                    />
                    <span className="text-sm text-gray-700 dark:text-gray-300">Sonuçları varsayılan göster</span>
                  </label>
                  <label className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={formData.is_single_use}
                      onChange={e => setFormData({ ...formData, is_single_use: e.target.checked })}
                      className="checkbox"
                    />
                    <span className="text-sm text-gray-700 dark:text-gray-300">Tek kullanımlık link</span>
                  </label>
                  <label className="flex items-center gap-2 cursor-pointer">
                    <input
                      type="checkbox"
                      checked={formData.is_sample}
                      onChange={e => setFormData({ ...formData, is_sample: e.target.checked })}
                      className="checkbox"
                    />
                    <span className="text-sm text-gray-700 dark:text-gray-300">Örnek envanter</span>
                  </label>
                </div>
                <div className="flex justify-end gap-3">
                  <Button type="button" variant="secondary" onClick={closeModal}>İptal</Button>
                  <Button type="submit" disabled={submitting}>
                    {submitting ? 'Kaydediliyor...' : 'Kaydet'}
                  </Button>
                </div>
              </form>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}

// Need to extend Input for select
// Quick fix: cast to any for select usage