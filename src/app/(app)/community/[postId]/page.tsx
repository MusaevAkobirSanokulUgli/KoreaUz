'use client'

import { useEffect, useState, useCallback, use } from 'react'
import { Badge } from '@/components/ui/badge'
import { Card, CardContent } from '@/components/ui/card'
import { Separator } from '@/components/ui/separator'
import { TopHeader } from '@/components/layout/TopHeader'
import { VoteButton } from '@/components/community/VoteButton'
import { CommentThread } from '@/components/community/CommentThread'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { Post, Comment } from '@/types/database.types'

export default function PostDetailPage({ params }: { params: Promise<{ postId: string }> }) {
  const { postId } = use(params)
  const { t } = useTranslation()
  const { user } = useAuth()
  const [post, setPost] = useState<Post | null>(null)
  const [comments, setComments] = useState<Comment[]>([])
  const [loading, setLoading] = useState(true)

  const fetchData = useCallback(async () => {
    const supabase = createClient()

    const [postRes, commentsRes] = await Promise.all([
      supabase
        .from('posts')
        .select('*, author:profiles!author_id(username, avatar_url)')
        .eq('id', postId)
        .single(),
      supabase
        .from('comments')
        .select('*, author:profiles!author_id(username, avatar_url)')
        .eq('post_id', postId)
        .order('created_at'),
    ])

    setPost(postRes.data)
    setComments(commentsRes.data || [])
    setLoading(false)
  }, [postId])

  useEffect(() => {
    fetchData()
  }, [fetchData])

  if (loading || !post) {
    return (
      <div>
        <TopHeader title={t('community.title')} showBack showLanguage={false} />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  const timeAgo = (date: string) => {
    const seconds = Math.floor((Date.now() - new Date(date).getTime()) / 1000)
    if (seconds < 60) return `${seconds}s`
    const minutes = Math.floor(seconds / 60)
    if (minutes < 60) return `${minutes}m`
    const hours = Math.floor(minutes / 60)
    if (hours < 24) return `${hours}h`
    return `${Math.floor(hours / 24)}d`
  }

  return (
    <div>
      <TopHeader title={post.title} showBack showLanguage={false} />

      <div className="p-4 space-y-4 max-w-md mx-auto">
        <Card>
          <CardContent className="p-4 space-y-3">
            <div className="flex items-center gap-2">
              <Badge variant="outline" className="text-xs">{post.category}</Badge>
              <span className="text-xs text-muted-foreground">
                @{post.author?.username || 'anonim'} · {timeAgo(post.created_at)}
              </span>
            </div>
            <h1 className="text-lg font-bold">{post.title}</h1>
            <p className="text-sm whitespace-pre-wrap">{post.body}</p>
            <div className="pt-2">
              <VoteButton
                type="post"
                targetId={post.id}
                userId={user?.id}
                initialVotes={post.upvotes}
              />
            </div>
          </CardContent>
        </Card>

        <Separator />

        <CommentThread
          comments={comments}
          postId={post.id}
          userId={user?.id}
          onNewComment={fetchData}
        />
      </div>
    </div>
  )
}
