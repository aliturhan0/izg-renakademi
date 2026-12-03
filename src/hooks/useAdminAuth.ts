import { useAuth } from '../contexts/AuthContext';

export function useAdminAuth() {
  return useAuth();
}