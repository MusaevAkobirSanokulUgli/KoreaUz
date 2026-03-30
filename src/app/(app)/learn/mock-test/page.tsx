'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { FileText, Clock } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { MockTest } from '@/types/database.types'

export default function MockTestListPage() {
  const { t, locale } = useTranslation()
  const [tests, setTests] = useState<MockTest[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()
      const { data } = await supabase.from('mock_tests').select('*').order('title_uz')
      setTests(data || [])
      setLoading(false)
    }
    fetch()
  }, [])

  return (
    <div>
      <TopHeader title={t('learn.mockTests')} showBack />
      <div className="p-4 space-y-3">
        {loading ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
        ) : tests.length === 0 ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.noResults')}</div>
        ) : (
          tests.map((test) => (
            <Link key={test.id} href={`/learn/mock-test/${test.id}`}>
              <Card className="hover:shadow-md transition-shadow">
                <CardContent className="flex items-center gap-4 p-4">
                  <div className="rounded-xl bg-[var(--korean-blue)]/10 p-3">
                    <FileText className="h-5 w-5 text-[var(--korean-blue)]" />
                  </div>
                  <div className="flex-1">
                    <h3 className="font-semibold">{locale === 'ru' ? test.title_ru : test.title_uz}</h3>
                    <div className="flex items-center gap-3 mt-1">
                      <Badge variant="outline" className="text-xs">{test.section}</Badge>
                      <span className="flex items-center gap-1 text-xs text-muted-foreground">
                        <Clock className="h-3 w-3" />
                        {Math.round(test.time_limit_secs / 60)} min
                      </span>
                      <span className="text-xs text-muted-foreground">
                        {test.questions.length} {t('learn.question')}
                      </span>
                    </div>
                  </div>
                </CardContent>
              </Card>
            </Link>
          ))
        )}
      </div>
    </div>
  )
}
