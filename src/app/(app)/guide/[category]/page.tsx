'use client'

import { useEffect, useState, use } from 'react'
import Link from 'next/link'
import { FileText, AlertTriangle } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { GuideArticle, GuideCategory } from '@/types/database.types'

export default function CategoryPage({ params }: { params: Promise<{ category: string }> }) {
  const { category: categorySlug } = use(params)
  const { t, locale } = useTranslation()
  const [category, setCategory] = useState<GuideCategory | null>(null)
  const [articles, setArticles] = useState<GuideArticle[]>([])
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()

      const { data: cat } = await supabase
        .from('guide_categories')
        .select('*')
        .eq('slug', categorySlug)
        .single()

      if (cat) {
        setCategory(cat)
        const { data: arts } = await supabase
          .from('guide_articles')
          .select('*')
          .eq('category_id', cat.id)
          .order('order_index')
        setArticles(arts || [])
      }
      setLoading(false)
    }
    fetch()
  }, [categorySlug])

  const getTitle = (item: { title_uz: string; title_ru: string }) => {
    return locale === 'ru' ? item.title_ru : item.title_uz
  }

  const headerTitle = category
    ? (locale === 'ru' ? category.title_ru : locale === 'ko' ? category.title_ko : category.title_uz)
    : t('guide.categories')

  return (
    <div>
      <TopHeader title={headerTitle} showBack />
      <div className="p-4 space-y-3">
        {loading ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
        ) : articles.length === 0 ? (
          <div className="text-center py-12 text-muted-foreground">{t('common.noResults')}</div>
        ) : (
          articles.map((article) => (
            <Link key={article.id} href={`/guide/${categorySlug}/${article.slug}`}>
              <Card className={`hover:shadow-md transition-shadow ${article.is_emergency ? 'border-red-200' : ''}`}>
                <CardContent className="flex items-center gap-4 p-4">
                  <div className={`rounded-xl p-2.5 ${article.is_emergency ? 'bg-red-100 text-red-600' : 'bg-muted text-muted-foreground'}`}>
                    {article.is_emergency ? <AlertTriangle className="h-5 w-5" /> : <FileText className="h-5 w-5" />}
                  </div>
                  <div className="flex-1 min-w-0">
                    <h3 className="font-medium">{getTitle(article)}</h3>
                    {article.is_emergency && (
                      <Badge variant="destructive" className="text-xs mt-1">
                        {t('guide.emergency')}
                      </Badge>
                    )}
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
