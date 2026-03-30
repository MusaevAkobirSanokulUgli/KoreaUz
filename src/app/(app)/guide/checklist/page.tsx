'use client'

import { useEffect, useState } from 'react'
import { Check, Circle } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs'
import { TopHeader } from '@/components/layout/TopHeader'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { ChecklistTemplate, UserGoal } from '@/types/database.types'

const goalLabels: Record<UserGoal, string> = {
  eps_topik: 'guide.worker',
  university: 'guide.student',
  business: 'guide.tourist',
}

export default function ChecklistPage() {
  const { t, locale } = useTranslation()
  const { user } = useAuth()
  const [templates, setTemplates] = useState<ChecklistTemplate[]>([])
  const [checkedItems, setCheckedItems] = useState<Record<string, Set<string>>>({})
  const [loading, setLoading] = useState(true)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()
      const { data } = await supabase.from('checklist_templates').select('*')
      setTemplates(data || [])

      // Load saved progress
      if (user && data) {
        const { data: progress } = await supabase
          .from('user_checklist_progress')
          .select('*')
          .eq('user_id', user.id)

        const map: Record<string, Set<string>> = {}
        progress?.forEach((p) => {
          map[p.template_id] = new Set(p.completed_items)
        })
        setCheckedItems(map)
      } else {
        // Load from localStorage for guests
        try {
          const saved = localStorage.getItem('koreauz-checklist')
          if (saved) {
            const parsed = JSON.parse(saved)
            const map: Record<string, Set<string>> = {}
            Object.entries(parsed).forEach(([k, v]) => {
              map[k] = new Set(v as string[])
            })
            setCheckedItems(map)
          }
        } catch {}
      }
      setLoading(false)
    }
    fetch()
  }, [user])

  async function toggleItem(templateId: string, itemId: string) {
    const current = checkedItems[templateId] || new Set()
    const updated = new Set(current)
    if (updated.has(itemId)) {
      updated.delete(itemId)
    } else {
      updated.add(itemId)
    }

    const newState = { ...checkedItems, [templateId]: updated }
    setCheckedItems(newState)

    if (user) {
      const supabase = createClient()
      await supabase.from('user_checklist_progress').upsert({
        user_id: user.id,
        template_id: templateId,
        completed_items: Array.from(updated),
      }, { onConflict: 'user_id,template_id' })
    } else {
      const serializable: Record<string, string[]> = {}
      Object.entries(newState).forEach(([k, v]) => {
        serializable[k] = Array.from(v)
      })
      localStorage.setItem('koreauz-checklist', JSON.stringify(serializable))
    }
  }

  if (loading) {
    return (
      <div>
        <TopHeader title={t('guide.checklist')} showBack />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  return (
    <div>
      <TopHeader title={t('guide.checklist')} showBack />
      <div className="p-4">
        <Tabs defaultValue={templates[0]?.goal || 'eps_topik'}>
          <TabsList className="w-full">
            {templates.map((tmpl) => (
              <TabsTrigger key={tmpl.id} value={tmpl.goal} className="flex-1 text-xs">
                {t(goalLabels[tmpl.goal as UserGoal])}
              </TabsTrigger>
            ))}
          </TabsList>

          {templates.map((tmpl) => {
            const checked = checkedItems[tmpl.id] || new Set()
            const total = tmpl.items.length
            const done = checked.size
            const progress = total > 0 ? Math.round((done / total) * 100) : 0

            return (
              <TabsContent key={tmpl.id} value={tmpl.goal} className="space-y-3 mt-4">
                <div className="flex items-center justify-between mb-2">
                  <h3 className="font-semibold">
                    {locale === 'ru' ? tmpl.title_ru : tmpl.title_uz}
                  </h3>
                  <span className="text-sm text-muted-foreground">{done}/{total} ({progress}%)</span>
                </div>
                <div className="w-full bg-muted rounded-full h-2 mb-4">
                  <div
                    className="bg-[var(--korean-red)] h-2 rounded-full transition-all"
                    style={{ width: `${progress}%` }}
                  />
                </div>

                {tmpl.items.map((item) => {
                  const isChecked = checked.has(item.id)
                  return (
                    <button
                      key={item.id}
                      onClick={() => toggleItem(tmpl.id, item.id)}
                      className={`flex items-center gap-3 w-full rounded-xl border p-4 text-left transition-all ${
                        isChecked
                          ? 'border-green-200 bg-green-50/50'
                          : 'border-border hover:border-primary/30'
                      }`}
                    >
                      {isChecked ? (
                        <div className="rounded-full bg-green-500 p-1 text-white shrink-0">
                          <Check className="h-3.5 w-3.5" />
                        </div>
                      ) : (
                        <Circle className="h-5.5 w-5.5 text-muted-foreground shrink-0" />
                      )}
                      <span className={`text-sm font-medium ${isChecked ? 'line-through text-muted-foreground' : ''}`}>
                        {locale === 'ru' ? item.text_ru : item.text_uz}
                      </span>
                    </button>
                  )
                })}
              </TabsContent>
            )
          })}
        </Tabs>
      </div>
    </div>
  )
}
