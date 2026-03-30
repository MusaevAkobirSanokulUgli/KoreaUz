import type { Language } from '@/types/database.types'

export const defaultLocale: Language = 'uz'
export const locales: Language[] = ['uz', 'ru', 'ko']

export const localeNames: Record<Language, string> = {
  uz: "O'zbekcha",
  ru: 'Русский',
  ko: '한국어',
}

export const localeFlags: Record<Language, string> = {
  uz: '🇺🇿',
  ru: '🇷🇺',
  ko: '🇰🇷',
}
