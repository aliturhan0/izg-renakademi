import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import { AuthProvider } from './contexts/AuthContext';
import { ErrorBoundary } from './components/ErrorBoundary';
import { Welcome } from './pages/participant/Welcome';
import { InfoForm } from './pages/participant/InfoForm';
import { Question } from './pages/participant/Question';
import { Complete } from './pages/participant/Complete';
import { Results } from './pages/participant/Results';
import { DevelopmentCards } from './pages/participant/DevelopmentCards';
import { Finished } from './pages/participant/Finished';
import { AdminLayout } from './components/admin/AdminLayout';
import { RequireAdmin } from './components/admin/RequireAdmin';
import { AdminLogin } from './pages/admin/Login';
import { OtpVerify } from './pages/admin/OtpVerify';
import { Dashboard } from './pages/admin/Dashboard';
import { Participants } from './pages/admin/Participants';
import { ParticipantReport } from './pages/admin/ParticipantReport';
import { LinkGenerator } from './pages/admin/LinkGenerator';
import { ExportPage } from './pages/admin/Export';
import { Companies } from './pages/admin/Companies';
import { Inventories } from './pages/admin/Inventories';
import { Import } from './pages/admin/Import';
import { Reports } from './pages/admin/Reports';

function AppRoutes() {
  return (
    <Routes>
      {/* Public participant routes */}
      <Route path="/t/:token" element={<Welcome />} />
      <Route path="/t/:token/info" element={<InfoForm />} />
      <Route path="/t/:token/q/:index" element={<Question />} />
      <Route path="/t/:token/done" element={<Complete />} />
      <Route path="/t/:token/results" element={<Results />} />
      <Route path="/t/:token/development-cards" element={<DevelopmentCards />} />
      <Route path="/t/:token/finished" element={<Finished />} />
      <Route path="/t/:token/report" element={<div className="min-h-screen flex items-center justify-center bg-background p-4"><div className="text-center"><h1 className="text-2xl font-bold mb-2">Detaylı Rapor</h1><p className="text-gray-600 dark:text-gray-400">Katılımcı raporu için admin panelinden erişin</p></div></div>} />

      {/* Login page OUTSIDE AdminLayout - no sidebar */}
      <Route path="/admin/login" element={<AdminLogin />} />
      <Route path="/admin/verify" element={<OtpVerify />} />

      {/* Protected admin routes INSIDE AdminLayout + RequireAdmin */}
      <Route element={<AdminLayout />}>
        <Route element={<RequireAdmin />}>
          <Route path="/admin" element={<Dashboard />} />
          <Route path="/admin/participants" element={<Participants />} />
          <Route path="/admin/participants/:id/report" element={<ParticipantReport />} />
          <Route path="/admin/links" element={<LinkGenerator />} />
          <Route path="/admin/inventories" element={<Inventories />} />
          <Route path="/admin/companies" element={<Companies />} />
          <Route path="/admin/import" element={<Import />} />
          <Route path="/admin/reports" element={<Reports />} />
          <Route path="/admin/export" element={<ExportPage />} />
        </Route>
      </Route>

      <Route path="/" element={<Navigate to="/t/sample-token-123" replace />} />
      <Route path="*" element={<Navigate to="/t/sample-token-123" replace />} />
    </Routes>
  );
}

function App() {
  return (
    <BrowserRouter>
      <AuthProvider>
        <ErrorBoundary>
          <AppRoutes />
        </ErrorBoundary>
      </AuthProvider>
    </BrowserRouter>
  );
}

export default App;