import { useEffect, useState, useCallback } from 'react';
import { Link } from 'react-router-dom';
import { supabase } from '../../lib/supabase';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { Input } from '../../components/ui/Input';

interface Participant {
  id: string;
  full_name: string;
  email?: string;
  position?: string;
  department?: string;
  company_name: string;
  inventory_title: string;
  assignment_token: string;
  completed_at: string | null;
  created_at: string;
  status: 'completed' | 'in_progress';
}

interface Company {
  id: string;
  name: string;
}

interface Inventory {
  id: string;
  title: string;
  company_id: string;
}

interface Filters {
  search: string;
  companyId: string;
  inventoryId: string;
  status: 'all' | 'completed' | 'in_progress';
  dateFrom: string;
  dateTo: string;
}

export function Participants() {
  const [participants, setParticipants] = useState<Participant[]>([]);
  const [companies, setCompanies] = useState<Company[]>([]);
  const [inventories, setInventories] = useState<Inventory[]>([]);
  const [loading, setLoading] = useState(true);
  const [page, setPage] = useState(1);
  const [totalCount, setTotalCount] = useState(0);
  const pageSize = 20;

  const [filters, setFilters] = useState<Filters>({
    search: '',
    companyId: '',
    inventoryId: '',
    status: 'all',
    dateFrom: '',
    dateTo: '',
  });

  useEffect(() => {
    fetchCompanies();
    fetchInventories();
  }, []);

  const fetchCompanies = async () => {
    const { data } = await supabase.from('companies').select('id, name').order('name');
    if (data) setCompanies(data);
  };

  const fetchInventories = async () => {
    const { data } = await supabase.from('inventories').select('id, title, company_id').order('title');
    if (data) setInventories(data);
  };

  const fetchParticipants = useCallback(async () => {
    setLoading(true);
    try {
      // Step 1: Get assignment IDs based on filters
      let assignmentIds: string[] = [];

      if (filters.companyId || filters.inventoryId) {
        let assignQuery = supabase.from('assignments').select('id, company_id, inventory_id');

        if (filters.companyId) {
          assignQuery = assignQuery.eq('company_id', filters.companyId);
        }
        if (filters.inventoryId) {
          assignQuery = assignQuery.eq('inventory_id', filters.inventoryId);
        }

        const { data: assignments } = await assignQuery;
        assignmentIds = (assignments || []).map(a => a.id);

        if (assignmentIds.length === 0) {
          setParticipants([]);
          setTotalCount(0);
          setLoading(false);
          return;
        }
      }

      // Step 2: Fetch participants with basic fields + assignment_id
      let query = supabase
        .from('participants')
        .select(`
          id,
          full_name,
          email,
          position,
          department,
          completed_at,
          created_at,
          assignment_id
        `, { count: 'exact' })
        .order('created_at', { ascending: false })
        .range((page - 1) * pageSize, page * pageSize - 1);

      if (filters.search) {
        query = query.ilike('full_name', `%${filters.search}%`);
      }

      if (assignmentIds.length > 0) {
        query = query.in('assignment_id', assignmentIds);
      }

      if (filters.status === 'completed') {
        query = query.not('completed_at', 'is', null);
      } else if (filters.status === 'in_progress') {
        query = query.is('completed_at', null);
      }

      if (filters.dateFrom) {
        query = query.gte('created_at', filters.dateFrom);
      }

      if (filters.dateTo) {
        query = query.lte('created_at', `${filters.dateTo}T23:59:59`);
      }

      const { data: participantsData, count, error } = await query;

      if (error) throw error;

      // Step 3: Fetch assignment details for all participant assignments
      const participantAssignmentIds = [...new Set((participantsData || []).map(p => p.assignment_id).filter(Boolean))];

      let assignmentMap = new Map<string, { token: string; company_id: string; company_name: string; inventory_title: string }>();

      if (participantAssignmentIds.length > 0) {
        const { data: assignmentsData } = await supabase
          .from('assignments')
          .select(`
            id,
            token,
            company_id,
            companies:company_id (name),
            inventories:inventory_id (title)
          `)
          .in('id', participantAssignmentIds);

        if (assignmentsData) {
          assignmentsData.forEach((a: any) => {
            const companies = Array.isArray(a.companies) ? a.companies[0] : a.companies;
            const inventories = Array.isArray(a.inventories) ? a.inventories[0] : a.inventories;
            assignmentMap.set(a.id, {
              token: a.token,
              company_id: a.company_id,
              company_name: companies?.name || 'Bilinmeyen',
              inventory_title: inventories?.title || 'Bilinmeyen',
            });
          });
        }
      }

      // Step 4: Map participants with assignment details
      const mapped = (participantsData || []).map(p => {
        const assignment = assignmentMap.get(p.assignment_id || '');
        return {
          id: p.id,
          full_name: p.full_name,
          email: p.email,
          position: p.position,
          department: p.department,
          company_name: assignment?.company_name || 'Bilinmeyen',
          inventory_title: assignment?.inventory_title || 'Bilinmeyen',
          assignment_token: assignment?.token || '',
          completed_at: p.completed_at,
          created_at: p.created_at,
          status: p.completed_at ? 'completed' as const : 'in_progress' as const,
        };
      });

      setParticipants(mapped);
      setTotalCount(count || 0);
    } catch (err) {
      console.error('Fetch participants error:', err);
    } finally {
      setLoading(false);
    }
  }, [page, filters, pageSize]);

  useEffect(() => {
    fetchParticipants();
  }, [fetchParticipants]);

  const handleFilterChange = (key: keyof Filters, value: string) => {
    setFilters(prev => ({ ...prev, [key]: value }));
    setPage(1);
  };

  const handleStatusChange = (status: Filters['status']) => {
    setFilters(prev => ({ ...prev, status }));
    setPage(1);
  };

  const handleDateChange = (key: 'dateFrom' | 'dateTo', value: string) => {
    setFilters(prev => ({ ...prev, [key]: value }));
    setPage(1);
  };

  const clearFilters = () => {
    setFilters({
      search: '',
      companyId: '',
      inventoryId: '',
      status: 'all',
      dateFrom: '',
      dateTo: '',
    });
    setPage(1);
  };

  const totalPages = Math.ceil(totalCount / pageSize);

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold text-dark dark:text-light">Katılımcılar</h1>
          <p className="text-gray-600 dark:text-gray-400 mt-1">Tüm katılımcıları görüntüleyin, filtreleyin ve yönetin</p>
        </div>
      </div>

      {/* Filters */}
      <Card>
        <CardContent className="pt-6">
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-6 gap-4 mb-4">
            <Input
              label="Ad Soyad Ara"
              placeholder="İsim girin..."
              value={filters.search}
              onChange={(e) => handleFilterChange('search', e.target.value)}
            />
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Şirket</label>
              <select
                className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                value={filters.companyId}
                onChange={(e) => handleFilterChange('companyId', e.target.value)}
              >
                <option value="">Tümü</option>
                {companies.map(c => (
                  <option key={c.id} value={c.id}>{c.name}</option>
                ))}
              </select>
            </div>
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Envanter</label>
              <select
                className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                value={filters.inventoryId}
                onChange={(e) => handleFilterChange('inventoryId', e.target.value)}
              >
                <option value="">Tümü</option>
                {inventories
                  .filter(i => !filters.companyId || i.company_id === filters.companyId)
                  .map(i => (
                    <option key={i.id} value={i.id}>{i.title}</option>
                  ))}
              </select>
            </div>
            <div>
              <label className="block text-sm font-medium text-gray-700 dark:text-gray-300 mb-1">Durum</label>
              <select
                className="w-full px-3 py-2 border border-border dark:border-border-dark rounded-xl bg-light dark:bg-surface-dark text-dark dark:text-light focus:outline-none focus:ring-2 focus:ring-primary focus:border-transparent"
                value={filters.status}
                onChange={(e) => handleStatusChange(e.target.value as Filters['status'])}
              >
                <option value="all">Tümü</option>
                <option value="completed">Tamamlandı</option>
                <option value="in_progress">Devam Ediyor</option>
              </select>
            </div>
            <Input
              label="Başlangıç Tarihi"
              type="date"
              value={filters.dateFrom}
              onChange={(e) => handleDateChange('dateFrom', e.target.value)}
            />
            <Input
              label="Bitiş Tarihi"
              type="date"
              value={filters.dateTo}
              onChange={(e) => handleDateChange('dateTo', e.target.value)}
            />
          </div>

          <div className="flex items-center justify-between">
            <p className="text-sm text-gray-600 dark:text-gray-400">
              {totalCount} kayıt bulundu
            </p>
            {Object.values(filters).some(v => v) && (
              <Button variant="ghost" size="sm" onClick={clearFilters}>
                Filtreleri Temizle
              </Button>
            )}
          </div>
        </CardContent>
      </Card>

      {/* Participants Table */}
      <Card>
        <CardContent className="pt-0">
          {loading ? (
            <div className="flex items-center justify-center py-12">
              <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
            </div>
          ) : participants.length > 0 ? (
            <>
              <div className="overflow-x-auto">
                <table className="w-full text-sm">
                  <thead>
                    <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
                      <th className="p-4 font-medium">Katılımcı</th>
                      <th className="p-4 font-medium">E-posta</th>
                      <th className="p-4 font-medium hidden md:table-cell">Pozisyon / Departman</th>
                      <th className="p-4 font-medium">Şirket</th>
                      <th className="p-4 font-medium">Envanter</th>
                      <th className="p-4 font-medium">Durum</th>
                      <th className="p-4 font-medium">Kayıt Tarihi</th>
                      <th className="p-4 font-medium">Tamamlanma</th>
                      <th className="p-4 font-medium">İşlemler</th>
                    </tr>
                  </thead>
                  <tbody>
                    {participants.map(p => (
                      <tr key={p.id} className="border-b border-border/50 dark:border-border-dark/50 hover:bg-surface/50 dark:hover:bg-surface-dark/50">
                        <td className="p-4 font-medium text-dark dark:text-light">{p.full_name}</td>
                        <td className="p-4 text-gray-600 dark:text-gray-400">{p.email || '-'}</td>
                        <td className="p-4 text-gray-600 dark:text-gray-400 hidden md:table-cell">
                          {p.position || p.department ? `${p.position || ''} ${p.department ? '/' + p.department : ''}` : '-'}
                        </td>
                        <td className="p-4 text-gray-600 dark:text-gray-400">{p.company_name}</td>
                        <td className="p-4 text-gray-600 dark:text-gray-400">{p.inventory_title}</td>
                        <td className="p-4">
                          <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
                            p.status === 'completed'
                              ? 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400'
                              : 'bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400'
                          }`}>
                            {p.status === 'completed' ? 'Tamamlandı' : 'Devam Ediyor'}
                          </span>
                        </td>
                        <td className="p-4 text-gray-500 dark:text-gray-400">
                          {new Date(p.created_at).toLocaleDateString('tr-TR')}
                        </td>
                        <td className="p-4 text-gray-500 dark:text-gray-400">
                          {p.completed_at ? new Date(p.completed_at).toLocaleDateString('tr-TR') : '-'}
                        </td>
                        <td className="p-4">
                          {p.status === 'completed' && (
                            <Link
                              to={`/admin/participants/${p.id}/report`}
                              className="text-primary hover:underline text-sm font-medium"
                            >
                              Rapor
                            </Link>
                          )}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>

              {/* Pagination */}
              {totalPages > 1 && (
                <div className="flex items-center justify-between p-4 border-t border-border dark:border-border-dark">
                  <p className="text-sm text-gray-600 dark:text-gray-400">
                    Sayfa {page} / {totalPages} (Toplam {totalCount} kayıt)
                  </p>
                  <div className="flex items-center gap-2">
                    <Button
                      variant="outline"
                      size="sm"
                      disabled={page === 1}
                      onClick={() => setPage(p => p - 1)}
                    >
                      Önceki
                    </Button>
                    <Button
                      variant="outline"
                      size="sm"
                      disabled={page === totalPages}
                      onClick={() => setPage(p => p + 1)}
                    >
                      Sonraki
                    </Button>
                  </div>
                </div>
              )}
            </>
          ) : (
            <div className="text-center py-12">
              <svg className="w-16 h-16 mx-auto text-gray-300 dark:text-gray-600 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
              <p className="text-gray-500 dark:text-gray-400">Kriterlere uygun katılımcı bulunamadı</p>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}