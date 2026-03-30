'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import {
  FileText, Plane, Briefcase, Home, HeartPulse,
  Landmark, Phone, Undo2, ClipboardList
} from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { TopHeader } from '@/components/layout/TopHeader'
import { EmergencyContacts } from '@/components/guide/EmergencyContacts'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { GuideCategory } from '@/types/database.types'

const iconMap: Record<string, React.ComponentType<{ className?: string }>> = {
  'file-text': FileText,
  'plane': Plane,
  'briefcase': Briefcase,
  'home': Home,
  'heart-pulse': HeartPulse,
  'landmark': Landmark,
  'phone': Phone,
  'undo-2': Undo2,
}

const colorMap: Record<number, string> = {
  0: 'bg-blue-100 text-blue-600',
  1: 'bg-purple-100 text-purple-600',
  2: 'bg-orange-100 text-orange-600',
  3: 'bg-green-100 text-green-600',
  4: 'bg-red-100 text-red-600',
  5: 'bg-yellow-100 text-yellow-600',
  6: 'bg-rose-100 text-rose-600',
  7: 'bg-teal-100 text-teal-600',
}

export default function GuidePage() {
  const { t, locale } = useTranslation()
  const [categories, setCategories] = useState<GuideCategory[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()
      const { data } = await supabase
        .from('guide_categories')
        .select('*')
        .order('order_index')
      setCategories(data || [])
      setLoading(false)
    }
    fetch()
  }, [])

  const getTitle = (cat: GuideCategory) => {
    if (locale === 'ru') return cat.title_ru
    if (locale === 'ko') return cat.title_ko
    return cat.title_uz
  }

  return (
    <div>
      <TopHeader title={t('guide.title')} />

      <div className="p-4 space-y-4">
        {/* Emergency contacts (always visible at top) */}
        <EmergencyContacts />

        {/* Checklist link */}
        <Link href="/guide/checklist">
          <Card className="border-[var(--uzbek-gold)]/30 bg-[var(--uzbek-gold)]/5 hover:shadow-md transition-shadow">
            <CardContent className="flex items-center gap-4 p-4">
              <div className="rounded-xl bg-[var(--uzbek-gold)]/20 p-3">
                <ClipboardList className="h-5 w-5 text-[var(--uzbek-gold)]" />
              </div>
              <div>
                <h3 className="font-semibold">{t('guide.checklist')}</h3>
                <p className="text-sm text-muted-foreground">{t('guide.checklistDesc')}</p>
              </div>
            </CardContent>
          </Card>
        </Link>

        {/* Categories grid */}
        <h2 className="text-lg font-semibold pt-2">{t('guide.categories')}</h2>

        {loading ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
        ) : (
          <div className="grid grid-cols-2 gap-3">
            {categories.map((cat, i) => {
              const Icon = iconMap[cat.icon] || FileText
              return (
                <Link key={cat.id} href={`/guide/${cat.slug}`}>
                  <Card className="hover:shadow-md transition-shadow h-full">
                    <CardContent className="flex flex-col items-center gap-3 p-4 text-center">
                      <div className={`rounded-xl p-3 ${colorMap[i] || colorMap[0]}`}>
                        <Icon className="h-6 w-6" />
                      </div>
                      <h3 className="font-medium text-sm">{getTitle(cat)}</h3>
                    </CardContent>
                  </Card>
                </Link>
              )
            })}
          </div>
        )}
      </div>
    </div>
  )
}
