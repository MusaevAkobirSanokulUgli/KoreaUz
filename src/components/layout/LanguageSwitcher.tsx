'use client'

import { useTranslation } from '@/lib/i18n/provider'
import { locales, localeFlags, localeNames } from '@/lib/i18n/config'
import type { Language } from '@/types/database.types'

export function LanguageSwitcher() {
  const { locale, setLocale } = useTranslation()

  return (
    <div className="flex items-center gap-1 rounded-full bg-muted p-1">
      {locales.map((l: Language) => (
        <button
          key={l}
          onClick={() => setLocale(l)}
          className={`rounded-full px-2 py-1 text-xs font-medium transition-all ${
            locale === l
              ? 'bg-card text-foreground shadow-sm'
              : 'text-muted-foreground hover:text-foreground'
          }`}
          title={localeNames[l]}
        >
          {localeFlags[l]}
        </button>
      ))}
    </div>
  )
}
