export type QuestionType = 'likert' | 'multiple_choice';

export interface Inventory {
  id: string;
  company_id: string | null;
  title: string;
  description: string | null;
  estimated_minutes: number;
  question_count: number;
  kvkk_text: string;
  show_results_default: boolean;
  is_single_use: boolean;
  is_sample: boolean;
  created_at: string;
}

export interface Scale {
  id: string;
  inventory_id: string;
  name: string;
  order_index: number;
  created_at: string;
}

export interface Question {
  id: string;
  scale_id: string;
  text: string;
  type: QuestionType;
  options_json: Record<string, unknown> | null;
  reverse_score: boolean;
  order_index: number;
  created_at: string;
}

export interface ScoreBand {
  id: string;
  scale_id: string;
  min_score: number;
  max_score: number;
  label: string;
  comment: string;
  created_at: string;
}

export interface Assignment {
  id: string;
  inventory_id: string;
  company_id: string | null;
  token: string;
  expires_at: string | null;
  status: 'active' | 'completed' | 'expired';
  created_at: string;
}

export interface Participant {
  id: string;
  assignment_id: string;
  full_name: string;
  position: string | null;
  department: string | null;
  consent_given: boolean;
  started_at: string;
  completed_at: string | null;
  created_at: string;
}

export interface Response {
  id: string;
  participant_id: string;
  question_id: string;
  value: number;
  created_at: string;
}

export interface Result {
  id: string;
  participant_id: string;
  scale_id: string;
  raw_score: number;
  normalized_score: number;
  band_label: string | null;
  band_comment: string | null;
  created_at: string;
}

export interface ParticipantCard {
  id: string;
  participant_id: string;
  scale_id: string;
  target_text: string | null;
  behavior_text: string | null;
  development_text: string | null;
  // Enhanced fields for Step 3 (Hedef Koy)
  low_score_items: string | null;           // Düşük puanlı cümleler
  why_goal: string | null;                   // Neden / 3 aylık hedef
  if_then_behavior_1: string | null;         // Ne zaman... olduğunda... yapacağım (1)
  if_then_behavior_2: string | null;         // Ne zaman... olduğunda... yapacağım (2)
  custom_behavior: string | null;            // Özel davranış
  how_to_measure: string | null;             // Nasıl anlayacağım
  how_to_use_strengths: string | null;       // Güçlü yanımı nasıl kullanacağım
  supporters: string | null;                 // Destekçilerim
  summary: string | null;                    // Gelişim kartım özeti
  created_at: string;
  updated_at: string;
}

// Extended types with relations
export interface QuestionWithScale extends Question {
  scale?: Scale;
}

export interface InventoryWithDetails extends Inventory {
  scales?: (Scale & { questions?: Question[]; score_bands?: ScoreBand[] })[];
}

export interface ParticipantWithDetails extends Participant {
  assignment?: Assignment & { inventory?: Inventory };
  responses?: Response[];
  results?: (Result & { scale?: Scale })[];
}

export interface LikertOption {
  value: number;
  label: string;
}

export const LIKERT_OPTIONS: LikertOption[] = [
  { value: 1, label: 'Hiç katılmıyorum' },
  { value: 2, label: 'Katılmıyorum' },
  { value: 3, label: 'Kararsızım' },
  { value: 4, label: 'Katılıyorum' },
  { value: 5, label: 'Tamamen katılıyorum' },
];