import type { Question, Response, Scale, ScoreBand, Result } from '../types';

export interface ScaleAnalysis {
  scaleId: string;
  scaleName: string;
  rawScore: number;
  maxPossible: number;
  normalizedScore: number;
  consistencyRatio: number;
  biasLabel: 'consistent' | 'under' | 'over';
  calibratedScore: number;
  conflictingPairs: ConflictingPair[];
  bandLabel: string | null;
  bandComment: string | null;
}

export interface ConflictingPair {
  question1Id: string;
  question1Text: string;
  question1Value: number;
  question2Id: string;
  question2Text: string;
  question2Value: number;
  deviation: number;
}

export interface OverallAnalysis {
  overallRawScore: number;
  overallMaxPossible: number;
  overallNormalizedScore: number;
  overallConsistencyRatio: number;
  overallBiasLabel: 'consistent' | 'under' | 'over';
  overallCalibratedScore: number;
  scaleAnalyses: ScaleAnalysis[];
}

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

function calculateScaleConsistency(
  scaleQuestions: Question[],
  responses: Response[]
): { consistencyRatio: number; biasLabel: 'consistent' | 'under' | 'over'; conflictingPairs: ConflictingPair[] } {
  const responseMap = new Map(responses.map(r => [r.question_id, r.value]));

  const regularQuestions = scaleQuestions.filter(q => !q.reverse_score);
  const reverseQuestions = scaleQuestions.filter(q => q.reverse_score);

  if (regularQuestions.length === 0 || reverseQuestions.length === 0) {
    return { consistencyRatio: 100, biasLabel: 'consistent', conflictingPairs: [] };
  }

  let totalDeviation = 0;
  let pairCount = 0;
  const conflictingPairs: ConflictingPair[] = [];

  regularQuestions.forEach(regQ => {
    const regValue = responseMap.get(regQ.id);
    if (regValue === undefined) return;

    reverseQuestions.forEach(revQ => {
      const revValue = responseMap.get(revQ.id);
      if (revValue === undefined) return;

      const revScored = 6 - revValue;
      const deviation = Math.abs(regValue - revScored);
      totalDeviation += deviation;
      pairCount++;

      if (deviation >= 3) {
        conflictingPairs.push({
          question1Id: regQ.id,
          question1Text: regQ.text,
          question1Value: regValue,
          question2Id: revQ.id,
          question2Text: revQ.text,
          question2Value: revValue,
          deviation,
        });
      }
    });
  });

  const avgDeviation = pairCount > 0 ? totalDeviation / pairCount : 0;
  const maxPossibleDeviation = 4;
  const consistencyRatio = Math.round((1 - avgDeviation / maxPossibleDeviation) * 100);

  const regularAvg = regularQuestions.reduce((sum, q) => sum + (responseMap.get(q.id) || 0), 0) / regularQuestions.length;
  const reverseAvgScored = reverseQuestions.reduce((sum, q) => sum + (6 - (responseMap.get(q.id) || 0)), 0) / reverseQuestions.length;
  const biasDiff = regularAvg - reverseAvgScored;

  let biasLabel: 'consistent' | 'under' | 'over' = 'consistent';
  if (biasDiff > 0.8) biasLabel = 'over';
  else if (biasDiff < -0.8) biasLabel = 'under';

  return { consistencyRatio: Math.max(0, Math.min(100, consistencyRatio)), biasLabel, conflictingPairs };
}

export function analyzeParticipant(
  questions: Question[],
  responses: Response[],
  scales: Scale[],
  _scoreBands: ScoreBand[],
  results: Result[]
): OverallAnalysis {
  const scaleQuestionsMap = new Map<string, Question[]>();

  questions.forEach(q => {
    if (!scaleQuestionsMap.has(q.scale_id)) {
      scaleQuestionsMap.set(q.scale_id, []);
    }
    scaleQuestionsMap.get(q.scale_id)!.push(q);
  });

  const scaleAnalyses: ScaleAnalysis[] = [];
  let totalRaw = 0;
  let totalMax = 0;
  let totalConsistency = 0;
  let scaleCount = 0;
  const biasVotes: ('under' | 'over' | 'consistent')[] = [];

  scales.forEach(scale => {
    const scaleQs = scaleQuestionsMap.get(scale.id) || [];
    if (scaleQs.length === 0) return;

    const result = results.find(r => r.scale_id === scale.id);
    if (!result) return;

    const { consistencyRatio, biasLabel, conflictingPairs } = calculateScaleConsistency(scaleQs, responses);

    let calibratedScore = result.normalized_score;
    if (biasLabel === 'under') {
      calibratedScore = Math.min(100, result.normalized_score + (100 - result.normalized_score) * 0.3);
    } else if (biasLabel === 'over') {
      calibratedScore = Math.max(0, result.normalized_score - result.normalized_score * 0.3);
    }

    scaleAnalyses.push({
      scaleId: scale.id,
      scaleName: scale.name,
      rawScore: result.raw_score,
      maxPossible: scaleQs.length * 5,
      normalizedScore: result.normalized_score,
      consistencyRatio,
      biasLabel,
      calibratedScore: Math.round(calibratedScore * 10) / 10,
      conflictingPairs: conflictingPairs.slice(0, 3),
      bandLabel: result.band_label,
      bandComment: result.band_comment,
    });

    totalRaw += result.raw_score;
    totalMax += scaleQs.length * 5;
    totalConsistency += consistencyRatio;
    scaleCount++;
    biasVotes.push(biasLabel);
  });

  const overallNormalized = totalMax > 0 ? (totalRaw / totalMax) * 100 : 0;
  const overallConsistency = scaleCount > 0 ? Math.round(totalConsistency / scaleCount) : 100;

  const underCount = biasVotes.filter(b => b === 'under').length;
  const overCount = biasVotes.filter(b => b === 'over').length;
  let overallBiasLabel: 'consistent' | 'under' | 'over' = 'consistent';
  if (underCount > overCount && underCount > scaleCount / 2) overallBiasLabel = 'under';
  else if (overCount > underCount && overCount > scaleCount / 2) overallBiasLabel = 'over';

  let overallCalibrated = overallNormalized;
  if (overallBiasLabel === 'under') {
    overallCalibrated = Math.min(100, overallNormalized + (100 - overallNormalized) * 0.3);
  } else if (overallBiasLabel === 'over') {
    overallCalibrated = Math.max(0, overallNormalized - overallNormalized * 0.3);
  }

  return {
    overallRawScore: totalRaw,
    overallMaxPossible: totalMax,
    overallNormalizedScore: Math.round(overallNormalized * 10) / 10,
    overallConsistencyRatio: overallConsistency,
    overallBiasLabel,
    overallCalibratedScore: Math.round(overallCalibrated * 10) / 10,
    scaleAnalyses,
  };
}