import { useEffect, useState } from 'react';
import { supabase } from '../../lib/supabase';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer,
  PieChart, Pie, Cell
} from 'recharts';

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
}

interface InventoryStat {
  inventory_id: string;
  inventory_title: string;
  count: number;
}

interface RecentParticipant {
  id: string;
  full_name: string;
  company_name: string;
  inventory_title: string;
  completed_at: string;
  status: string;
}

const COLORS = ['#F97316', '#DC2626', '#EA580C', '#B91C1C', '#F59E0B'];

function getFirst<T>(arr: T[] | T | undefined): T | undefined {
  return Array.isArray(arr) ? arr[0] : arr;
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

  useEffect(() => {
    fetchDashboardData();
  }, []);

  const fetchDashboardData = async () => {
    try {
      setLoading(true);

      const [{ count: totalParticipants }, { count: completedParticipants }, { count: totalInventories }, { count: totalCompanies }] = await Promise.all([
        supabase.from('participants').select('*', { count: 'exact', head: true }),
        supabase.from('participants').select('*', { count: 'exact', head: true }).not('completed_at', 'is', null),
        supabase.from('inventories').select('*', { count: 'exact', head: true }),
        supabase.from('companies').select('*', { count: 'exact', head: true }),
      ]);

      setStats({
        totalParticipants: totalParticipants || 0,
        completedParticipants: completedParticipants || 0,
        completionRate: totalParticipants ? Math.round((completedParticipants || 0) / totalParticipants * 100) : 0,
        totalInventories: totalInventories || 0,
        totalCompanies: totalCompanies || 0,
      });

      // Company distribution
      const { data: companyData } = await supabase
        .from('participants')
        .select(`
          assignment_id,
          assignments:assignment_id (
            inventory_id,
            inventories:inventory_id (
              company_id,
              companies:company_id (name)
            )
          )
        `);

      if (companyData?.length) {
        const companyMap = new Map<string, { name: string; count: number }>();
        companyData.forEach((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = assignment?.inventories;
          const company = getFirst(inventory?.companies);
          const companyName = company?.name || 'Bilinmeyen';
          const existing = companyMap.get(companyName) || { name: companyName, count: 0 };
          existing.count++;
          companyMap.set(companyName, existing);
        });
        setCompanyStats(Array.from(companyMap.values()).map(c => ({
          company_id: '',
          company_name: c.name,
          count: c.count,
        })).sort((a, b) => b.count - a.count));
      }

      // Inventory distribution
      const { data: inventoryData } = await supabase
        .from('participants')
        .select(`
          assignment_id,
          assignments:assignment_id (
            inventories:inventory_id (title)
          )
        `);

      if (inventoryData?.length) {
        const inventoryMap = new Map<string, { title: string; count: number }>();
        inventoryData.forEach((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = getFirst(assignment?.inventories);
          const title = inventory?.title || 'Bilinmeyen';
          const existing = inventoryMap.get(title) || { title, count: 0 };
          existing.count++;
          inventoryMap.set(title, existing);
        });
        setInventoryStats(Array.from(inventoryMap.values()).map(i => ({
          inventory_id: '',
          inventory_title: i.title,
          count: i.count,
        })).sort((a, b) => b.count - a.count));
      }

      // Recent participants
      const { data: recentData } = await supabase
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

      if (recentData?.length) {
        setRecentParticipants(recentData.map((p: any) => {
          const assignment = getFirst(p.assignments);
          const inventory = getFirst(assignment?.inventories);
          const company = getFirst(inventory?.companies);
          return {
            id: p.id,
            full_name: p.full_name,
            company_name: company?.name || 'Bilinmeyen',
            inventory_title: inventory?.title || 'Bilinmeyen',
            completed_at: p.completed_at || '',
            status: p.completed_at ? 'Tamamlandı' : 'Devam Ediyor',
          };
        }));
      }
    } catch (err) {
      console.error('Dashboard data fetch error:', err);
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
            {companyStats.length > 0 ? (
              <div className="h-64">
                <ResponsiveContainer width="100%" height="100%">
                  <PieChart>
                    <Pie
                      data={companyStats}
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
                      {companyStats.map((_, index) => (
                        <Cell key={`cell-${index}`} fill={COLORS[index % COLORS.length]} />
                      ))}
                    </Pie>
                    <Tooltip formatter={(value) => [`${value ?? 0} katılımcı`, 'Katılımcı']} />
                  </PieChart>
                </ResponsiveContainer>
              </div>
            ) : (
              <p className="text-gray-500 dark:text-gray-400 text-center py-8">Veri yok</p>
            )}
          </CardContent>
        </Card>

        <Card>
          <CardTitle>Envanter Bazlı Dağılım</CardTitle>
          <CardContent>
            {inventoryStats.length > 0 ? (
              <div className="h-64">
                <ResponsiveContainer width="100%" height="100%">
                  <BarChart data={inventoryStats} layout="vertical">
                    <CartesianGrid strokeDasharray="3 3" stroke="#E7E5E4" />
                    <XAxis type="number" stroke="#6B7280" fontSize={12} />
                    <YAxis type="category" dataKey="inventory_title" width={140} stroke="#6B7280" fontSize={12} />
                    <Tooltip formatter={(value) => [`${value ?? 0} katılımcı`, 'Katılımcı']} />
                    <Bar dataKey="count" fill="#F97316" radius={[0, 4, 4, 0]} maxBarSize={40} />
                  </BarChart>
                </ResponsiveContainer>
              </div>
            ) : (
              <p className="text-gray-500 dark:text-gray-400 text-center py-8">Veri yok</p>
            )}
          </CardContent>
        </Card>
      </div>

      <Card>
        <CardTitle className="flex items-center justify-between">
          Son Katılımlar
        </CardTitle>
        <CardContent>
          {recentParticipants.length > 0 ? (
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
                  {recentParticipants.map(p => (
                    <tr key={p.id} className="border-b border-border/50 dark:border-border-dark/50">
                      <td className="py-3 font-medium text-dark dark:text-light">{p.full_name}</td>
                      <td className="py-3 text-gray-600 dark:text-gray-400">{p.company_name}</td>
                      <td className="py-3 text-gray-600 dark:text-gray-400">{p.inventory_title}</td>
                      <td className="py-3">
                        <span className={`inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium ${
                          p.status === 'Tamamlandı'
                            ? 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400'
                            : 'bg-amber-100 text-amber-700 dark:bg-amber-900/30 dark:text-amber-400'
                        }`}>
                          {p.status}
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
          ) : (
            <p className="text-gray-500 dark:text-gray-400 text-center py-8">Henüz katılımcı yok</p>
          )}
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