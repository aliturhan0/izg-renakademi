import { useState, useEffect, useCallback } from 'react';
import { supabase } from '../lib/supabase';
import type { Participant, Response, Result } from '../types';

const STORAGE_KEY = 'izgoren_participant';

export function useParticipant(assignmentId: string | null) {
  const [participant, setParticipant] = useState<Participant | null>(null);
  const [responses, setResponses] = useState<Response[]>([]);
  const [loading, setLoading] = useState(false);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    if (!assignmentId) return;

    const stored = localStorage.getItem(`${STORAGE_KEY}_${assignmentId}`);
    if (stored) {
      try {
        const parsed = JSON.parse(stored);
        setParticipant(parsed.participant);
        setResponses(parsed.responses || []);
      } catch {
        localStorage.removeItem(`${STORAGE_KEY}_${assignmentId}`);
      }
    }
  }, [assignmentId]);

  const saveToStorage = useCallback((p: Participant | null, r: Response[]) => {
    if (!assignmentId) return;
    if (p) {
      localStorage.setItem(`${STORAGE_KEY}_${assignmentId}`, JSON.stringify({ participant: p, responses: r }));
    } else {
      localStorage.removeItem(`${STORAGE_KEY}_${assignmentId}`);
    }
  }, [assignmentId]);

  const createParticipant = useCallback(async (fullName: string, position?: string, department?: string) => {
    if (!assignmentId) throw new Error('Assignment ID gerekli');

    setLoading(true);
    try {
      const { data, error } = await supabase
        .from('participants')
        .insert({
          assignment_id: assignmentId,
          full_name: fullName,
          position: position || null,
          department: department || null,
          consent_given: true,
        })
        .select()
        .single();

      if (error) throw error;

      const newParticipant = { ...data, responses: [] };
      setParticipant(newParticipant);
      saveToStorage(newParticipant, []);
      return newParticipant;
    } finally {
      setLoading(false);
    }
  }, [assignmentId, saveToStorage]);

  const saveResponse = useCallback(async (questionId: string, value: number) => {
    if (!participant) throw new Error('Katılımcı yok');

    const existingIndex = responses.findIndex(r => r.question_id === questionId);
    const newResponse: Response = {
      id: existingIndex >= 0 ? responses[existingIndex].id : crypto.randomUUID(),
      participant_id: participant.id,
      question_id: questionId,
      value,
      created_at: new Date().toISOString(),
    };

    const updatedResponses = existingIndex >= 0
      ? responses.map((r, i) => i === existingIndex ? newResponse : r)
      : [...responses, newResponse];

    setResponses(updatedResponses);
    saveToStorage(participant, updatedResponses);

    try {
      await supabase
        .from('responses')
        .upsert({
          participant_id: participant.id,
          question_id: questionId,
          value,
        });
    } catch {
      // Ignore sync errors, localStorage has the data
    }
  }, [participant, responses, saveToStorage]);

  const getResponse = useCallback((questionId: string): number | undefined => {
    return responses.find(r => r.question_id === questionId)?.value;
  }, [responses]);

  const completeParticipant = useCallback(async () => {
    if (!participant || !assignmentId) return;

    setSaving(true);
    try {
      // Call SECURITY DEFINER RPC: completes participant and closes assignment only if is_single_use=true
      const { error } = await supabase.rpc('complete_participant_and_maybe_close_assignment', {
        p_participant_id: participant.id,
        p_assignment_id: assignmentId,
      });

      if (error) throw error;

      const completed = { ...participant, completed_at: new Date().toISOString() };
      setParticipant(completed);
      saveToStorage(completed, responses);
    } finally {
      setSaving(false);
    }
  }, [participant, assignmentId, responses, saveToStorage]);

  const saveResults = useCallback(async (results: Result[]) => {
    if (!participant) return;

    try {
      await supabase
        .from('results')
        .upsert(results.map(r => ({
          participant_id: participant.id,
          scale_id: r.scale_id,
          raw_score: r.raw_score,
          normalized_score: r.normalized_score,
          band_label: r.band_label,
          band_comment: r.band_comment,
        })));
    } catch {
      // Ignore sync errors
    }
  }, [participant]);

  const progress = participant ? (responses.length / (participant.assignment_id ? 30 : 1)) * 100 : 0;

  return {
    participant,
    responses,
    loading,
    saving,
    createParticipant,
    saveResponse,
    getResponse,
    completeParticipant,
    saveResults,
    progress: Math.min(100, progress),
    answeredCount: responses.length,
  };
}