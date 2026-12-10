import { customAlphabet } from 'nanoid';

// Alfabeto sin caracteres ambiguos (0/O, 1/l/I) para códigos cortos de QR
const generateCode = customAlphabet('23456789abcdefghjkmnpqrstuvwxyz', 6);

export function createShortCode(): string {
  return generateCode();
}

export function slugify(text: string): string {
  return text
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .toLowerCase()
    .trim()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

export function getPublicPlantUrl(shortCode: string, instanceToken?: string): string {
  const base =
    process.env.NEXT_PUBLIC_APP_URL?.replace(/\/$/, '') ||
    'http://localhost:3000';
  const url = `${base}/q/${shortCode}`;
  return instanceToken ? `${url}?i=${encodeURIComponent(instanceToken)}` : url;
}
