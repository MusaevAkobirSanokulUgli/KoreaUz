import type { Metadata, Viewport } from 'next'
import { Geist } from 'next/font/google'
import { I18nProvider } from '@/lib/i18n/provider'
import { ServiceWorkerRegistrar } from '@/components/layout/ServiceWorkerRegistrar'
import './globals.css'

const geistSans = Geist({
  variable: '--font-sans',
  subsets: ['latin'],
})

export const metadata: Metadata = {
  title: "KoreaUz — O'zbeklar uchun Koreya platformasi",
  description:
    "Koreys tilini o'rganing, migratsiya qo'llanmasidan foydalaning va Koreyada yashovchi o'zbeklar jamoasiga qo'shiling",
  manifest: '/manifest.json',
  appleWebApp: {
    capable: true,
    statusBarStyle: 'default',
    title: 'KoreaUz',
  },
}

export const viewport: Viewport = {
  width: 'device-width',
  initialScale: 1,
  maximumScale: 1,
  userScalable: false,
  themeColor: '#C8001A',
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="uz" className={`${geistSans.variable} h-full antialiased`}>
      <body className="min-h-full flex flex-col bg-background">
        <I18nProvider>
          {children}
          <ServiceWorkerRegistrar />
        </I18nProvider>
      </body>
    </html>
  )
}
