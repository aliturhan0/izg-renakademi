import { describe, it, expect } from 'vitest';
import { calculateScores, getStrengthsAndDevelopmentAreas, generateSummary } from './scoring';
import type { Question, Response, Scale, ScoreBand, Result } from '../types';

const createMockData = () => {
  const questions: Question[] = [
    // Scale 1: Dışadönüklük (6 questions, Q3 & Q6 reverse)
    { id: 'q1', scale_id: 's1', text: 'Q1', type: 'likert', reverse_score: false, order_index: 1, options_json: null, created_at: '' },
    { id: 'q2', scale_id: 's1', text: 'Q2', type: 'likert', reverse_score: false, order_index: 2, options_json: null, created_at: '' },
    { id: 'q3', scale_id: 's1', text: 'Q3', type: 'likert', reverse_score: true, order_index: 3, options_json: null, created_at: '' },
    { id: 'q4', scale_id: 's1', text: 'Q4', type: 'likert', reverse_score: false, order_index: 4, options_json: null, created_at: '' },
    { id: 'q5', scale_id: 's1', text: 'Q5', type: 'likert', reverse_score: false, order_index: 5, options_json: null, created_at: '' },
    { id: 'q6', scale_id: 's1', text: 'Q6', type: 'likert', reverse_score: true, order_index: 6, options_json: null, created_at: '' },
    // Scale 2: Uyumluluk (6 questions, Q2 & Q5 reverse)
    { id: 'q7', scale_id: 's2', text: 'Q7', type: 'likert', reverse_score: false, order_index: 7, options_json: null, created_at: '' },
    { id: 'q8', scale_id: 's2', text: 'Q8', type: 'likert', reverse_score: true, order_index: 8, options_json: null, created_at: '' },
    { id: 'q9', scale_id: 's2', text: 'Q9', type: 'likert', reverse_score: false, order_index: 9, options_json: null, created_at: '' },
    { id: 'q10', scale_id: 's2', text: 'Q10', type: 'likert', reverse_score: false, order_index: 10, options_json: null, created_at: '' },
    { id: 'q11', scale_id: 's2', text: 'Q11', type: 'likert', reverse_score: true, order_index: 11, options_json: null, created_at: '' },
    { id: 'q12', scale_id: 's2', text: 'Q12', type: 'likert', reverse_score: false, order_index: 12, options_json: null, created_at: '' },
  ];

  const scales: Scale[] = [
    { id: 's1', inventory_id: 'inv1', name: 'Dışadönüklük', order_index: 1, created_at: '' },
    { id: 's2', inventory_id: 'inv1', name: 'Uyumluluk', order_index: 2, created_at: '' },
  ];

  const scoreBands: ScoreBand[] = [
    // Scale 1 bands (raw: 6-30)
    { id: 'b1', scale_id: 's1', min_score: 6, max_score: 12, label: 'Düşük', comment: 'Düşük comment', created_at: '' },
    { id: 'b2', scale_id: 's1', min_score: 13, max_score: 18, label: 'Orta', comment: 'Orta comment', created_at: '' },
    { id: 'b3', scale_id: 's1', min_score: 19, max_score: 30, label: 'Yüksek', comment: 'Yüksek comment', created_at: '' },
    // Scale 2 bands (raw: 6-30)
    { id: 'b4', scale_id: 's2', min_score: 6, max_score: 12, label: 'Düşük', comment: 'Düşük comment', created_at: '' },
    { id: 'b5', scale_id: 's2', min_score: 13, max_score: 18, label: 'Orta', comment: 'Orta comment', created_at: '' },
    { id: 'b6', scale_id: 's2', min_score: 19, max_score: 30, label: 'Yüksek', comment: 'Yüksek comment', created_at: '' },
  ];

  return { questions, scales, scoreBands };
};

