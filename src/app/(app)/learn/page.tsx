'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { BookOpen, Trophy, Zap } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { TopHeader } from '@/components/layout/TopHeader'
import { ProgressRing } from '@/components/learn/ProgressRing'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { LearnUnit } from '@/types/database.types'

export default function LearnPage() {
  const { t, locale } = useTranslation()
  const { user, profile } = useAuth()
  const [units, setUnits] = useState<LearnUnit[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetchUnits() {
      const supabase = createClient()
      const { data: unitsData } = await supabase
        .from('learn_units')
        .select('*')
        .order('order_index')

      if (!unitsData) { setLoading(false); return }

      // Get lesson counts and progress per unit
      const enriched = await Promise.all(
        unitsData.map(async (unit) => {
          const { count: lessonCount } = await supabase
            .from('learn_lessons')
            .select('*', { count: 'exact', head: true })
            .eq('unit_id', unit.id)

          let completedCount = 0
          if (user) {
            const { data: progress } = await supabase
              .from('user_progress')
              .select('lesson_id')
              .eq('user_id', user.id)
              .eq('status', 'completed')
              .in('lesson_id',
                (await supabase
                  .from('learn_lessons')
                  .select('id')
                  .eq('unit_id', unit.id)
                ).data?.map((l) => l.id) || []
              )
            completedCount = progress?.length || 0
          }

          return {
            ...unit,
            lesson_count: lessonCount || 0,
            completed_count: completedCount,
          }
        })
      )

      setUnits(enriched)
      setLoading(false)
    }

    fetchUnits()
  }, [user])

  const getTitle = (unit: LearnUnit) => {
    if (locale === 'ru') return unit.title_ru
    if (locale === 'ko') return unit.title_ko
    return unit.title_uz
  }

  return (
    <div>
      <TopHeader title={t('learn.title')} />

      {/* XP Banner */}
      {profile && (
        <div className="mx-4 mt-4 rounded-2xl bg-gradient-to-r from-[var(--korean-red)] to-[var(--korean-red)]/80 p-4 text-white">
          <div className="flex items-center justify-between">
            <div className="flex items-center gap-3">
              <div className="rounded-full bg-white/20 p-2">
                <Zap className="h-5 w-5" />
              </div>
              <div>
                <p className="text-sm opacity-90">{t('learn.xp')}</p>
                <p className="text-2xl font-bold">{profile.total_xp}</p>
              </div>
            </div>
            <Link
              href="/learn/mock-test"
              className="rounded-full bg-white/20 px-4 py-2 text-sm font-medium hover:bg-white/30 transition-colors"
            >
              {t('learn.mockTests')}
            </Link>
          </div>
        </div>
      )}

      {/* Units */}
      <div className="p-4 space-y-3">
        <h2 className="text-lg font-semibold">{t('learn.units')}</h2>

        {loading ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
        ) : (
          units.map((unit) => {
            const progress = unit.lesson_count
              ? Math.round(((unit.completed_count || 0) / unit.lesson_count) * 100)
              : 0

            return (
              <Link key={unit.id} href={`/learn/${unit.id}`}>
                <Card className="hover:shadow-md transition-shadow">
                  <CardContent className="flex items-center gap-4 p-4">
                    <ProgressRing progress={progress} />
                    <div className="flex-1 min-w-0">
                      <div className="flex items-center gap-2 mb-1">
                        <h3 className="font-semibold truncate">{getTitle(unit)}</h3>
                        {unit.is_premium && (
                          <Badge variant="secondary" className="text-xs shrink-0">
                            Premium
                          </Badge>
                        )}
                      </div>
                      <p className="text-sm text-muted-foreground">{unit.description_uz}</p>
                      <p className="text-xs text-muted-foreground mt-1">
                        {unit.completed_count || 0}/{unit.lesson_count} {t('learn.lessons')}
                      </p>
                    </div>
                    <BookOpen className="h-5 w-5 text-muted-foreground shrink-0" />
                  </CardContent>
                </Card>
              </Link>
            )
          })
        )}
      </div>
    </div>
  )
}
