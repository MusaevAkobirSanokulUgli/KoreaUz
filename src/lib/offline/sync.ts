import { db } from './db'
import { createClient } from '@/lib/supabase/client'

export async function cacheLessonsForUnit(unitId: string) {
  const supabase = createClient()
  const { data: lessons } = await supabase
    .from('learn_lessons')
    .select('*')
    .eq('unit_id', unitId)
    .order('order_index')

  if (lessons) {
    const now = Date.now()
    await db.lessons.bulkPut(
      lessons.map((l) => ({ ...l, cachedAt: now }))
    )
  }
}

export async function cacheAllUnits() {
  const supabase = createClient()
  const { data: units } = await supabase
    .from('learn_units')
    .select('*')
    .order('order_index')

  if (units) {
    const now = Date.now()
    await db.units.bulkPut(
      units.map((u) => ({ ...u, cachedAt: now }))
    )
  }
}

export async function getCachedLesson(lessonId: string) {
  return db.lessons.get(lessonId)
}

export async function getCachedLessonsForUnit(unitId: string) {
  return db.lessons.where('unit_id').equals(unitId).sortBy('order_index')
}

export async function getCachedUnits() {
  return db.units.orderBy('order_index').toArray()
}

export async function saveProgressOffline(progress: {
  user_id: string
  lesson_id: string
  status: string
  score: number | null
  attempts: number
  xp_earned: number
  completed_at: string | null
}) {
  await db.pendingProgress.add({
    ...progress,
    synced: false,
  })
}

export async function syncPendingProgress() {
  const pending = await db.pendingProgress.where('synced').equals(0).toArray()
  if (pending.length === 0) return

  const supabase = createClient()

  for (const p of pending) {
    const { error } = await supabase.from('user_progress').upsert(
      {
        user_id: p.user_id,
        lesson_id: p.lesson_id,
        status: p.status,
        score: p.score,
        attempts: p.attempts,
        xp_earned: p.xp_earned,
        completed_at: p.completed_at,
      },
      { onConflict: 'user_id,lesson_id' }
    )

    if (!error && p.id) {
      await db.pendingProgress.update(p.id, { synced: true })
    }
  }

  // Clean up synced entries
  await db.pendingProgress.where('synced').equals(1).delete()
}

// Listen for online event to sync
if (typeof window !== 'undefined') {
  window.addEventListener('online', () => {
    syncPendingProgress()
  })
}
