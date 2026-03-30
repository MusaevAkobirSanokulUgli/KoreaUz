'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { BookOpen, Map, Users, User } from 'lucide-react'
import { useTranslation } from '@/lib/i18n/provider'
import { cn } from '@/lib/utils'

const navItems = [
  { href: '/learn', icon: BookOpen, labelKey: 'nav.learn' },
  { href: '/guide', icon: Map, labelKey: 'nav.guide' },
  { href: '/community', icon: Users, labelKey: 'nav.community' },
  { href: '/profile', icon: User, labelKey: 'nav.profile' },
]

export function BottomNav() {
  const pathname = usePathname()
  const { t } = useTranslation()

  return (
    <nav className="fixed bottom-0 left-0 right-0 z-50 border-t bg-card/95 backdrop-blur supports-[backdrop-filter]:bg-card/80">
      <div className="mx-auto flex h-16 max-w-md items-center justify-around px-2">
        {navItems.map((item) => {
          const isActive = pathname.startsWith(item.href)
          return (
            <Link
              key={item.href}
              href={item.href}
              className={cn(
                'flex flex-col items-center gap-1 rounded-lg px-3 py-2 text-xs transition-colors',
                isActive
                  ? 'text-primary font-medium'
                  : 'text-muted-foreground hover:text-foreground'
              )}
            >
              <item.icon className={cn('h-5 w-5', isActive && 'stroke-[2.5]')} />
              <span>{t(item.labelKey)}</span>
            </Link>
          )
        })}
      </div>
    </nav>
  )
}
