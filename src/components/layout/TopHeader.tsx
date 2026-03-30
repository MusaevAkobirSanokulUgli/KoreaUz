'use client'

import { ChevronLeft } from 'lucide-react'
import { useRouter } from 'next/navigation'
import { LanguageSwitcher } from './LanguageSwitcher'

interface TopHeaderProps {
  title: string
  showBack?: boolean
  showLanguage?: boolean
}

export function TopHeader({ title, showBack = false, showLanguage = true }: TopHeaderProps) {
  const router = useRouter()

  return (
    <header className="sticky top-0 z-40 border-b bg-card/95 backdrop-blur supports-[backdrop-filter]:bg-card/80">
      <div className="mx-auto flex h-14 max-w-md items-center justify-between px-4">
        <div className="flex items-center gap-2">
          {showBack && (
            <button
              onClick={() => router.back()}
              className="rounded-lg p-1 -ml-1 hover:bg-muted transition-colors"
            >
              <ChevronLeft className="h-5 w-5" />
            </button>
          )}
          <h1 className="text-lg font-semibold truncate">{title}</h1>
        </div>
        {showLanguage && <LanguageSwitcher />}
      </div>
    </header>
  )
}
