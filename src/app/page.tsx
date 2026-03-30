'use client'

import Link from 'next/link'
import { BookOpen, Map, Users } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { useTranslation } from '@/lib/i18n/provider'
import { LanguageSwitcher } from '@/components/layout/LanguageSwitcher'

const features = [
  { icon: BookOpen, titleKey: 'landing.feature1', descKey: 'landing.feature1Desc', color: 'text-[var(--korean-red)]' },
  { icon: Map, titleKey: 'landing.feature2', descKey: 'landing.feature2Desc', color: 'text-[var(--korean-blue)]' },
  { icon: Users, titleKey: 'landing.feature3', descKey: 'landing.feature3Desc', color: 'text-[var(--uzbek-gold)]' },
]

export default function LandingPage() {
  const { t } = useTranslation()

  return (
    <div className="flex min-h-full flex-col">
      {/* Header */}
      <header className="flex items-center justify-between px-4 py-3">
        <div className="flex items-center gap-2">
          <div className="h-8 w-8 rounded-lg bg-[var(--korean-red)] flex items-center justify-center">
            <span className="text-white font-bold text-sm">KU</span>
          </div>
          <span className="font-bold text-lg">{t('app.name')}</span>
        </div>
        <LanguageSwitcher />
      </header>

      {/* Hero */}
      <section className="flex-1 flex flex-col items-center justify-center px-6 py-12 text-center">
        <div className="mb-6 flex items-center gap-3">
          <span className="text-4xl">🇰🇷</span>
          <span className="text-2xl">×</span>
          <span className="text-4xl">🇺🇿</span>
        </div>
        <h1 className="text-3xl font-bold tracking-tight mb-3">
          {t('landing.hero')}
        </h1>
        <p className="text-muted-foreground text-base max-w-sm mb-8">
          {t('landing.heroSub')}
        </p>
        <Link href="/register">
          <Button size="lg" className="rounded-full px-8 bg-[var(--korean-red)] hover:bg-[var(--korean-red)]/90 text-white">
            {t('landing.cta')}
          </Button>
        </Link>
        <Link href="/login" className="mt-3 text-sm text-muted-foreground hover:text-foreground">
          {t('auth.hasAccount')} <span className="text-primary font-medium">{t('auth.login')}</span>
        </Link>
      </section>

      {/* Features */}
      <section className="px-4 pb-12 space-y-3 max-w-md mx-auto w-full">
        {features.map((feature) => (
          <Card key={feature.titleKey} className="border-0 shadow-sm">
            <CardContent className="flex items-start gap-4 p-4">
              <div className={`rounded-xl bg-muted p-3 ${feature.color}`}>
                <feature.icon className="h-6 w-6" />
              </div>
              <div className="flex-1">
                <h3 className="font-semibold mb-1">{t(feature.titleKey)}</h3>
                <p className="text-sm text-muted-foreground">{t(feature.descKey)}</p>
              </div>
            </CardContent>
          </Card>
        ))}
      </section>
    </div>
  )
}
