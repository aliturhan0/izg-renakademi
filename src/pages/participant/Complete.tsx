import { useEffect, useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent, CardTitle } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';
import { calculateScores } from '../../lib/scoring';

export function Complete() {
  const { token } = useParams<{ token: string }>();
  const navigate = useNavigate();
  const { inventory, assignment, loading: invLoading, error: invError, getAllQuestions } = useInventory(token || '');
  const { participant, responses, loading: partLoading, completeParticipant, saveResponsesAndComplete, saveResults, getResponse } = useParticipant(assignment?.id || null);

  const [showResults, setShowResults] = useState(false);
  const [results, setResults] = useState<ReturnType<typeof calculateScores> | null>(null);
  const [resultsSaved, setResultsSaved] = useState(false);
  const [completionDone, setCompletionDone] = useState(false);

  const allQuestions = getAllQuestions();

  useEffect(() => {
    if (inventory && participant && responses.length > 0) {
      const scales = inventory.scales || [];
      const scoreBands = inventory.scales?.flatMap(s => s.score_bands || []) || [];

      const calculated = calculateScores(allQuestions, responses, scales, scoreBands);
      setResults(calculated);
      setShowResults(inventory.show_results_default);
    }
  }, [inventory, participant, responses, allQuestions]);

  useEffect(() => {
    if (participant && !participant.completed_at && !completionDone && responses.length > 0) {
      const runCompletion = async () => {
        try {
          const data = await saveResponsesAndComplete(allQuestions);
          if (data?.results && data.results.length > 0) {
            // Convert RPC results to local format
            const calculatedResults = data.results.map((r: { scale_id: string; raw_score: number; normalized_score: number; band_label: string; band_comment: string; scale_name: string }) => ({
              id: crypto.randomUUID(),
              participant_id: participant.id,
              scale_id: r.scale_id,
              raw_score: r.raw_score,
              normalized_score: r.normalized_score,
              band_label: r.band_label,
              band_comment: r.band_comment,
              created_at: new Date().toISOString(),
            }));
            setResults(calculatedResults);
            setShowResults(data.show_results || inventory.show_results_default);
          }
          setCompletionDone(true);
        } catch (err) {
          console.error('Completion failed:', err);
          // Fallback to legacy completeParticipant
          await completeParticipant();
          setCompletionDone(true);
        }
      };
      runCompletion();
    }
  }, [participant, responses, allQuestions, saveResponsesAndComplete, completeParticipant, inventory, completionDone]);

  useEffect(() => {
    if (results && participant && !resultsSaved) {
      saveResults(results);
      setResultsSaved(true);
    }
  }, [results, participant, saveResults, resultsSaved]);

  if (invLoading || partLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background">
        <div className="animate-pulse-soft text-primary text-xl">Yükleniyor...</div>
      </div>
    );
  }

  if (invError) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">⚠️</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Erişim Hatası</h1>
            <p className="text-gray-600 dark:text-gray-400 mb-6">{invError}</p>
            <Button variant="ghost" onClick={() => window.history.back()}>
              Geri Dön
            </Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-background py-12 px-4">
      <ProgressBar value={100} max={100} label="Tamamlandı" className="max-w-2xl mx-auto mb-8 px-4" />

      <div className="max-w-2xl mx-auto">
        <Card className="animate-fade-in mb-6">
          <CardContent className="pt-8 text-center">
            <div className="inline-flex items-center justify-center w-20 h-20 rounded-full bg-green-100 dark:bg-green-900/30 text-green-600 dark:text-green-400 mb-6">
              <svg className="w-10 h-10" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
              </svg>
            </div>
            <h1 className="text-3xl font-bold text-dark dark:text-light mb-2">Teşekkürler!</h1>
            <p className="text-gray-600 dark:text-gray-400 text-lg mb-2">
              {participant?.full_name || 'Katılımcı'}, envanteri başarıyla tamamladınız.
            </p>
            <p className="text-sm text-gray-500 dark:text-gray-400">
              Cevaplarınız kayıt altına alındı. Yöneticiniz sonuçları inceleyecektir.
            </p>
          </CardContent>
        </Card>

        {showResults && results && results.length > 0 && (
          <Card className="animate-slide-up mb-6">
            <CardContent className="pt-6">
              <CardTitle className="mb-4">Sonuçlarınız</CardTitle>
              <div className="space-y-3">
                {results.map(r => {
                  const scale = inventory?.scales?.find(s => s.id === r.scale_id);
                  const color = getScoreColor(r.normalized_score);
                  return (
                    <div key={r.scale_id} className="p-4 bg-surface dark:bg-surface-dark rounded-xl">
                      <div className="flex items-center justify-between mb-2">
                        <span className="font-medium text-dark dark:text-light">{scale?.name}</span>
                        <span className={`text-sm font-semibold ${color.text}`}>{r.band_label}</span>
                      </div>
                      <div className="h-2 bg-border dark:bg-border-dark rounded-full overflow-hidden">
                        <div
                          className="h-full rounded-full transition-all duration-500"
                          style={{ width: `${r.normalized_score}%`, backgroundColor: color.bg }}
                        />
                      </div>
                      <p className="mt-2 text-sm text-gray-600 dark:text-gray-400">{r.band_comment}</p>
                    </div>
                  );
                })}
              </div>
              <Button variant="outline" className="mt-4 w-full" onClick={() => navigate(`/t/${token}/report`)}>
                Detaylı Raporu Görüntüle
              </Button>
            </CardContent>
          </Card>
        )}

        {!showResults && (
          <Card variant="outlined" className="animate-slide-up">
            <CardContent className="pt-6 text-center">
              <p className="text-gray-600 dark:text-gray-400 mb-4">
                Sonuçlarınız yöneticinizle paylaşılacak. İsterseniz yöneticinizden detaylı raporu talep edebilirsiniz.
              </p>
              <Button variant="ghost" onClick={() => window.close()}>
                Kapat
              </Button>
            </CardContent>
          </Card>
        )}
      </div>
    </div>
  );
}

function getScoreColor(score: number) {
  if (score >= 66) return { text: 'text-green-600 dark:text-green-400', bg: '#22C55E' };
  if (score >= 33) return { text: 'text-amber-600 dark:text-amber-400', bg: '#F59E0B' };
  return { text: 'text-red-600 dark:text-red-400', bg: '#EF4444' };
}