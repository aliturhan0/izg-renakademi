import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import type { InventoryWithDetails, Assignment, Question, Scale, ScoreBand } from '../types';

type ScaleWithDetails = Scale & { questions?: Question[]; score_bands?: ScoreBand[] };

export function useInventory(token: string) {
  const [inventory, setInventory] = useState<InventoryWithDetails | null>(null);
  const [assignment, setAssignment] = useState<Assignment | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!token) return;

    const fetchData = async () => {
      try {
        setLoading(true);
        setError(null);

        const { data: assignmentData, error: assignmentError } = await supabase
          .from('assignments')
          .select('*')
          .eq('token', token)
          .single();

        if (assignmentError || !assignmentData) {
          throw new Error('Geçersiz veya süresi dolmuş link');
        }

        if (assignmentData.status !== 'active') {
          throw new Error('Bu link artık geçerli değil');
        }

        if (assignmentData.expires_at && new Date(assignmentData.expires_at) < new Date()) {
          throw new Error('Link süresi dolmuş');
        }

        setAssignment(assignmentData);

        const { data: inventoryData, error: inventoryError } = await supabase
          .from('inventories')
          .select(`
            *,
            scales (
              *,
              questions (*),
              score_bands (*)
            )
          `)
          .eq('id', assignmentData.inventory_id)
          .single();

        if (inventoryError || !inventoryData) {
          throw new Error('Envanter bulunamadı');
        }

        inventoryData.scales?.forEach((scale: { questions?: Question[]; score_bands?: ScoreBand[]; order_index: number }) => {
          scale.questions?.sort((a: Question, b: Question) => a.order_index - b.order_index);
          scale.score_bands?.sort((a: ScoreBand, b: ScoreBand) => a.min_score - b.min_score);
        });
        inventoryData.scales?.sort((a: { order_index: number }, b: { order_index: number }) => a.order_index - b.order_index);

        setInventory(inventoryData);
      } catch (err) {
        setError(err instanceof Error ? err.message : 'Bir hata oluştu');
      } finally {
        setLoading(false);
      }
    };

    fetchData();
  }, [token]);

  const getAllQuestions = useCallback((): Question[] => {
    if (!inventory?.scales) return [];
    return inventory.scales.flatMap(scale =>
      (scale.questions || []).map(q => ({ ...q, scale_id: scale.id }))
    );
  }, [inventory]);

  const getScaleById = useCallback((scaleId: string): ScaleWithDetails | undefined => {
    return inventory?.scales?.find(s => s.id === scaleId);
  }, [inventory]);

  const getScoreBands = useCallback((scaleId: string): ScoreBand[] => {
    return inventory?.scales?.find(s => s.id === scaleId)?.score_bands || [];
  }, [inventory]);

  return { inventory, assignment, loading, error, getAllQuestions, getScaleById, getScoreBands };
}