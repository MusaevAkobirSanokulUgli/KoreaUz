'use client'

import { useState } from 'react'
import { useRouter } from 'next/navigation'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { PostCategory } from '@/types/database.types'

const categoryOptions: { value: PostCategory; labelKey: string }[] = [
  { value: 'general', labelKey: 'community.general' },
  { value: 'jobs', labelKey: 'community.jobs' },
  { value: 'housing', labelKey: 'community.housing' },
  { value: 'eps_topik', labelKey: 'community.epsTips' },
]

export default function NewPostPage() {
  const { t } = useTranslation()
  const { user } = useAuth()
  const router = useRouter()
  const [title, setTitle] = useState('')
  const [body, setBody] = useState('')
  const [category, setCategory] = useState<PostCategory>('general')
  const [submitting, setSubmitting] = useState(false)
  const [error, setError] = useState('')

  async function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    if (!user) return
    setSubmitting(true)
    setError('')

    const supabase = createClient()
    const { data, error: err } = await supabase
      .from('posts')
      .insert({
        author_id: user.id,
        category,
        title: title.trim(),
        body: body.trim(),
      })
      .select('id')
      .single()

    if (err) {
      setError(err.message)
      setSubmitting(false)
    } else {
      router.push(`/community/${data.id}`)
    }
  }

  return (
    <div>
      <TopHeader title={t('community.newPost')} showBack showLanguage={false} />
      <div className="p-4 max-w-md mx-auto">
        <form onSubmit={handleSubmit} className="space-y-4">
          <div className="space-y-2">
            <Label>{t('community.postTitle')}</Label>
            <Input
              value={title}
              onChange={(e) => setTitle(e.target.value)}
              required
              maxLength={200}
            />
          </div>

          <div className="space-y-2">
            <Label>Category</Label>
            <Select value={category} onValueChange={(v) => setCategory(v as PostCategory)}>
              <SelectTrigger>
                <SelectValue />
              </SelectTrigger>
              <SelectContent>
                {categoryOptions.map((opt) => (
                  <SelectItem key={opt.value} value={opt.value}>
                    {t(opt.labelKey)}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
          </div>

          <div className="space-y-2">
            <Label>{t('community.postBody')}</Label>
            <Textarea
              value={body}
              onChange={(e) => setBody(e.target.value)}
              required
              rows={8}
              className="resize-none"
            />
          </div>

          {error && <p className="text-sm text-destructive">{error}</p>}

          <Button
            type="submit"
            className="w-full bg-[var(--korean-red)] hover:bg-[var(--korean-red)]/90 text-white"
            disabled={submitting || !title.trim() || !body.trim()}
          >
            {submitting ? t('common.loading') : t('community.publish')}
          </Button>
        </form>
      </div>
    </div>
  )
}
