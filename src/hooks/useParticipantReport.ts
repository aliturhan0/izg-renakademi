import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import { calculateScores } from '../lib/scoring';
import type { Participant, Response, Result, Scale, Question, ScoreBand, ParticipantCard } from '../types';

export function useParticipantReport(participantId: string | null) {
  const [participant, setParticipant] = useState<Participant | null>(null);
  const [responses, setResponses] = useState<Response[]>([]);
  const [results, setResults] = useState<Result[]>([]);
  const [scales, setScales] = useState<Scale[]>([]);
  const [questions, setQuestions] = useState<Question[]>([]);
  const [scoreBands, setScoreBands] = useState<ScoreBand[]>([]);
  const [participantCards, setParticipantCards] = useState<ParticipantCard[]>([]);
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
            inventory_id,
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

      const { data: cardsData } = await supabase
        .from('participant_cards')
        .select('*')
        .eq('participant_id', participantId);
      setParticipantCards(cardsData || []);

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

      // If no results in DB but we have responses, calculate on-the-fly
      if ((!resData || resData.length === 0) && (rData && rData.length > 0) && invData?.scales) {
        const allScales = invData.scales.sort((a: Scale, b: Scale) => a.order_index - b.order_index);
        const allQuestions = allScales.flatMap((s: Scale & { questions?: Question[] }) =>
          (s.questions || []).map(q => ({ ...q, scale_id: s.id }))
        );
        const allScoreBands = allScales.flatMap((s: Scale & { score_bands?: ScoreBand[] }) =>
          (s.score_bands || []).map(b => ({ ...b, scale_id: s.id }))
        );
        const calculated = calculateScores(allQuestions, rData, allScales, allScoreBands);
        setResults(calculated);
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

  return { participant, responses, results, scales, questions, scoreBands, participantCards, inventory, loading, error, refetch: fetchReportData };
}