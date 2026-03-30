'use client'

import { useEffect, useState } from 'react'
import { useRouter } from 'next/navigation'
import { Zap, BookOpen, Globe, Target, LogOut } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select'
import { Separator } from '@/components/ui/separator'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { Language, UserGoal } from '@/types/database.types'

const goalLabels: Record<UserGoal, Record<Language, string>> = {
  eps_topik: { uz: 'EPS-TOPIK ishchi', ru: 'Работник EPS-TOPIK', ko: 'EPS-TOPIK 근로자' },
  university: { uz: 'Universitet talabasi', ru: 'Студент', ko: '대학생' },
  business: { uz: 'Biznes / Sayyoh', ru: 'Бизнес / Турист', ko: '비즈니스 / 관광' },
}

export default function ProfilePage() {
  const { t, locale, setLocale } = useTranslation()
  const { user, profile, loading } = useAuth()
  const router = useRouter()
  const [completedLessons, setCompletedLessons] = useState(0)

  useEffect(() => {
    if (!user) return
    async function fetch() {
      const supabase = createClient()
      const { count } = await supabase
        .from('user_progress')
        .select('*', { count: 'exact', head: true })
        .eq('user_id', user!.id)
        .eq('status', 'completed')
      setCompletedLessons(count || 0)
    }
    fetch()
  }, [user])

  async function handleLogout() {
    const supabase = createClient()
    await supabase.auth.signOut()
    router.push('/')
    router.refresh()
  }

  async function handleGoalChange(goal: UserGoal) {
    if (!user) return
    const supabase = createClient()
    await supabase.from('profiles').update({ goal }).eq('id', user.id)
  }

  async function handleLanguageChange(lang: Language) {
    setLocale(lang)
    if (!user) return
    const supabase = createClient()
    await supabase.from('profiles').update({ language: lang }).eq('id', user.id)
  }

  if (loading) {
    return (
      <div>
        <TopHeader title={t('profile.title')} />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  return (
    <div>
      <TopHeader title={t('profile.title')} showLanguage={false} />

      <div className="p-4 space-y-4 max-w-md mx-auto">
        {/* User info */}
        <Card>
          <CardContent className="p-6 text-center">
            <div className="mx-auto mb-3 h-16 w-16 rounded-full bg-gradient-to-br from-[var(--korean-red)] to-[var(--korean-blue)] flex items-center justify-center">
              <span className="text-2xl text-white font-bold">
                {(profile?.full_name || profile?.username || 'U')[0].toUpperCase()}
              </span>
            </div>
            <h2 className="text-lg font-bold">{profile?.full_name || profile?.username}</h2>
            <p className="text-sm text-muted-foreground">@{profile?.username}</p>
          </CardContent>
        </Card>

        {/* Stats */}
        <div className="grid grid-cols-2 gap-3">
          <Card>
            <CardContent className="p-4 text-center">
              <Zap className="h-5 w-5 mx-auto mb-1 text-[var(--uzbek-gold)]" />
              <p className="text-2xl font-bold">{profile?.total_xp || 0}</p>
              <p className="text-xs text-muted-foreground">{t('profile.totalXp')}</p>
            </CardContent>
          </Card>
          <Card>
            <CardContent className="p-4 text-center">
              <BookOpen className="h-5 w-5 mx-auto mb-1 text-[var(--korean-blue)]" />
              <p className="text-2xl font-bold">{completedLessons}</p>
              <p className="text-xs text-muted-foreground">{t('profile.lessonsCompleted')}</p>
            </CardContent>
          </Card>
        </div>

        {/* Settings */}
        <Card>
          <CardContent className="p-4 space-y-4">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <Globe className="h-4 w-4 text-muted-foreground" />
                <span className="text-sm font-medium">{t('profile.language')}</span>
              </div>
              <Select value={locale} onValueChange={(v) => handleLanguageChange(v as Language)}>
                <SelectTrigger className="w-32">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  <SelectItem value="uz">🇺🇿 O&apos;zbekcha</SelectItem>
                  <SelectItem value="ru">🇷🇺 Русский</SelectItem>
                  <SelectItem value="ko">🇰🇷 한국어</SelectItem>
                </SelectContent>
              </Select>
            </div>

            <Separator />

            <div className="flex items-center justify-between">
              <div className="flex items-center gap-3">
                <Target className="h-4 w-4 text-muted-foreground" />
                <span className="text-sm font-medium">{t('profile.goal')}</span>
              </div>
              <Select
                value={profile?.goal || 'eps_topik'}
                onValueChange={(v) => handleGoalChange(v as UserGoal)}
              >
                <SelectTrigger className="w-40">
                  <SelectValue />
                </SelectTrigger>
                <SelectContent>
                  {(Object.keys(goalLabels) as UserGoal[]).map((goal) => (
                    <SelectItem key={goal} value={goal}>
                      {goalLabels[goal][locale]}
                    </SelectItem>
                  ))}
                </SelectContent>
              </Select>
            </div>
          </CardContent>
        </Card>

        {/* Logout */}
        <Button
          variant="outline"
          className="w-full text-destructive hover:text-destructive"
          onClick={handleLogout}
        >
          <LogOut className="h-4 w-4 mr-2" />
          {t('auth.logout')}
        </Button>
      </div>
    </div>
  )
}
