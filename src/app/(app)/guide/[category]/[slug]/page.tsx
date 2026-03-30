'use client'

import { useEffect, useState, use } from 'react'
import ReactMarkdown from 'react-markdown'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { GuideArticle } from '@/types/database.types'

export default function ArticlePage({ params }: { params: Promise<{ category: string; slug: string }> }) {
  const { category: categorySlug, slug } = use(params)
  const { t, locale } = useTranslation()
  const [article, setArticle] = useState<GuideArticle | null>(null)
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()

      const { data: cat } = await supabase
        .from('guide_categories')
        .select('id')
        .eq('slug', categorySlug)
        .single()

      if (cat) {
        const { data } = await supabase
          .from('guide_articles')
          .select('*')
          .eq('category_id', cat.id)
          .eq('slug', slug)
          .single()
        setArticle(data)
      }
      setLoading(false)
    }
    fetch()
  }, [categorySlug, slug])

  if (loading || !article) {
    return (
      <div>
        <TopHeader title={t('guide.title')} showBack />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  const title = locale === 'ru' ? article.title_ru : article.title_uz
  const body = locale === 'ru' ? article.body_ru : article.body_uz

  return (
    <div>
      <TopHeader title={title} showBack />
      <article className="p-4 max-w-prose mx-auto">
        <div className="prose prose-sm prose-slate max-w-none">
          <ReactMarkdown>{body}</ReactMarkdown>
        </div>
      </article>
    </div>
  )
}
