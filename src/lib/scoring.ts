import type { Question, Response, Scale, ScoreBand, Result } from '../types';

export function calculateScores(
  questions: Question[],
  responses: Response[],
  scales: Scale[],
  scoreBands: ScoreBand[]
): Result[] {
  const responseMap = new Map(responses.map(r => [r.question_id, r.value]));
  const scaleQuestions = new Map<string, Question[]>();

  questions.forEach(q => {
    if (!scaleQuestions.has(q.scale_id)) {
      scaleQuestions.set(q.scale_id, []);
    }
    scaleQuestions.get(q.scale_id)!.push(q);
  });

  const results: Result[] = [];

  scales.forEach(scale => {
    const scaleQs = scaleQuestions.get(scale.id) || [];
    if (scaleQs.length === 0) return;

    let rawScore = 0;
    let answeredCount = 0;

    scaleQs.forEach(q => {
      const value = responseMap.get(q.id);
      if (value !== undefined) {
        answeredCount++;
        let score = value;
        if (q.reverse_score) {
          score = 6 - value;
        }
        rawScore += score;
      }
    });

    const minPossible = scaleQs.length * 1;
    const maxPossible = scaleQs.length * 5;
    const normalizedScore = answeredCount > 0
      ? ((rawScore - minPossible) / (maxPossible - minPossible)) * 100
      : 0;

    const bands = scoreBands.filter(b => b.scale_id === scale.id);
    let bandLabel: string | null = null;
    let bandComment: string | null = null;

    for (const band of bands) {
      if (rawScore >= band.min_score && rawScore <= band.max_score) {
        bandLabel = band.label;
        bandComment = band.comment;
        break;
      }
    }

    results.push({
      id: crypto.randomUUID(),
      participant_id: '',
      scale_id: scale.id,
      raw_score: rawScore,
      normalized_score: Math.round(normalizedScore * 100) / 100,
      band_label: bandLabel,
      band_comment: bandComment,
      created_at: new Date().toISOString(),
    });
  });

  return results;
}

export function getStrengthsAndDevelopmentAreas(results: Result[], scales: Scale[]) {
  const withScale = results.map(r => ({
    ...r,
    scaleName: scales.find(s => s.id === r.scale_id)?.name || r.scale_id,
  }));

  const sorted = [...withScale].sort((a, b) => b.normalized_score - a.normalized_score);

  const strengths = sorted.filter(r => r.normalized_score >= 66).slice(0, 3);
  const developmentAreas = [...withScale]
    .filter(r => r.normalized_score <= 33)
    .sort((a, b) => a.normalized_score - b.normalized_score)
    .slice(0, 3);

  return { strengths, developmentAreas };
}

export function generateSummary(
  results: Result[],
  scales: Scale[],
  fullName: string
): string {
  const { strengths, developmentAreas } = getStrengthsAndDevelopmentAreas(results, scales);

  let summary = `Sayın ${fullName},\n\n`;
  summary += 'Kişilik ve Yetenek Envanteri sonuçlarınız aşağıda özetlenmiştir.\n\n';

  if (strengths.length > 0) {
    summary += `Güçlü Yönleriniz: ${strengths.map(s => s.scaleName).join(', ')}. `;
    summary += `Bu alanlarda ${strengths[0].band_label?.toLowerCase()} seviyedesiniz.\n\n`;
  }

  if (developmentAreas.length > 0) {
    summary += `Gelişim Alanlarınız: ${developmentAreas.map(d => d.scaleName).join(', ')}. `;
    summary += `Bu alanlarda kendinizi geliştirebilirsiniz.\n\n`;
  }

  summary += 'Bu rapor kendi bildiriminize dayanır ve mutlak bir hakikat değil, bir yöndür. ';
  summary += 'Detaylı analiz için yöneticiniz veya bir uzmanla görüşebilirsiniz.';

  return summary;
}