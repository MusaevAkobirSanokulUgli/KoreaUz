'use client'

import { useState, useCallback } from 'react'
import { useRouter } from 'next/navigation'
import { Trophy, ArrowLeft } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { FlashCard } from './FlashCard'
import { MultipleChoice } from './MultipleChoice'
import { useTranslation } from '@/lib/i18n/provider'
import { createClient } from '@/lib/supabase/client'
import type { LearnLesson } from '@/types/database.types'

type Stage = 'intro' | 'study' | 'quiz' | 'results'

interface LessonPlayerProps {
  lesson: LearnLesson
  userId?: string
}

export function LessonPlayer({ lesson, userId }: LessonPlayerProps) {
  const [stage, setStage] = useState<Stage>('intro')
  const [vocabIndex, setVocabIndex] = useState(0)
  const [quizIndex, setQuizIndex] = useState(0)
  const [correctAnswers, setCorrectAnswers] = useState(0)
  const [saving, setSaving] = useState(false)
  const { t } = useTranslation()
  const router = useRouter()

  const vocab = lesson.content.vocabulary || []
  const quiz = lesson.content.quiz || []
  const grammar = lesson.content.grammar

  const totalQuestions = quiz.length
  const score = totalQuestions > 0 ? Math.round((correctAnswers / totalQuestions) * 100) : 100
  const xpEarned = Math.round((score / 100) * lesson.xp_reward)

  const saveProgress = useCallback(async () => {
    if (!userId) return
    setSaving(true)
    const supabase = createClient()
    await supabase.from('user_progress').upsert({
      user_id: userId,
      lesson_id: lesson.id,
      status: 'completed',
      score,
      attempts: 1,
      xp_earned: xpEarned,
      completed_at: new Date().toISOString(),
    }, { onConflict: 'user_id,lesson_id' })
    setSaving(false)
  }, [userId, lesson.id, score, xpEarned])

  function handleVocabNext() {
    if (vocabIndex < vocab.length - 1) {
      setVocabIndex(vocabIndex + 1)
    } else if (quiz.length > 0) {
      setStage('quiz')
    } else {
      saveProgress()
      setStage('results')
    }
  }

  function handleQuizAnswer(correct: boolean) {
    if (correct) setCorrectAnswers((c) => c + 1)
    if (quizIndex < quiz.length - 1) {
      setQuizIndex(quizIndex + 1)
    } else {
      saveProgress()
      setStage('results')
    }
  }

  if (stage === 'intro') {
    return (
      <div className="flex flex-col items-center justify-center min-h-[60vh] gap-6 px-4">
        <div className="text-center">
          <div className="mx-auto mb-4 h-16 w-16 rounded-2xl bg-primary/10 flex items-center justify-center">
            <span className="text-2xl">
              {lesson.type === 'vocabulary' ? '📚' : lesson.type === 'grammar' ? '📝' : '✅'}
            </span>
          </div>
          <h2 className="text-xl font-bold mb-2">{lesson.title_uz}</h2>
          <p className="text-sm text-muted-foreground">
            {vocab.length > 0 && `${vocab.length} ${t('learn.vocabulary')}`}
            {vocab.length > 0 && quiz.length > 0 && ' + '}
            {quiz.length > 0 && `${quiz.length} ${t('learn.quiz')}`}
          </p>
          <p className="text-xs text-muted-foreground mt-1">+{lesson.xp_reward} {t('learn.xp')}</p>
        </div>
        <Button
          size="lg"
          className="rounded-full px-8"
          onClick={() => {
            if (grammar) setStage('study')
            else if (vocab.length > 0) setStage('study')
            else if (quiz.length > 0) setStage('quiz')
          }}
        >
          {t('learn.start')}
        </Button>
      </div>
    )
  }

  if (stage === 'study') {
    if (grammar && vocabIndex === 0 && vocab.length === 0) {
      return (
        <div className="px-4 space-y-4 max-w-md mx-auto">
          <Card>
            <CardContent className="p-6 space-y-4">
              <h3 className="text-lg font-bold">{grammar.title_uz}</h3>
              <p className="text-sm text-muted-foreground whitespace-pre-wrap">{grammar.explanation_uz}</p>
              <div className="space-y-2 mt-4">
                {grammar.examples.map((ex, i) => (
                  <div key={i} className="rounded-lg bg-muted p-3">
                    <p className="font-medium">{ex.korean}</p>
                    <p className="text-sm text-muted-foreground">{ex.uzbek}</p>
                  </div>
                ))}
              </div>
            </CardContent>
          </Card>
          <Button
            className="w-full"
            onClick={() => {
              if (quiz.length > 0) setStage('quiz')
              else {
                saveProgress()
                setStage('results')
              }
            }}
          >
            {quiz.length > 0 ? t('learn.next') : t('learn.finish')}
          </Button>
        </div>
      )
    }

    return (
      <div className="px-4 max-w-md mx-auto">
        <FlashCard
          item={vocab[vocabIndex]}
          onNext={handleVocabNext}
          currentIndex={vocabIndex}
          total={vocab.length}
        />
      </div>
    )
  }

  if (stage === 'quiz') {
    return (
      <div className="px-4 max-w-md mx-auto">
        <MultipleChoice
          question={quiz[quizIndex]}
          onAnswer={handleQuizAnswer}
          currentIndex={quizIndex}
          total={quiz.length}
        />
      </div>
    )
  }

  // Results
  return (
    <div className="flex flex-col items-center justify-center min-h-[60vh] gap-6 px-4">
      <div className="text-center">
        <div className="mx-auto mb-4 h-20 w-20 rounded-full bg-[var(--uzbek-gold)]/20 flex items-center justify-center">
          <Trophy className="h-10 w-10 text-[var(--uzbek-gold)]" />
        </div>
        <h2 className="text-2xl font-bold mb-2">{t('learn.lessonComplete')}</h2>
        {totalQuestions > 0 && (
          <p className="text-lg text-muted-foreground">
            {t('learn.score')}: {score}%
          </p>
        )}
        <p className="text-primary font-semibold mt-2">
          {t('learn.xpEarned', { xp: String(xpEarned) })}
        </p>
      </div>
      <div className="flex gap-3">
        <Button
          variant="outline"
          onClick={() => {
            setStage('intro')
            setVocabIndex(0)
            setQuizIndex(0)
            setCorrectAnswers(0)
          }}
        >
          {t('learn.tryAgain')}
        </Button>
        <Button onClick={() => router.back()}>
          <ArrowLeft className="h-4 w-4 mr-2" />
          {t('learn.backToLessons')}
        </Button>
      </div>
      {saving && <p className="text-xs text-muted-foreground">{t('common.loading')}</p>}
    </div>
  )
}
