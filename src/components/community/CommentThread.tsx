'use client'

import { useState } from 'react'
import { MessageCircle } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Textarea } from '@/components/ui/textarea'
import { VoteButton } from './VoteButton'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { Comment } from '@/types/database.types'

interface CommentThreadProps {
  comments: Comment[]
  postId: string
  userId?: string
  onNewComment: () => void
}

function CommentItem({
  comment,
  postId,
  userId,
  depth,
  onReply,
}: {
  comment: Comment
  postId: string
  userId?: string
  depth: number
  onReply: (parentId: string) => void
}) {
  const { t } = useTranslation()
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
    <div className={`${depth > 0 ? 'ml-6 border-l-2 border-muted pl-3' : ''}`}>
      <div className="py-3">
        <div className="flex items-center gap-2 mb-1">
          <span className="text-xs font-medium">@{comment.author?.username || 'anonim'}</span>
          <span className="text-xs text-muted-foreground">{timeAgo(comment.created_at)}</span>
        </div>
        <p className="text-sm">{comment.body}</p>
        <div className="flex items-center gap-3 mt-2">
          <VoteButton
            type="comment"
            targetId={comment.id}
            userId={userId}
            initialVotes={comment.upvotes}
          />
          {userId && depth < 2 && (
            <button
              onClick={() => onReply(comment.id)}
              className="flex items-center gap-1 text-xs text-muted-foreground hover:text-foreground"
            >
              <MessageCircle className="h-3 w-3" />
              {t('community.reply')}
            </button>
          )}
        </div>
      </div>
      {comment.replies?.map((reply) => (
        <CommentItem
          key={reply.id}
          comment={reply}
          postId={postId}
          userId={userId}
          depth={depth + 1}
          onReply={onReply}
        />
      ))}
    </div>
  )
}

export function CommentThread({ comments, postId, userId, onNewComment }: CommentThreadProps) {
  const { t } = useTranslation()
  const [replyTo, setReplyTo] = useState<string | null>(null)
  const [body, setBody] = useState('')
  const [submitting, setSubmitting] = useState(false)

  async function handleSubmit() {
    if (!body.trim() || !userId) return
    setSubmitting(true)

    const supabase = createClient()
    await supabase.from('comments').insert({
      post_id: postId,
      author_id: userId,
      parent_id: replyTo,
      body: body.trim(),
    })

    setBody('')
    setReplyTo(null)
    setSubmitting(false)
    onNewComment()
  }

  // Build nested tree
  const commentMap = new Map<string, Comment>()
  const topLevel: Comment[] = []

  comments.forEach((c) => {
    commentMap.set(c.id, { ...c, replies: [] })
  })

  commentMap.forEach((c) => {
    if (c.parent_id && commentMap.has(c.parent_id)) {
      commentMap.get(c.parent_id)!.replies!.push(c)
    } else {
      topLevel.push(c)
    }
  })

  return (
    <div className="space-y-1">
      <h3 className="font-semibold text-sm mb-3">
        {t('community.comments')} ({comments.length})
      </h3>

      {topLevel.length === 0 ? (
        <p className="text-sm text-muted-foreground py-4 text-center">{t('community.noComments')}</p>
      ) : (
        <div className="divide-y">
          {topLevel.map((comment) => (
            <CommentItem
              key={comment.id}
              comment={comment}
              postId={postId}
              userId={userId}
              depth={0}
              onReply={(parentId) => setReplyTo(parentId)}
            />
          ))}
        </div>
      )}

      {userId && (
        <div className="pt-4 space-y-2">
          {replyTo && (
            <div className="flex items-center justify-between bg-muted rounded-lg px-3 py-2">
              <span className="text-xs text-muted-foreground">Replying to comment...</span>
              <button
                onClick={() => setReplyTo(null)}
                className="text-xs text-primary hover:underline"
              >
                {t('common.cancel')}
              </button>
            </div>
          )}
          <Textarea
            placeholder={t('community.addComment')}
            value={body}
            onChange={(e) => setBody(e.target.value)}
            rows={3}
            className="resize-none"
          />
          <Button
            size="sm"
            onClick={handleSubmit}
            disabled={submitting || !body.trim()}
          >
            {submitting ? t('common.loading') : t('community.addComment')}
          </Button>
        </div>
      )}
    </div>
  )
}
