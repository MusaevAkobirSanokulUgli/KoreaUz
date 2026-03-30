export type Language = 'uz' | 'ru' | 'ko'
export type UserGoal = 'eps_topik' | 'university' | 'business'
export type Country = 'KR' | 'UZ'
export type LessonType = 'vocabulary' | 'grammar' | 'listening' | 'quiz'
export type LessonStatus = 'not_started' | 'in_progress' | 'completed'
export type TestSection = 'listening' | 'reading'
export type PostCategory = 'jobs' | 'housing' | 'eps_topik' | 'general'

export interface Profile {
  id: string
  username: string | null
  full_name: string | null
  avatar_url: string | null
  language: Language
  goal: UserGoal
  country: Country
  total_xp: number
  created_at: string
}

export interface LearnUnit {
  id: string
  order_index: number
  title_uz: string
  title_ru: string
  title_ko: string
  description_uz: string
  difficulty: number
  is_premium: boolean
  lesson_count?: number
  completed_count?: number
}

export interface VocabItem {
  korean: string
  romanization: string
  uzbek: string
  russian: string
  example_kr: string
  example_uz: string
}

export interface QuizQuestion {
  question_uz: string
  question_ru: string
  options: string[]
  correct_index: number
  explanation_uz?: string
}

export interface LessonContent {
  vocabulary?: VocabItem[]
  grammar?: {
    title_uz: string
    title_ru: string
    explanation_uz: string
    explanation_ru: string
    examples: { korean: string; uzbek: string; russian: string }[]
  }
  quiz?: QuizQuestion[]
}

export interface LearnLesson {
  id: string
  unit_id: string
  order_index: number
  type: LessonType
  title_uz: string
  title_ru: string
  title_ko: string
  content: LessonContent
  xp_reward: number
  is_premium: boolean
}

export interface UserProgress {
  id: string
  user_id: string
  lesson_id: string
  status: LessonStatus
  score: number | null
  attempts: number
  xp_earned: number
  completed_at: string | null
}

export interface MockTest {
  id: string
  title_uz: string
  title_ru: string
  section: TestSection
  questions: QuizQuestion[]
  time_limit_secs: number
  is_premium: boolean
}

export interface TestAttempt {
  id: string
  user_id: string
  test_id: string
  score: number
  answers: number[]
  time_taken_secs: number
  created_at: string
}

export interface GuideCategory {
  id: string
  slug: string
  title_uz: string
  title_ru: string
  title_ko: string
  icon: string
  order_index: number
  article_count?: number
}

export interface GuideArticle {
  id: string
  category_id: string
  slug: string
  title_uz: string
  title_ru: string
  body_uz: string
  body_ru: string
  is_emergency: boolean
  order_index: number
}

export interface ChecklistTemplate {
  id: string
  goal: UserGoal
  title_uz: string
  title_ru: string
  items: { id: string; text_uz: string; text_ru: string }[]
}

export interface UserChecklistProgress {
  user_id: string
  template_id: string
  completed_items: string[]
}

export interface Post {
  id: string
  author_id: string
  category: PostCategory
  title: string
  body: string
  upvotes: number
  comment_count: number
  created_at: string
  author?: Pick<Profile, 'username' | 'avatar_url'>
}

export interface Comment {
  id: string
  post_id: string
  author_id: string
  parent_id: string | null
  body: string
  upvotes: number
  created_at: string
  author?: Pick<Profile, 'username' | 'avatar_url'>
  replies?: Comment[]
}

export interface PostVote {
  user_id: string
  post_id: string
  value: 1 | -1
}

export interface CommentVote {
  user_id: string
  comment_id: string
  value: 1 | -1
}