describe('calculateScores', () => {
  it('should correctly calculate scores for all 5s (max) - reverse questions become 1', () => {
    const { questions, scales, scoreBands } = createMockData();
    const responses: Response[] = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 5, created_at: '' }));

    const results = calculateScores(questions, responses, scales, scoreBands);

    expect(results).toHaveLength(2);
    results.forEach(r => {
      // 4 normal * 5 + 2 reverse * (6-5) = 20 + 2 = 22
      expect(r.raw_score).toBe(22);
      // normalized: (22 - 6) / (30 - 6) * 100 = 16/24 * 100 = 66.67
      expect(r.normalized_score).toBe(66.67);
      expect(r.band_label).toBe('Yüksek'); // 22 is in 19-30
    });
  });

  it('should correctly calculate scores for all 1s (min) - reverse questions become 5', () => {
    const { questions, scales, scoreBands } = createMockData();
    const responses: Response[] = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 1, created_at: '' }));

    const results = calculateScores(questions, responses, scales, scoreBands);

    expect(results).toHaveLength(2);
    results.forEach(r => {
      // 4 normal * 1 + 2 reverse * (6-1) = 4 + 10 = 14
      expect(r.raw_score).toBe(14);
      // normalized: (14 - 6) / (30 - 6) * 100 = 8/24 * 100 = 33.33
      expect(r.normalized_score).toBe(33.33);
      expect(r.band_label).toBe('Orta'); // 14 is in 13-18
    });
  });

  it('should correctly handle reverse scoring when explicitly set', () => {
    const { questions, scales, scoreBands } = createMockData();
    // Answer 1 to reverse questions (becomes 5), 5 to normal questions
    const responses: Response[] = questions.map(q => {
      let value = 5;
      if (q.reverse_score) value = 1; // reverse: 1 -> 5
      return { id: '', participant_id: 'p1', question_id: q.id, value, created_at: '' };
    });

    const results = calculateScores(questions, responses, scales, scoreBands);

    // All questions should effectively be 5 after reverse
    results.forEach(r => {
      expect(r.raw_score).toBe(30);
      expect(r.normalized_score).toBe(100);
      expect(r.band_label).toBe('Yüksek');
    });
  });

  it('should correctly calculate middle values (all 3s)', () => {
    const { questions, scales, scoreBands } = createMockData();
    const responses: Response[] = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 3, created_at: '' }));

    const results = calculateScores(questions, responses, scales, scoreBands);

    expect(results).toHaveLength(2);
    results.forEach(r => {
      // 4 normal * 3 + 2 reverse * (6-3) = 12 + 6 = 18
      expect(r.raw_score).toBe(18);
      // normalized: (18 - 6) / (30 - 6) * 100 = 12/24 * 100 = 50
      expect(r.normalized_score).toBe(50);
      expect(r.band_label).toBe('Orta');
    });
  });

  it('should handle unanswered questions (partial completion)', () => {
    const { questions, scales, scoreBands } = createMockData();
    // Only answer first 3 questions of scale 1
    const responses: Response[] = [
      { id: '', participant_id: 'p1', question_id: 'q1', value: 5, created_at: '' },
      { id: '', participant_id: 'p1', question_id: 'q2', value: 4, created_at: '' },
      { id: '', participant_id: 'p1', question_id: 'q3', value: 3, created_at: '' },
    ];

    const results = calculateScores(questions, responses, scales, scoreBands);

    // Scale 1: 3 answered, scale 2: 0 answered
    expect(results).toHaveLength(2);
    const s1 = results.find(r => r.scale_id === 's1')!;
    const s2 = results.find(r => r.scale_id === 's2')!;

    // q1: 5, q2: 4, q3: reverse 3 -> 3, total = 12
    expect(s1.raw_score).toBe(12);
    expect(s2.raw_score).toBe(0);
    expect(s2.normalized_score).toBe(0);
  });

  it('should normalize to 0-100 range', () => {
    const { questions, scales, scoreBands } = createMockData();

    // Test edge: all 1s -> 33.33 (not 0 due to reverse scoring)
    let responses = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 1, created_at: '' }));
    let results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => expect(r.normalized_score).toBe(33.33));

    // Test edge: all 5s -> 66.67 (not 100 due to reverse scoring)
    responses = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 5, created_at: '' }));
    results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => expect(r.normalized_score).toBe(66.67));

    // Test middle: all 3s -> 50
    responses = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 3, created_at: '' }));
    results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => expect(r.normalized_score).toBe(50));

    // Test true min/max with reverse answers
    // All 5 on normal, all 1 on reverse -> true max (reverse 1 becomes 5)
    responses = questions.map(q => {
      const value = q.reverse_score ? 1 : 5;
      return { id: '', participant_id: 'p1', question_id: q.id, value, created_at: '' };
    });
    results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => {
      expect(r.raw_score).toBe(30);
      expect(r.normalized_score).toBe(100);
    });

    // All 1 on normal, all 5 on reverse -> true min (reverse 5 becomes 1)
    responses = questions.map(q => {
      const value = q.reverse_score ? 5 : 1;
      return { id: '', participant_id: 'p1', question_id: q.id, value, created_at: '' };
    });
    results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => {
      expect(r.raw_score).toBe(6);
      expect(r.normalized_score).toBe(0);
    });
  });

  it('should match correct band based on raw score', () => {
    const { questions, scales, scoreBands } = createMockData();

    // Raw ~16 -> Orta (13-18)
    let responses = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 2, created_at: '' }));
    let results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => expect(r.band_label).toBe('Orta'));

    // Raw ~20 -> Yüksek (19-30)
    responses = questions.map(q => ({ id: '', participant_id: 'p1', question_id: q.id, value: 4, created_at: '' }));
    results = calculateScores(questions, responses, scales, scoreBands);
    results.forEach(r => expect(r.band_label).toBe('Yüksek'));
  });
});

