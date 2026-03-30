'use client'

import { useEffect, useState, useCallback, useRef, use } from 'react'
import { useRouter } from 'next/navigation'
import { Clock, Trophy } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Card, CardContent } from '@/components/ui/card'
import { TopHeader } from '@/components/layout/TopHeader'
import { MultipleChoice } from '@/components/learn/MultipleChoice'
import { useTranslation } from '@/lib/i18n/provider'
import { useAuth } from '@/hooks/useAuth'
import { createClient } from '@/lib/supabase/client'
import type { MockTest } from '@/types/database.types'

export default function MockTestPage({ params }: { params: Promise<{ testId: string }> }) {
  const { testId } = use(params)
  const { t } = useTranslation()
  const { user } = useAuth()
  const router = useRouter()
  const [test, setTest] = useState<MockTest | null>(null)
  const [started, setStarted] = useState(false)
  const [currentQ, setCurrentQ] = useState(0)
  const [correct, setCorrect] = useState(0)
  const [answers, setAnswers] = useState<number[]>([])
  const [finished, setFinished] = useState(false)
  const [timeLeft, setTimeLeft] = useState(0)
  const startTimeRef = useRef<number>(0)
  const timerRef = useRef<ReturnType<typeof setInterval> | null>(null)

  useEffect(() => {
    async function fetch() {
      const supabase = createClient()
      const { data } = await supabase.from('mock_tests').select('*').eq('id', testId).single()
      if (data) {
        setTest(data)
        setTimeLeft(data.time_limit_secs)
      }
    }
    fetch()
  }, [testId])

  useEffect(() => {
    if (!started || finished) return
    timerRef.current = setInterval(() => {
      setTimeLeft((t) => {
        if (t <= 1) {
          if (timerRef.current) clearInterval(timerRef.current)
          setFinished(true)
          return 0
        }
        return t - 1
      })
    }, 1000)
    return () => { if (timerRef.current) clearInterval(timerRef.current) }
  }, [started, finished])

  const saveResult = useCallback(async () => {
    if (!user || !test) return
    const supabase = createClient()
    const timeTaken = test.time_limit_secs - timeLeft
    const score = Math.round((correct / test.questions.length) * 100)
    await supabase.from('test_attempts').insert({
      user_id: user.id,
      test_id: test.id,
      score,
      answers,
      time_taken_secs: timeTaken,
    })
  }, [user, test, correct, answers, timeLeft])

  function handleAnswer(isCorrect: boolean) {
    if (isCorrect) setCorrect((c) => c + 1)
    setAnswers((a) => [...a, isCorrect ? 1 : 0])
    if (test && currentQ < test.questions.length - 1) {
      setCurrentQ((c) => c + 1)
    } else {
      setFinished(true)
      saveResult()
      if (timerRef.current) clearInterval(timerRef.current)
    }
  }

  const formatTime = (secs: number) => {
    const m = Math.floor(secs / 60)
    const s = secs % 60
    return `${m}:${s.toString().padStart(2, '0')}`
  }

  if (!test) {
    return (
      <div>
        <TopHeader title={t('learn.mockTest')} showBack showLanguage={false} />
        <div className="text-center py-12 text-muted-foreground">{t('common.loading')}</div>
      </div>
    )
  }

  if (!started) {
    return (
      <div>
        <TopHeader title={test.title_uz} showBack showLanguage={false} />
        <div className="flex flex-col items-center justify-center min-h-[60vh] gap-6 px-4">
          <div className="text-center">
            <div className="mx-auto mb-4 h-16 w-16 rounded-2xl bg-[var(--korean-blue)]/10 flex items-center justify-center">
              <span className="text-2xl">📝</span>
            </div>
            <h2 className="text-xl font-bold mb-2">{test.title_uz}</h2>
            <p className="text-sm text-muted-foreground">
              {test.questions.length} {t('learn.question')} · {formatTime(test.time_limit_secs)}
            </p>
          </div>
          <Button
            size="lg"
            className="rounded-full px-8"
            onClick={() => {
              setStarted(true)
              startTimeRef.current = Date.now()
            }}
          >
            {t('learn.start')}
          </Button>
        </div>
      </div>
    )
  }

  if (finished) {
    const score = Math.round((correct / test.questions.length) * 100)
    return (
      <div>
        <TopHeader title={t('learn.testComplete')} showBack showLanguage={false} />
        <div className="flex flex-col items-center justify-center min-h-[60vh] gap-6 px-4">
          <div className="text-center">
            <div className="mx-auto mb-4 h-20 w-20 rounded-full bg-[var(--uzbek-gold)]/20 flex items-center justify-center">
              <Trophy className="h-10 w-10 text-[var(--uzbek-gold)]" />
            </div>
            <h2 className="text-2xl font-bold mb-2">{t('learn.testComplete')}</h2>
            <p className="text-3xl font-bold text-primary">{score}%</p>
            <p className="text-muted-foreground mt-2">
              {t('learn.questionsCorrect', { correct: String(correct), total: String(test.questions.length) })}
            </p>
          </div>
          <Button onClick={() => router.push('/learn/mock-test')}>
            {t('learn.backToLessons')}
          </Button>
        </div>
      </div>
    )
  }

  return (
    <div>
      <TopHeader title={test.title_uz} showBack showLanguage={false} />
      {/* Timer */}
      <div className="flex items-center justify-center gap-2 py-3 text-sm">
        <Clock className={`h-4 w-4 ${timeLeft < 60 ? 'text-destructive' : 'text-muted-foreground'}`} />
        <span className={`font-mono font-medium ${timeLeft < 60 ? 'text-destructive' : ''}`}>
          {formatTime(timeLeft)}
        </span>
      </div>
      <div className="px-4 max-w-md mx-auto">
        <MultipleChoice
          question={test.questions[currentQ]}
          onAnswer={handleAnswer}
          currentIndex={currentQ}
          total={test.questions.length}
        />
      </div>
    </div>
  )
}
