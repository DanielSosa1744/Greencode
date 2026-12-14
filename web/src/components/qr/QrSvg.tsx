'use client';

import { useEffect, useState } from 'react';
import QRCode from 'qrcode';

interface QrSvgProps {
  value: string;
  size?: number;
  className?: string;
  margin?: number;
  darkColor?: string;
  errorCorrectionLevel?: 'L' | 'M' | 'Q' | 'H';
}

export function QrSvg({
  value,
  size = 180,
  className = '',
  margin = 1,
  darkColor = '#1B3B1E',
  errorCorrectionLevel = 'M',
}: QrSvgProps) {
  const [svgMarkup, setSvgMarkup] = useState<string>('');

  useEffect(() => {
    let active = true;
    QRCode.toString(value, {
      type: 'svg',
      width: size,
      margin,
      errorCorrectionLevel,
      color: { dark: darkColor, light: '#FFFFFF' },
    })
      .then((svg) => {
        if (active) setSvgMarkup(svg);
      })
      .catch(() => {
        if (active) setSvgMarkup('');
      });

    return () => {
      active = false;
    };
  }, [value, size, margin, darkColor, errorCorrectionLevel]);

  if (!svgMarkup) {
    return (
      <div
        style={{ maxWidth: size }}
        className={`mx-auto aspect-square w-full animate-pulse rounded-xl bg-neutral-100 ${className}`}
      />
    );
  }

  return (
    <div
      className={`mx-auto flex aspect-square w-full items-center justify-center [&>svg]:block [&>svg]:h-full [&>svg]:w-full ${className}`}
      style={{ maxWidth: size }}
      dangerouslySetInnerHTML={{ __html: svgMarkup }}
    />
  );
}
