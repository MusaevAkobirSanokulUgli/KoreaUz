'use client'

import { useState } from 'react'
import { Card } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import { Check, X } from 'lucide-react'
import { useTranslation } from '@/lib/i18n/provider'
import type { QuizQuestion } from '@/types/database.types'

interface MultipleChoiceProps {
  question: QuizQuestion
  onAnswer: (correct: boolean) => void
  currentIndex: number
  total: number
}

export function MultipleChoice({ question, onAnswer, currentIndex, total }: MultipleChoiceProps) {
  const [selected, setSelected] = useState<number | null>(null)
  const [answered, setAnswered] = useState(false)
  const { t, locale } = useTranslation()

  const isCorrect = selected === question.correct_index

  function handleSelect(index: number) {
    if (answered) return
    setSelected(index)
    setAnswered(true)
  }

  function handleNext() {
    onAnswer(isCorrect)
    setSelected(null)
    setAnswered(false)
  }

  return (
    <div className="flex flex-col gap-4">
      <p className="text-sm text-muted-foreground text-center">
        {t('learn.question')} {currentIndex + 1} {t('learn.of')} {total}
      </p>

      <Card className="p-6">
        <p className="text-lg font-medium text-center">
          {locale === 'ru' ? question.question_ru : question.question_uz}
        </p>
      </Card>

      <div className="space-y-2">
        {question.options.map((option, index) => (
          <button
            key={index}
            onClick={() => handleSelect(index)}
            disabled={answered}
            className={`w-full rounded-xl border-2 p-4 text-left transition-all ${
              !answered
                ? 'border-border hover:border-primary/50 hover:bg-muted/50'
                : index === question.correct_index
                  ? 'border-green-500 bg-green-50'
                  : index === selected
                    ? 'border-red-500 bg-red-50'
                    : 'border-border opacity-50'
            }`}
          >
            <div className="flex items-center justify-between">
              <span className="font-medium">{option}</span>
              {answered && index === question.correct_index && (
                <Check className="h-5 w-5 text-green-600" />
              )}
              {answered && index === selected && index !== question.correct_index && (
                <X className="h-5 w-5 text-red-600" />
              )}
            </div>
          </button>
        ))}
      </div>

      {answered && (
        <div className={`rounded-xl p-4 text-center ${isCorrect ? 'bg-green-50' : 'bg-red-50'}`}>
          <p className={`font-semibold ${isCorrect ? 'text-green-700' : 'text-red-700'}`}>
            {isCorrect ? t('learn.correct') : t('learn.incorrect')}
          </p>
          {question.explanation_uz && !isCorrect && (
            <p className="text-sm text-muted-foreground mt-1">{question.explanation_uz}</p>
          )}
        </div>
      )}

      {answered && (
        <Button onClick={handleNext} className="w-full">
          {currentIndex < total - 1 ? t('learn.next') : t('learn.finish')}
        </Button>
      )}
    </div>
  )
}
