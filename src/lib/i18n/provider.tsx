'use client'

import { createContext, useContext, useState, useCallback, useEffect, type ReactNode } from 'react'
import type { Language } from '@/types/database.types'
import { defaultLocale } from './config'

type Translations = Record<string, string>

interface I18nContextType {
  locale: Language
  setLocale: (locale: Language) => void
  t: (key: string, params?: Record<string, string>) => string
}

const I18nContext = createContext<I18nContextType | null>(null)

const translationCache: Partial<Record<Language, Translations>> = {}

async function loadTranslations(locale: Language): Promise<Translations> {
  if (translationCache[locale]) return translationCache[locale]!
  try {
    const res = await fetch(`/locales/${locale}.json`)
    const data = await res.json()
    translationCache[locale] = data
    return data
  } catch {
    return {}
  }
}

export function I18nProvider({ children }: { children: ReactNode }) {
  const [locale, setLocaleState] = useState<Language>(() => {
    if (typeof window !== 'undefined') {
      return (localStorage.getItem('koreauz-lang') as Language) || defaultLocale
    }
    return defaultLocale
  })
  const [translations, setTranslations] = useState<Translations>({})

  useEffect(() => {
    loadTranslations(locale).then(setTranslations)
  }, [locale])

  const setLocale = useCallback((newLocale: Language) => {
    setLocaleState(newLocale)
    localStorage.setItem('koreauz-lang', newLocale)
  }, [])

  const t = useCallback(
    (key: string, params?: Record<string, string>) => {
      let value = translations[key] || key
      if (params) {
        Object.entries(params).forEach(([k, v]) => {
          value = value.replace(`{{${k}}}`, v)
        })
      }
      return value
    },
    [translations]
  )

  return (
    <I18nContext.Provider value={{ locale, setLocale, t }}>
      {children}
    </I18nContext.Provider>
  )
}

export function useTranslation() {
  const ctx = useContext(I18nContext)
  if (!ctx) throw new Error('useTranslation must be used within I18nProvider')
  return ctx
}
