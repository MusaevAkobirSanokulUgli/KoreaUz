'use client'

import { useEffect, useState, use } from 'react'
import Link from 'next/link'
import { Check, Lock, BookOpen, GraduationCap, HelpCircle, Headphones } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { LearnLesson, LearnUnit, UserProgress } from '@/types/database.types'

const typeIcons = {
  vocabulary: BookOpen,
  grammar: GraduationCap,
  quiz: HelpCircle,
  listening: Headphones,
}

export default function UnitPage({ params }: { params: Promise<{ unitId: string }> }) {
  const { unitId } = use(params)
  const { t, locale } = useTranslation()
  const { user } = useAuth()
  const [unit, setUnit] = useState<LearnUnit | null>(null)
  const [lessons, setLessons] = useState<LearnLesson[]>([])
  const [progress, setProgress] = useState<Record<string, UserProgress>>({})
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()

      const [unitRes, lessonsRes] = await Promise.all([
        supabase.from('learn_units').select('*').eq('id', unitId).single(),
        supabase.from('learn_lessons').select('*').eq('unit_id', unitId).order('order_index'),
      ])

      setUnit(unitRes.data)
      setLessons(lessonsRes.data || [])

      if (user && lessonsRes.data) {
        const { data: prog } = await supabase
          .from('user_progress')
          .select('*')
          .eq('user_id', user.id)
          .in('lesson_id', lessonsRes.data.map((l) => l.id))

        const map: Record<string, UserProgress> = {}
        prog?.forEach((p) => { map[p.lesson_id] = p })
        setProgress(map)
      }

      setLoading(false)
    }
    fetch()
  }, [unitId, user])

  const getTitle = (item: { title_uz: string; title_ru: string; title_ko: string }) => {
    if (locale === 'ru') return item.title_ru
    if (locale === 'ko') return item.title_ko
    return item.title_uz
  }

  if (loading) {
    return (
      <div>
        <TopHeader title={t('learn.lessons')} showBack />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  return (
    <div>
      <TopHeader title={unit ? getTitle(unit) : t('learn.lessons')} showBack />

      <div className="p-4 space-y-2">
        {lessons.map((lesson) => {
          const p = progress[lesson.id]
          const completed = p?.status === 'completed'
          const Icon = typeIcons[lesson.type]

          return (
            <Link key={lesson.id} href={`/learn/${unitId}/${lesson.id}`}>
              <Card className={`transition-shadow hover:shadow-md ${completed ? 'border-green-200 bg-green-50/50' : ''}`}>
                <CardContent className="flex items-center gap-4 p-4">
                  <div className={`rounded-xl p-2.5 ${completed ? 'bg-green-100 text-green-600' : 'bg-muted text-muted-foreground'}`}>
                    {completed ? <Check className="h-5 w-5" /> : <Icon className="h-5 w-5" />}
                  </div>
                  <div className="flex-1 min-w-0">
                    <div className="flex items-center gap-2">
                      <h3 className="font-medium truncate">{getTitle(lesson)}</h3>
                      {lesson.is_premium && (
                        <Lock className="h-3.5 w-3.5 text-muted-foreground shrink-0" />
                      )}
                    </div>
                    <div className="flex items-center gap-2 mt-1">
                      <Badge variant="outline" className="text-xs">
                        {t(`learn.${lesson.type}`)}
                      </Badge>
                      <span className="text-xs text-muted-foreground">
                        +{lesson.xp_reward} {t('learn.xp')}
                      </span>
                    </div>
                  </div>
                  {completed && p.score !== null && (
                    <span className="text-sm font-semibold text-green-600">{p.score}%</span>
                  )}
                </CardContent>
              </Card>
            </Link>
          )
        })}
      </div>
    </div>
  )
}
