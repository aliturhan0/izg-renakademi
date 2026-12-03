import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import type { Participant, Response, Result, Scale, Question, ScoreBand } from '../types';

export function useParticipantReport(participantId: string | null) {
  const [participant, setParticipant] = useState<Participant | null>(null);
  const [responses, setResponses] = useState<Response[]>([]);
  const [results, setResults] = useState<Result[]>([]);
  const [scales, setScales] = useState<Scale[]>([]);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [scoreBands, setScoreBands] = useState<ScoreBand[]>([]);
  const [inventory, setInventory] = useState<{ title: string; company_name: string } | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const fetchReportData = useCallback(async () => {
    if (!participantId) return;

    try {
      setLoading(true);
      setError(null);

      const { data: pData, error: pError } = await supabase
        .from('participants')
        .select(`
          *,
          assignments:assignment_id (
            token,
            company_id,
            companies:company_id (name),
            inventories:inventory_id (title)
          )
        `)
        .eq('id', participantId)
        .single();

      if (pError || !pData) throw new Error('Katılımcı bulunamadı');

      setParticipant(pData);
      setInventory({
        title: (pData.assignments as any)?.inventories?.title || '',
        company_name: (pData.assignments as any)?.companies?.name || '',
      });

      const { data: rData } = await supabase
        .from('responses')
        .select('*')
        .eq('participant_id', participantId);
      setResponses(rData || []);

      const { data: resData } = await supabase
        .from('results')
        .select('*')
        .eq('participant_id', participantId);
      setResults(resData || []);

      const { data: invData } = await supabase
        .from('inventories')
        .select(`
          scales (
            *,
            questions (*),
            score_bands (*)
          )
        `)
        .eq('id', (pData.assignments as any)?.inventory_id)
        .single();

      if (invData?.scales) {
        const allScales = invData.scales.sort((a: Scale, b: Scale) => a.order_index - b.order_index);
        setScales(allScales);
        setQuestions(allScales.flatMap((s: Scale & { questions?: Question[]; score_bands?: ScoreBand[] }) =>
          (s.questions || []).map(q => ({ ...q, scale_id: s.id }))
        ));
        setScoreBands(allScales.flatMap((s: Scale & { questions?: Question[]; score_bands?: ScoreBand[] }) =>
          (s.score_bands || []).map(b => ({ ...b, scale_id: s.id }))
        ));
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Rapor yüklenemedi');
    } finally {
      setLoading(false);
    }
  }, [participantId]);

  useEffect(() => {
    fetchReportData();
  }, [fetchReportData]);

  return { participant, responses, results, scales, questions, scoreBands, inventory, loading, error, refetch: fetchReportData };
}