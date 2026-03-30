import Dexie, { type EntityTable } from 'dexie'
import type { LearnLesson, LearnUnit, UserProgress } from '@/types/database.types'

interface CachedLesson extends LearnLesson {
  cachedAt: number
}

interface CachedUnit extends LearnUnit {
  cachedAt: number
}

interface PendingProgress {
  id?: number
  user_id: string
  lesson_id: string
  status: string
  score: number | null
  attempts: number
  xp_earned: number
  completed_at: string | null
  synced: boolean
}

const db = new Dexie('koreauz-offline') as Dexie & {
  lessons: EntityTable<CachedLesson, 'id'>
  units: EntityTable<CachedUnit, 'id'>
  pendingProgress: EntityTable<PendingProgress, 'id'>
}

db.version(1).stores({
  lessons: 'id, unit_id, cachedAt',
  units: 'id, order_index, cachedAt',
  pendingProgress: '++id, user_id, lesson_id, synced',
})

export { db }
export type { CachedLesson, CachedUnit, PendingProgress }
