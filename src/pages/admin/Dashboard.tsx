import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  PieChart, Pie, Cell
} from 'recharts';
import { getCompanyColor, getInventoryColor } from '../../utils/chartColors';

interface Stats {
  totalParticipants: number;
  completedParticipants: number;
  completionRate: number;
  totalInventories: number;
  totalCompanies: number;
}

interface CompanyStat {
  company_id: string;
  company_name: string;
  count: number;
  color?: string;
}

interface InventoryStat {
  inventory_id: string;
  inventory_title: string;
  count: number;
  color?: string;
}

interface RecentParticipant {
  id: string;
  full_name: string;
  company_name: string;
  inventory_title: string;
  completed_at: string;
  status: string;
}

function getFirst<T>(arr: T[] | T | undefined): T | undefined {
  return Array.isArray(arr) ? arr[0] : arr;
}

function safeNumber(val: unknown, fallback = 0): number {
  const n = Number(val);
  return Number.isFinite(n) ? n : fallback;
}

function safeString(val: unknown, fallback = ''): string {
  return val != null ? String(val) : fallback;
}

function validateCompanyStat(item: unknown): item is CompanyStat {
  return !!item && typeof item === 'object' && 'company_name' in item && 'count' in item;
}

function validateInventoryStat(item: unknown): item is InventoryStat {
  return !!item && typeof item === 'object' && 'inventory_title' in item && 'count' in item;
}

function validateRecentParticipant(item: unknown): item is RecentParticipant {
  return !!item && typeof item === 'object' && 'id' in item && 'full_name' in item;
}

function CompanyPieChart({ data }: { data: CompanyStat[] }) {
  try {
    const validData = data.filter(validateCompanyStat).map(d => ({
      company_name: safeString(d.company_name, 'Bilinmeyen'),
      company_id: safeString(d.company_id, ''),
      count: safeNumber(d.count, 0),
      color: d.company_id ? getCompanyColor(d.company_id) : '#F97316',
    }));
    if (validData.length === 0) return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Veri yok</p>;
    return (
      <div className="h-64">
        <ResponsiveContainer width="100%" height="100%">
          <PieChart>
            <Pie
              data={validData}
              cx="50%"
              cy="50%"
              innerRadius={60}
              outerRadius={100}
              paddingAngle={2}
              dataKey="count"
              nameKey="company_name"
              label={({ name, percent }) => (
                <span className="text-sm font-medium">{name} (${(percent ? percent * 100 : 0).toFixed(0)}%)</span>
              )}
            >
              {validData.map((d, index) => (
                <Cell key={`cell-${index}`} fill={d.color} />
              ))}
            </Pie>
            <Tooltip
              formatter={(value, name) => [`${safeNumber(value, 0)} katılımcı`, name as string]}
              contentStyle={{ backgroundColor: '#fff', border: '1px solid #e5e7eb', borderRadius: '8px', boxShadow: '0 4px 6px -1px rgba(0,0,0,0.1)' }}
            />
          </PieChart>
        </ResponsiveContainer>
      </div>
    );
  } catch (e) {
    console.error('CompanyPieChart render error:', e);
    return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Grafik yüklenemedi</p>;
  }
}

function InventoryBarChart({ data }: { data: InventoryStat[] }) {
  try {
    const validData = data.filter(validateInventoryStat).map(d => ({
      inventory_title: safeString(d.inventory_title, 'Bilinmeyen'),
      inventory_id: safeString(d.inventory_id, ''),
      count: safeNumber(d.count, 0),
      color: d.inventory_id ? getInventoryColor(d.inventory_id) : '#F97316',
    }));
    if (validData.length === 0) return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Veri yok</p>;
    return (
      <div className="h-64">
        <ResponsiveContainer width="100%" height="100%">
          <BarChart data={validData} layout="vertical">
            <CartesianGrid strokeDasharray="3 3" stroke="#E7E5E4" />
            <XAxis type="number" stroke="#6B7280" fontSize={12} />
            <YAxis type="category" dataKey="inventory_title" width={140} stroke="#6B7280" fontSize={12} />
            <Tooltip
              formatter={(value) => [`${safeNumber(value, 0)} katılımcı`, '']}
              contentStyle={{ backgroundColor: '#fff', border: '1px solid #e5e7eb', borderRadius: '8px', boxShadow: '0 4px 6px -1px rgba(0,0,0,0.1)' }}
            />
            <Bar dataKey="count" fill="#F97316" radius={[0, 4, 4, 0]} maxBarSize={40}>
              {validData.map((d, index) => (
                <Cell key={`cell-${index}`} fill={d.color} />
              ))}
            </Bar>
          </BarChart>
        </ResponsiveContainer>
      </div>
    );
  } catch (e) {
    console.error('InventoryBarChart render error:', e);
    return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Grafik yüklenemedi</p>;
  }
}

