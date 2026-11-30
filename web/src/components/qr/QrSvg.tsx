'use client';

import { useEffect, useState } from 'react';
import QRCode from 'qrcode';

interface QrSvgProps {
  value: string;
  size?: number;
  className?: string;
}

export function QrSvg({ value, size = 180, className = '' }: QrSvgProps) {
  const [svgMarkup, setSvgMarkup] = useState<string>('');

  useEffect(() => {
    let active = true;
    QRCode.toString(value, {
      type: 'svg',
      width: size,
      margin: 1,
      color: { dark: '#1B3B1E', light: '#FFFFFF' },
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
  }, [value, size]);

  if (!svgMarkup) {
    return (
      <div
        style={{ width: size, height: size }}
        className={`animate-pulse rounded-xl bg-neutral-100 ${className}`}
      />
    );
  }

  return (
    <div
      className={className}
      style={{ width: size, height: size }}
      dangerouslySetInnerHTML={{ __html: svgMarkup }}
    />
  );
}
