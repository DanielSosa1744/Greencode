import type { Metadata, Viewport } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import { PwaRegister } from "@/components/pwa/PwaRegister";
import "./globals.css";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
});

export const viewport: Viewport = {
  themeColor: "#2E7D32",
  width: "device-width",
  initialScale: 1,
};

function resolveSiteUrl(): string {
  const raw =
    process.env.NEXT_PUBLIC_SITE_URL ||
    process.env.NEXT_PUBLIC_APP_URL ||
    (process.env.VERCEL_PROJECT_PRODUCTION_URL
      ? `https://${process.env.VERCEL_PROJECT_PRODUCTION_URL}`
      : process.env.VERCEL_URL
      ? `https://${process.env.VERCEL_URL}`
      : "http://localhost:3000");

  const trimmed = raw.trim().replace(/\/+$/, "");
  return /^https?:\/\//i.test(trimmed) ? trimmed : `https://${trimmed}`;
}

const siteUrl = resolveSiteUrl();

export const metadata: Metadata = {
  metadataBase: new URL(siteUrl),
  title: "GreenCode — Plataforma SaaS para Viveros",
  description: "Fichas digitales con códigos QR para viveros y tiendas de plantas.",
  manifest: "/manifest.webmanifest",
  appleWebApp: {
    capable: true,
    statusBarStyle: "default",
    title: "GreenCode",
  },
  openGraph: {
    type: "website",
    url: "/",
    locale: "es_AR",
    siteName: "GreenCode",
    title: "GreenCode — Plataforma SaaS para Viveros",
    description: "Fichas digitales con códigos QR, stock y precios para viveros y tiendas de plantas.",
    images: [
      {
        url: "/icons/icon-512.png",
        ...(siteUrl.startsWith("https://")
          ? { secureUrl: `${siteUrl}/icons/icon-512.png` }
          : {}),
        type: "image/png",
        width: 512,
        height: 512,
        alt: "GreenCode",
      },
    ],
  },
  twitter: {
    card: "summary",
    title: "GreenCode — Plataforma SaaS para Viveros",
    description: "Fichas digitales con códigos QR, stock y precios para viveros y tiendas de plantas.",
    images: ["/icons/icon-512.png"],
  },
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html
      lang="es"
      className={`${geistSans.variable} ${geistMono.variable} h-full antialiased`}
    >
      <body className="min-h-full flex flex-col">
        {children}
        <PwaRegister />
      </body>
    </html>
  );
}
