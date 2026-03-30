'use client'

import { useEffect, useState, useCallback } from 'react'
import Link from 'next/link'
import { Plus } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Tabs, TabsList, TabsTrigger } from '@/components/ui/tabs'
import { TopHeader } from '@/components/layout/TopHeader'
import { PostCard } from '@/components/community/PostCard'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { Post, PostCategory } from '@/types/database.types'

const categories: (PostCategory | 'all')[] = ['all', 'jobs', 'housing', 'eps_topik', 'general']

const categoryKeys: Record<string, string> = {
  all: 'community.all',
  jobs: 'community.jobs',
  housing: 'community.housing',
  eps_topik: 'community.epsTips',
  general: 'community.general',
}

export default function CommunityPage() {
  const { t } = useTranslation()
  const [posts, setPosts] = useState<Post[]>([])
  const [category, setCategory] = useState<PostCategory | 'all'>('all')
  const [loading, setLoading] = useState(true)

  const fetchPosts = useCallback(async () => {
    const supabase = createClient()
    let query = supabase
      .from('posts')
      .select('*, author:profiles!author_id(username, avatar_url)')
      .order('created_at', { ascending: false })
      .limit(50)

    if (category !== 'all') {
      query = query.eq('category', category)
    }

    const { data } = await query
    setPosts(data || [])
    setLoading(false)
  }, [category])

  useEffect(() => {
    setLoading(true)
    fetchPosts()
  }, [fetchPosts])

  return (
    <div>
      <TopHeader title={t('community.title')} />

      <div className="p-4">
        {/* Category tabs */}
        <div className="overflow-x-auto no-scrollbar -mx-4 px-4 mb-4">
          <Tabs value={category} onValueChange={(v) => setCategory(v as PostCategory | 'all')}>
            <TabsList className="w-max">
              {categories.map((cat) => (
                <TabsTrigger key={cat} value={cat} className="text-xs px-3">
                  {t(categoryKeys[cat])}
                </TabsTrigger>
              ))}
            </TabsList>
          </Tabs>
        </div>

        {/* Posts */}
        <div className="space-y-3">
          {loading ? (
            <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
          ) : posts.length === 0 ? (
            <div className="text-center py-12 text-muted-foreground">{t('common.noResults')}</div>
          ) : (
            posts.map((post) => <PostCard key={post.id} post={post} />)
          )}
        </div>
      </div>

      {/* FAB */}
      <Link
        href="/community/new"
        className="fixed bottom-20 right-4 z-40"
      >
        <Button
          size="lg"
          className="rounded-full h-14 w-14 shadow-lg bg-[var(--korean-red)] hover:bg-[var(--korean-red)]/90 text-white"
        >
          <Plus className="h-6 w-6" />
        </Button>
      </Link>
    </div>
  )
}
