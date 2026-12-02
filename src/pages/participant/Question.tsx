import { useState, useEffect, useCallback } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import { Card, CardContent } from '../../components/ui/Card';
import { Button } from '../../components/ui/Button';
import { ProgressBar } from '../../components/ui/ProgressBar';
import { LikertScale } from '../../components/ui/LikertScale';
import { useInventory } from '../../hooks/useInventory';
import { useParticipant } from '../../hooks/useParticipant';
import { LIKERT_OPTIONS } from '../../types';

export function Question() {
  const { token, index } = useParams<{ token: string; index: string }>();
  const navigate = useNavigate();
  const questionIndex = parseInt(index || '0', 10);

  const { inventory, assignment, loading: invLoading, error: invError, getAllQuestions } = useInventory(token || '');
  const { loading: partLoading, saving, saveResponse, getResponse, completeParticipant, progress, answeredCount } = useParticipant(assignment?.id || null);

  const allQuestions = getAllQuestions();
  const question = allQuestions[questionIndex];
  const totalQuestions = allQuestions.length;
  const isLast = questionIndex === totalQuestions - 1;
  const currentValue = question ? getResponse(question.id) : undefined;

  const [autoSaveTimer, setAutoSaveTimer] = useState<ReturnType<typeof setTimeout> | null>(null);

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

  if (!question || !inventory || !assignment) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-background px-4">
        <Card variant="outlined" className="max-w-md w-full text-center">
          <CardContent className="pt-8">
            <div className="text-6xl mb-4">❓</div>
            <h1 className="text-2xl font-bold text-dark dark:text-light mb-2">Soru Bulunamadı</h1>
            <Button variant="primary" onClick={() => navigate(`/t/${token}/done`)}>
              Tamamla
            </Button>
          </CardContent>
        </Card>
      </div>
    );
  }

  const handleAnswer = useCallback((value: number) => {
    if (!question) return;
    saveResponse(question.id, value);

    if (autoSaveTimer) clearTimeout(autoSaveTimer);
    setAutoSaveTimer(setTimeout(() => {
      // Auto-save to Supabase happens in saveResponse
    }, 500));
  }, [question, saveResponse, autoSaveTimer]);

  const handlePrev = () => {
    if (questionIndex > 0) {
      navigate(`/t/${token}/q/${questionIndex - 1}`);
    }
  };

  const handleNext = () => {
    if (!currentValue) return;
    if (isLast) {
      navigate(`/t/${token}/done`);
    } else {
      navigate(`/t/${token}/q/${questionIndex + 1}`);
    }
  };

  const handleComplete = async () => {
    if (!currentValue) return;
    await completeParticipant();
    navigate(`/t/${token}/done`);
  };

  useEffect(() => {
    return () => {
      if (autoSaveTimer) clearTimeout(autoSaveTimer);
    };
  }, [autoSaveTimer]);

  return (
    <div className="min-h-screen bg-background py-8 px-4">
      <ProgressBar
        value={progress}
        max={100}
        label={`Soru ${questionIndex + 1} / ${totalQuestions}`}
        className="max-w-2xl mx-auto mb-8 px-4"
        height="md"
      />

      <div className="max-w-2xl mx-auto">
        <Card className="animate-fade-in mb-6">
          <CardContent className="pt-6">
            <div className="mb-6">
              <p className="text-sm text-gray-500 dark:text-gray-400 mb-1">
                Ölçek: <span className="font-medium text-dark dark:text-light">
                  {inventory.scales?.find(s => s.questions?.some(q => q.id === question.id))?.name || 'Bilinmiyor'}
                </span>
              </p>
              <h2 className="text-xl font-semibold text-dark dark:text-light leading-relaxed">
                {question.text}
              </h2>
            </div>

            <LikertScale
              name={`q-${question.id}`}
              value={currentValue}
              onChange={handleAnswer}
              options={LIKERT_OPTIONS}
              disabled={saving}
            />
          </CardContent>
        </Card>

        <div className="flex items-center justify-between gap-4 animate-slide-up">
          <Button
            variant="ghost"
            onClick={handlePrev}
            disabled={questionIndex === 0 || saving}
            size="lg"
          >
            ← Geri
          </Button>

          <div className="flex-1 flex justify-center">
            <span className="text-sm text-gray-500 dark:text-gray-400">
              {answeredCount} / {totalQuestions} cevaplandı
            </span>
          </div>

          {isLast ? (
            <Button
              size="lg"
              onClick={handleComplete}
              disabled={!currentValue || saving}
              className="min-w-[140px]"
            >
              {saving ? 'Tamamlanıyor...' : 'Tamamla'}
            </Button>
          ) : (
            <Button
              size="lg"
              onClick={handleNext}
              disabled={!currentValue || saving}
              className="min-w-[140px]"
            >
              İleri →
            </Button>
          )}
        </div>
      </div>
    </div>
  );
}