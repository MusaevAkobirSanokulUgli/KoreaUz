'use client'

import { useEffect, useState, use } from 'react'
import { TopHeader } from '@/components/layout/TopHeader'
import { LessonPlayer } from '@/components/learn/LessonPlayer'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { LearnLesson } from '@/types/database.types'

export default function LessonPage({ params }: { params: Promise<{ unitId: string; lessonId: string }> }) {
  const { lessonId } = use(params)
  const { t } = useTranslation()
  const { user } = useAuth()
  const [lesson, setLesson] = useState<LearnLesson | null>(null)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()
      const { data } = await supabase
        .from('learn_lessons')
        .select('*')
        .eq('id', lessonId)
        .single()
      setLesson(data)
    }
    fetch()
  }, [lessonId])

  if (!lesson) {
    return (
      <div>
        <TopHeader title={t('learn.lessons')} showBack showLanguage={false} />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  return (
    <div>
      <TopHeader title={lesson.title_uz} showBack showLanguage={false} />
      <div className="py-6">
        <LessonPlayer lesson={lesson} userId={user?.id} />
      </div>
    </div>
  )
}