function RecentParticipantsTable({ data }: { data: RecentParticipant[] }) {
  try {
    const validData = data.filter(validateRecentParticipant);
    if (validData.length === 0) return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Henüz katılımcı yok</p>;
    return (
      <div className="overflow-x-auto">
        <table className="w-full text-sm">
          <thead>
            <tr className="text-left text-gray-500 dark:text-gray-400 border-b border-border dark:border-border-dark">
              <th className="pb-3 font-medium">Katılımcı</th>
              <th className="pb-3 font-medium">Şirket</th>
              <th className="pb-3 font-medium">Envanter</th>
              <th className="pb-3 font-medium">Durum</th>
              <th className="pb-3 font-medium">Tarih</th>
            </tr>
          </thead>
          <tbody>
            {validData.map(p => (
              <tr key={safeString(p.id)} className="border-b border-border/50 dark:border-border-dark/50">
                <td className="py-3 font-medium text-dark dark:text-light">{safeString(p.full_name)}</td>
                <td className="py-3 text-gray-600 dark:text-gray-400">{safeString(p.company_name)}</td>
                <td className="py-3 text-gray-600 dark:text-gray-400">{safeString(p.inventory_title)}</td>
                <td className="py-3">
                  <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
                    p.status === 'Tamamlandı'
                      ? 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400'
                      : 'bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400'
                  }`}>
                    {safeString(p.status)}
                  </span>
                </td>
                <td className="py-3 text-gray-500 dark:text-gray-400">
                  {p.completed_at ? new Date(p.completed_at).toLocaleDateString('tr-TR') : '-'}
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    );
  } catch (e) {
    console.error('RecentParticipantsTable render error:', e);
    return <p className="text-gray-500 dark:text-gray-400 text-center py-8">Tablo yüklenemedi</p>;
  }
}

export function Dashboard() {
  const [stats, setStats] = useState<Stats>({
    totalParticipants: 0,
    completedParticipants: 0,
    completionRate: 0,
    totalInventories: 0,
    totalCompanies: 0,
  });
  const [companyStats, setCompanyStats] = useState<CompanyStat[]>([]);
  const [inventoryStats, setInventoryStats] = useState<InventoryStat[]>([]);
  const [recentParticipants, setRecentParticipants] = useState<RecentParticipant[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    fetchDashboardData();
  }, []);

  const fetchDashboardData = async () => {
    try {
      setLoading(true);
      setError(null);

      const [{ count: totalParticipants }, { count: completedParticipants }, { count: totalInventories }, { count: totalCompanies }] = await Promise.all([
        supabase.from('participants').select('*', { count: 'exact', head: true }),
        supabase.from('participants').select('*', { count: 'exact', head: true }).not('completed_at', 'is', null),
        supabase.from('inventories').select('*', { count: 'exact', head: true }),
        supabase.from('companies').select('*', { count: 'exact', head: true }),
      ]);

      setStats({
        totalParticipants: safeNumber(totalParticipants, 0),
        completedParticipants: safeNumber(completedParticipants, 0),
        completionRate: totalParticipants ? Math.round((safeNumber(completedParticipants, 0) / safeNumber(totalParticipants, 1)) * 100) : 0,
        totalInventories: safeNumber(totalInventories, 0),
        totalCompanies: safeNumber(totalCompanies, 0),
      });

      // Company distribution
      const { data: companyData, error: companyErr } = await supabase
        .from('participants')
        .select(`
          assignment_id,
          assignments:assignment_id (
            inventory_id,
            inventories:inventory_id (
              id,
              company_id,
              companies:company_id (id, name)
            )
          )
        `);

      if (companyErr) throw companyErr;

      if (companyData?.length) {
        const companyMap = new Map<string, { id: string; name: string; count: number }>();
        companyData.forEach((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = assignment?.inventories;
          const company = getFirst(inventory?.companies);
          const companyId = safeString(company?.id, '');
          const companyName = safeString(company?.name, 'Bilinmeyen');
          const existing = companyMap.get(companyName) || { id: companyId, name: companyName, count: 0 };
          existing.count++;
          companyMap.set(companyName, existing);
        });
        const mapped = Array.from(companyMap.values()).map(c => ({
          company_id: c.id,
          company_name: safeString(c.name, 'Bilinmeyen'),
          count: safeNumber(c.count, 0),
        })).sort((a, b) => b.count - a.count);
        setCompanyStats(mapped.filter(validateCompanyStat));
      }

      // Inventory distribution
      const { data: inventoryData, error: inventoryErr } = await supabase
        .from('participants')
        .select(`
          assignment_id,
          assignments:assignment_id (
            inventories:inventory_id (id, title)
          )
        `);

      if (inventoryErr) throw inventoryErr;

      if (inventoryData?.length) {
        const inventoryMap = new Map<string, { id: string; title: string; count: number }>();
        inventoryData.forEach((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = getFirst(assignment?.inventories);
          const inventoryId = safeString(inventory?.id, '');
          const rawTitle = safeString(inventory?.title, 'Bilinmeyen');
          // Clean title: remove " - Company Name" suffix
          const title = rawTitle.replace(/\s*-\s*[^-]+$/, '');
          const existing = inventoryMap.get(title) || { id: inventoryId, title, count: 0 };
          existing.count++;
          inventoryMap.set(title, existing);
        });
        const mapped = Array.from(inventoryMap.values()).map(i => ({
          inventory_id: i.id,
          inventory_title: safeString(i.title, 'Bilinmeyen'),
          count: safeNumber(i.count, 0),
        })).sort((a, b) => b.count - a.count);
        setInventoryStats(mapped.filter(validateInventoryStat));
      }

      // Recent participants
      const { data: recentData, error: recentErr } = await supabase
        .from('participants')
        .select(`
          id,
          full_name,
          completed_at,
          created_at,
          assignment_id,
          assignments:assignment_id (
            inventories:inventory_id (
              title,
              companies:company_id (name)
            )
          )
        `)
        .order('created_at', { ascending: false })
        .limit(10);

      if (recentErr) throw recentErr;

      if (recentData?.length) {
        const mapped = recentData.map((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = getFirst(assignment?.inventories);
          const company = getFirst(inventory?.companies);
          return {
            id: safeString(p.id),
            full_name: safeString(p.full_name),
            company_name: safeString(company?.name, 'Bilinmeyen'),
            inventory_title: safeString(inventory?.title, 'Bilinmeyen'),
            completed_at: safeString(p.completed_at, ''),
            status: p.completed_at ? 'Tamamlandı' : 'Devam Ediyor',
          };
        });
        setRecentParticipants(mapped.filter(validateRecentParticipant));
      }
    } catch (err) {
      console.error('Dashboard data fetch error:', err);
      setError('Veri yüklenirken hata oluştu');
    } finally {
      setLoading(false);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="text-center animate-fade-in">
          <div className="w-16 h-16 rounded-full bg-red-100 dark:bg-red-900/30 flex items-center justify-center mx-auto mb-4">
            <svg className="w-8 h-8 text-red-600 dark:text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
          </div>
          <p className="text-red-600 dark:text-red-400">{error}</p>
        </div>
      </div>
    );
  }

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-2xl font-bold text-dark dark:text-light">Dashboard</h1>
          <p className="text-gray-600 dark:text-gray-400 mt-1">Genel bakış ve istatistikler</p>
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-4">
        <StatCard
          title="Toplam Katılımcı"
          value={stats.totalParticipants}
          icon="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"
          color="primary"
        />
        <StatCard
          title="Tamamlayan"
          value={stats.completedParticipants}
          icon="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"
          color="green"
        />
        <StatCard
          title="Tamamlanma Oranı"
          value={`%${stats.completionRate}`}
          icon="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"
          color="blue"
        />
        <StatCard
          title="Envanterler"
          value={stats.totalInventories}
          icon="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-6 9l2 2 4-4"
          color="accent"
        />
        <StatCard
          title="Şirketler"
          value={stats.totalCompanies}
          icon="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"
          color="purple"
        />
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <Card>
          <CardTitle>Şirket Bazlı Dağılım</CardTitle>
          <CardContent>
            <CompanyPieChart data={companyStats} />
          </CardContent>
        </Card>

        <Card>
          <CardTitle>Envanter Bazlı Dağılım</CardTitle>
          <CardContent>
            <InventoryBarChart data={inventoryStats} />
          </CardContent>
        </Card>
      </div>

      <Card>
        <CardTitle className="flex items-center justify-between">
          Son Katılımlar
        </CardTitle>
        <CardContent>
          <RecentParticipantsTable data={recentParticipants} />
        </CardContent>
      </Card>
    </div>
  );
}

function StatCard({ title, value, icon, color }: { title: string; value: number | string; icon: string; color: string }) {
  const colorMap: Record<string, string> = {
    primary: 'bg-primary text-light',
    green: 'bg-green-500 text-light',
    blue: 'bg-blue-500 text-light',
    accent: 'bg-accent text-light',
    purple: 'bg-purple-500 text-light',
  };

  return (
    <Card className="animate-fade-in">
      <CardContent className="pt-6">
        <div className="flex items-center justify-between">
          <div>
            <p className="text-sm text-gray-500 dark:text-gray-400 mb-1">{title}</p>
            <p className="text-3xl font-bold text-dark dark:text-light">{value}</p>
          </div>
          <div className={`w-12 h-12 rounded-xl flex items-center justify-center ${colorMap[color] || colorMap.primary}`}>
            <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d={icon} />
            </svg>
          </div>
        </div>
      </CardContent>
    </Card>
  );
}