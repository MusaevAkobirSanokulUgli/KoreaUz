'use client'

import Link from 'next/link'
import { MessageCircle, ArrowUp } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Badge } from '@/components/ui/badge'
import type { Post } from '@/types/database.types'

const categoryColors: Record<string, string> = {
  jobs: 'bg-blue-100 text-blue-700',
  housing: 'bg-green-100 text-green-700',
  eps_topik: 'bg-purple-100 text-purple-700',
  general: 'bg-gray-100 text-gray-700',
}

function timeAgo(date: string): string {
  const seconds = Math.floor((Date.now() - new Date(date).getTime()) / 1000)
  if (seconds < 60) return `${seconds}s`
  const minutes = Math.floor(seconds / 60)
  if (minutes < 60) return `${minutes}m`
  const hours = Math.floor(minutes / 60)
  if (hours < 24) return `${hours}h`
  const days = Math.floor(hours / 24)
  return `${days}d`
}

export function PostCard({ post }: { post: Post }) {
  return (
    <Link href={`/community/${post.id}`}>
      <Card className="hover:shadow-md transition-shadow">
        <CardContent className="p-4">
          <div className="flex items-start justify-between gap-3">
            <div className="flex-1 min-w-0">
              <div className="flex items-center gap-2 mb-1">
                <Badge className={`text-xs ${categoryColors[post.category] || categoryColors.general}`}>
                  {post.category}
                </Badge>
                <span className="text-xs text-muted-foreground">{timeAgo(post.created_at)}</span>
              </div>
              <h3 className="font-semibold text-sm line-clamp-2">{post.title}</h3>
              <p className="text-xs text-muted-foreground mt-1 line-clamp-2">{post.body}</p>
              <div className="flex items-center gap-3 mt-2">
                <span className="text-xs text-muted-foreground">
                  @{post.author?.username || 'anonim'}
                </span>
              </div>
            </div>
            <div className="flex flex-col items-center gap-2 shrink-0">
              <div className="flex items-center gap-1 text-muted-foreground">
                <ArrowUp className="h-4 w-4" />
                <span className="text-xs font-medium">{post.upvotes}</span>
              </div>
              <div className="flex items-center gap-1 text-muted-foreground">
                <MessageCircle className="h-3.5 w-3.5" />
                <span className="text-xs">{post.comment_count}</span>
              </div>
            </div>
          </div>
        </CardContent>
      </Card>
    </Link>
  )
}
