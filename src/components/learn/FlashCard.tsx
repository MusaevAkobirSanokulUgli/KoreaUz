'use client'

import { useState } from 'react'
import { Card } from '@/components/ui/card'
import { useTranslation } from '@/lib/i18n/provider'
import type { VocabItem } from '@/types/database.types'

interface FlashCardProps {
  item: VocabItem
  onNext: () => void
  currentIndex: number
  total: number
}

export function FlashCard({ item, onNext, currentIndex, total }: FlashCardProps) {
  const [flipped, setFlipped] = useState(false)
  const { t, locale } = useTranslation()

  return (
    <div className="flex flex-col items-center gap-4">
      <p className="text-sm text-muted-foreground">
        {currentIndex + 1} / {total}
      </p>

      <div
        className="w-full max-w-sm cursor-pointer perspective-1000"
        onClick={() => setFlipped(!flipped)}
      >
        <div className={`relative transition-transform duration-500 transform-style-3d ${flipped ? 'rotate-y-180' : ''}`}>
          {/* Front */}
          <Card className={`p-8 text-center min-h-[200px] flex flex-col items-center justify-center backface-hidden ${flipped ? 'invisible' : ''}`}>
            <p className="text-3xl font-bold mb-2">{item.korean}</p>
            <p className="text-lg text-muted-foreground">{item.romanization}</p>
            <p className="text-xs text-muted-foreground mt-4">{t('learn.tapToFlip')}</p>
          </Card>

          {/* Back */}
          <Card className={`p-8 text-center min-h-[200px] flex flex-col items-center justify-center absolute inset-0 backface-hidden rotate-y-180 ${!flipped ? 'invisible' : ''}`}>
            <p className="text-2xl font-bold mb-2">
              {locale === 'ru' ? item.russian : item.uzbek}
            </p>
            <div className="mt-4 space-y-1 text-sm text-muted-foreground">
              <p>{item.example_kr}</p>
              <p>{item.example_uz}</p>
            </div>
          </Card>
        </div>
      </div>

      <button
        onClick={() => {
          setFlipped(false)
          onNext()
        }}
        className="mt-4 rounded-full bg-primary px-8 py-3 text-sm font-medium text-primary-foreground hover:bg-primary/90 transition-colors"
      >
        {currentIndex < total - 1 ? t('learn.next') : t('learn.finish')}
      </button>
    </div>
  )
}
