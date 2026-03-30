'use client'

import { Phone, AlertTriangle } from 'lucide-react'
import { Card, CardContent } from '@/components/ui/card'
import { useTranslation } from '@/lib/i18n/provider'

const emergencyNumbers = [
  { name_uz: 'Politsiya', name_ru: 'Полиция', number: '112', icon: '🚔' },
  { name_uz: "O't o'chirish / Tez yordam", name_ru: 'Пожарная/Скорая', number: '119', icon: '🚑' },
  { name_uz: 'Migrant ishchilar liniyasi', name_ru: 'Линия мигрантов', number: '1345', icon: '📞' },
  { name_uz: "O'zbekiston elchixonasi", name_ru: 'Посольство Узбекистана', number: '+82-2-574-6554', icon: '🇺🇿' },
  { name_uz: 'Mehnat inspeksiyasi', name_ru: 'Трудовая инспекция', number: '1350', icon: '⚖️' },
]

export function EmergencyContacts() {
  const { t, locale } = useTranslation()

  return (
    <Card className="border-red-200 bg-red-50/50">
      <CardContent className="p-4">
        <div className="flex items-center gap-2 mb-3">
          <AlertTriangle className="h-5 w-5 text-red-600" />
          <h3 className="font-semibold text-red-900">{t('guide.emergencyTitle')}</h3>
        </div>
        <div className="space-y-2">
          {emergencyNumbers.map((item) => (
            <a
              key={item.number}
              href={`tel:${item.number}`}
              className="flex items-center justify-between rounded-lg bg-white p-3 hover:bg-red-50 transition-colors"
            >
              <div className="flex items-center gap-3">
                <span className="text-xl">{item.icon}</span>
                <span className="font-medium text-sm">
                  {locale === 'ru' ? item.name_ru : item.name_uz}
                </span>
              </div>
              <div className="flex items-center gap-1 text-red-600">
                <Phone className="h-3.5 w-3.5" />
                <span className="font-mono font-semibold text-sm">{item.number}</span>
              </div>
            </a>
          ))}
        </div>
      </CardContent>
    </Card>
  )
}
