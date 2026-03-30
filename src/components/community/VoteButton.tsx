'use client'

import { useState, useCallback } from 'react'
import { ArrowUp, ArrowDown } from 'lucide-react'
import { createClient } from '@/lib/supabase/client'

interface VoteButtonProps {
  type: 'post' | 'comment'
  targetId: string
  userId?: string
  initialVotes: number
  initialUserVote?: 1 | -1 | null
}

export function VoteButton({ type, targetId, userId, initialVotes, initialUserVote }: VoteButtonProps) {
  const [votes, setVotes] = useState(initialVotes)
  const [userVote, setUserVote] = useState<1 | -1 | null>(initialUserVote || null)

  const handleVote = useCallback(async (value: 1 | -1) => {
    if (!userId) return

    const supabase = createClient()
    const table = type === 'post' ? 'post_votes' : 'comment_votes'
    const idField = type === 'post' ? 'post_id' : 'comment_id'

    if (userVote === value) {
      // Remove vote
      await supabase.from(table).delete().match({ user_id: userId, [idField]: targetId })
      setVotes(votes - value)
      setUserVote(null)
    } else {
      // Upsert vote
      const oldVote = userVote || 0
      await supabase.from(table).upsert(
        { user_id: userId, [idField]: targetId, value },
        { onConflict: `user_id,${idField}` }
      )
      setVotes(votes - oldVote + value)
      setUserVote(value)
    }
  }, [userId, type, targetId, votes, userVote])

  return (
    <div className="flex items-center gap-1">
      <button
        onClick={(e) => { e.preventDefault(); handleVote(1) }}
        className={`p-1 rounded transition-colors ${
          userVote === 1 ? 'text-[var(--korean-red)] bg-[var(--korean-red)]/10' : 'text-muted-foreground hover:text-foreground'
        }`}
        disabled={!userId}
      >
        <ArrowUp className="h-4 w-4" />
      </button>
      <span className="text-xs font-medium min-w-[1.5rem] text-center">{votes}</span>
      <button
        onClick={(e) => { e.preventDefault(); handleVote(-1) }}
        className={`p-1 rounded transition-colors ${
          userVote === -1 ? 'text-blue-600 bg-blue-100' : 'text-muted-foreground hover:text-foreground'
        }`}
        disabled={!userId}
      >
        <ArrowDown className="h-4 w-4" />
      </button>
    </div>
  )
}