describe('getStrengthsAndDevelopmentAreas', () => {
  it('should identify top 3 strengths (>=66) and bottom 3 development areas (<=33)', () => {
    const mockResults: Result[] = [
      { id: '1', participant_id: 'p1', scale_id: 's1', raw_score: 30, normalized_score: 100, band_label: 'Yüksek', band_comment: '', created_at: '' },
      { id: '2', participant_id: 'p1', scale_id: 's2', raw_score: 24, normalized_score: 75, band_label: 'Yüksek', band_comment: '', created_at: '' },
      { id: '3', participant_id: 'p1', scale_id: 's3', raw_score: 18, normalized_score: 50, band_label: 'Orta', band_comment: '', created_at: '' },
      { id: '4', participant_id: 'p1', scale_id: 's4', raw_score: 12, normalized_score: 25, band_label: 'Düşük', band_comment: '', created_at: '' },
      { id: '5', participant_id: 'p1', scale_id: 's5', raw_score: 6, normalized_score: 0, band_label: 'Düşük', band_comment: '', created_at: '' },
    ];
    const scales: Scale[] = [
      { id: 's1', inventory_id: 'inv1', name: 'Dışadönüklük', order_index: 1, created_at: '' },
      { id: 's2', inventory_id: 'inv1', name: 'Uyumluluk', order_index: 2, created_at: '' },
      { id: 's3', inventory_id: 'inv1', name: 'Sorumluluk', order_index: 3, created_at: '' },
      { id: 's4', inventory_id: 'inv1', name: 'Duygusal Denge', order_index: 4, created_at: '' },
      { id: 's5', inventory_id: 'inv1', name: 'Açıklık', order_index: 5, created_at: '' },
    ];

    const { strengths, developmentAreas } = getStrengthsAndDevelopmentAreas(mockResults, scales);

    expect(strengths).toHaveLength(2); // only 2 >= 66
    expect(strengths.map(s => s.scaleName)).toEqual(['Dışadönüklük', 'Uyumluluk']);

    // developmentAreas sorted by normalized_score ascending (lowest first)
    expect(developmentAreas).toHaveLength(2); // only 2 <= 33
    expect(developmentAreas.map(d => d.scaleName)).toEqual(['Açıklık', 'Duygusal Denge']);
  });
});

describe('generateSummary', () => {
  it('should generate readable Turkish summary', () => {
    const mockResults: Result[] = [
      { id: '1', participant_id: 'p1', scale_id: 's1', raw_score: 30, normalized_score: 100, band_label: 'Yüksek', band_comment: '', created_at: '' },
      { id: '2', participant_id: 'p1', scale_id: 's2', raw_score: 12, normalized_score: 25, band_label: 'Düşük', band_comment: '', created_at: '' },
    ];
    const scales: Scale[] = [
      { id: 's1', inventory_id: 'inv1', name: 'Dışadönüklük', order_index: 1, created_at: '' },
      { id: 's2', inventory_id: 'inv1', name: 'Uyumluluk', order_index: 2, created_at: '' },
    ];

    const summary = generateSummary(mockResults, scales, 'Ahmet Yılmaz');

    expect(summary).toContain('Sayın Ahmet Yılmaz');
    expect(summary).toContain('Güçlü Yönleriniz: Dışadönüklük');
    expect(summary).toContain('yüksek seviyedesiniz');
    expect(summary).toContain('Gelişim Alanlarınız: Uyumluluk');
    expect(summary).toContain('kendi bildiriminize dayanır');
  });
});