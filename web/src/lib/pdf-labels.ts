import { PDFDocument, rgb, StandardFonts } from 'pdf-lib';
import QRCode from 'qrcode';
import { getPublicPlantUrl } from './short-code';

export interface LabelPlantInput {
  id: string;
  short_code: string;
  name: string;
  scientific_name: string;
  qr_token?: string;
}

export type LabelLayout = '3x4' | '4x6' | '30x40' | 'thermal_60x40';

export async function generateLabelsPdf(
  labels: LabelPlantInput[],
  nurseryName = 'GREENCODE',
  layout: LabelLayout = '3x4'
): Promise<Uint8Array> {
  const pdfDoc = await PDFDocument.create();
  const fontBold = await pdfDoc.embedFont(StandardFonts.HelveticaBold);
  const fontItalic = await pdfDoc.embedFont(StandardFonts.HelveticaOblique);
  const fontRegular = await pdfDoc.embedFont(StandardFonts.Helvetica);

  const green = rgb(0.18, 0.49, 0.196); // #2E7D32
  const dark = rgb(0.2, 0.2, 0.2);
  const muted = rgb(0.45, 0.45, 0.45);
  const borderGray = rgb(0.82, 0.85, 0.82);

  // Cache embedded QR PNGs by plant id + optional unique instance token
  const qrImageCache = new Map<string, Awaited<ReturnType<typeof pdfDoc.embedPng>>>();
  for (const plant of labels) {
    const cacheKey = plant.qr_token ? `${plant.id}:${plant.qr_token}` : plant.id;
    if (!qrImageCache.has(cacheKey)) {
      const url = getPublicPlantUrl(plant.short_code, plant.qr_token);
      const qrDataUrl = await QRCode.toDataURL(url, {
        width: 240,
        margin: 1,
        color: { dark: '#1B3B1E', light: '#FFFFFF' },
      });
      const qrImage = await pdfDoc.embedPng(qrDataUrl);
      qrImageCache.set(cacheKey, qrImage);
    }
  }

  // Modo Impresora Térmica (60mm x 40mm = 170.08pt x 113.39pt)
  if (layout === 'thermal_60x40') {
    const pageW = 170.08;
    const pageH = 113.39;
    const qrSize = 78;

    for (const plant of labels) {
      const page = pdfDoc.addPage([pageW, pageH]);
      const cacheKey = plant.qr_token ? `${plant.id}:${plant.qr_token}` : plant.id;
      const qrImage = qrImageCache.get(cacheKey)!;

      page.drawImage(qrImage, {
        x: 10,
        y: (pageH - qrSize) / 2,
        width: qrSize,
        height: qrSize,
      });

      const textX = 94;
      const brandText = nurseryName.toUpperCase().slice(0, 14);
      page.drawText(brandText, {
        x: textX,
        y: pageH - 22,
        size: 7,
        font: fontBold,
        color: green,
      });

      const title = plant.name.slice(0, 15);
      page.drawText(title, {
        x: textX,
        y: pageH - 42,
        size: 9,
        font: fontBold,
        color: dark,
      });

      const sci = plant.scientific_name.slice(0, 18);
      page.drawText(sci, {
        x: textX,
        y: pageH - 54,
        size: 6.5,
        font: fontItalic,
        color: muted,
      });

      page.drawText('Escanee para', {
        x: textX,
        y: 26,
        size: 6.5,
        font: fontRegular,
        color: green,
      });
      page.drawText('ver cuidados', {
        x: textX,
        y: 17,
        size: 6.5,
        font: fontRegular,
        color: green,
      });
    }

    return pdfDoc.save();
  }

  // Modo Hoja A4: 30x40mm exactos (6x6 = 36 etiquetas por hoja)
  if (layout === '30x40') {
    const pageWidth = 595.28;
    const pageHeight = 841.89;
    const cols = 6;
    const rows = 6;
    const perPage = cols * rows;
    const cardW = 85.04; // 30 mm
    const cardH = 113.39; // 40 mm
    const gapX = 6;
    const gapY = 8;
    const marginX = (pageWidth - cols * cardW - (cols - 1) * gapX) / 2;
    const marginY = (pageHeight - rows * cardH - (rows - 1) * gapY) / 2;

    for (let i = 0; i < labels.length; i += perPage) {
      const page = pdfDoc.addPage([pageWidth, pageHeight]);
      const slice = labels.slice(i, i + perPage);

      for (let idx = 0; idx < slice.length; idx++) {
        const plant = slice[idx];
        const col = idx % cols;
        const row = Math.floor(idx / cols);

        const x = marginX + col * (cardW + gapX);
        const y = pageHeight - marginY - (row + 1) * cardH - row * gapY;

        page.drawRectangle({
          x,
          y,
          width: cardW,
          height: cardH,
          borderColor: borderGray,
          borderWidth: 0.75,
          borderDashArray: [3, 2],
        });

        const brandSize = 5.5;
        const brandText = nurseryName.toUpperCase().slice(0, 14);
        const brandWidth = fontBold.widthOfTextAtSize(brandText, brandSize);
        page.drawText(brandText, {
          x: x + (cardW - brandWidth) / 2,
          y: y + cardH - 11,
          size: brandSize,
          font: fontBold,
          color: green,
        });

        const cacheKey = plant.qr_token ? `${plant.id}:${plant.qr_token}` : plant.id;
        const qrImage = qrImageCache.get(cacheKey)!;
        const qrSize = 54;
        page.drawImage(qrImage, {
          x: x + (cardW - qrSize) / 2,
          y: y + cardH - 14 - qrSize - 2,
          width: qrSize,
          height: qrSize,
        });

        const titleSize = 6.5;
        const title = plant.name.slice(0, 15);
        const titleWidth = fontBold.widthOfTextAtSize(title, titleSize);
        page.drawText(title, {
          x: x + (cardW - titleWidth) / 2,
          y: y + 23,
          size: titleSize,
          font: fontBold,
          color: dark,
        });

        const sciSize = 5;
        const sci = plant.scientific_name.slice(0, 19);
        const sciWidth = fontItalic.widthOfTextAtSize(sci, sciSize);
        page.drawText(sci, {
          x: x + (cardW - sciWidth) / 2,
          y: y + 15,
          size: sciSize,
          font: fontItalic,
          color: muted,
        });

        const ctaSize = 4.8;
        const cta = plant.qr_token
          ? 'Escaneá y conocé su nombre'
          : 'Escanee para ver cuidados';
        const ctaWidth = fontRegular.widthOfTextAtSize(cta, ctaSize);
        page.drawText(cta, {
          x: x + (cardW - ctaWidth) / 2,
          y: y + 6,
          size: ctaSize,
          font: fontRegular,
          color: green,
        });
      }
    }

    return pdfDoc.save();
  }

  // Modo Hoja A4 (3x4 o 4x6)
  const pageWidth = 595.28;
  const pageHeight = 841.89;
  const cols = layout === '4x6' ? 4 : 3;
  const rows = layout === '4x6' ? 6 : 4;
  const perPage = cols * rows;

  const isCompact = layout === '4x6';
  const marginX = isCompact ? 20 : 28;
  const marginY = isCompact ? 20 : 28;
  const gapX = isCompact ? 8 : 12;
  const gapY = isCompact ? 8 : 12;

  const cardW = (pageWidth - marginX * 2 - gapX * (cols - 1)) / cols;
  const cardH = (pageHeight - marginY * 2 - gapY * (rows - 1)) / rows;

  for (let i = 0; i < labels.length; i += perPage) {
    const page = pdfDoc.addPage([pageWidth, pageHeight]);
    const slice = labels.slice(i, i + perPage);

    for (let idx = 0; idx < slice.length; idx++) {
      const plant = slice[idx];
      const col = idx % cols;
      const row = Math.floor(idx / cols);

      const x = marginX + col * (cardW + gapX);
      const y = pageHeight - marginY - (row + 1) * cardH - row * gapY;

      page.drawRectangle({
        x,
        y,
        width: cardW,
        height: cardH,
        borderColor: borderGray,
        borderWidth: 1,
        borderDashArray: [4, 3],
      });

      const brandSize = isCompact ? 7 : 8.5;
      const brandText = nurseryName.toUpperCase().slice(0, isCompact ? 15 : 18);
      const brandWidth = fontBold.widthOfTextAtSize(brandText, brandSize);
      page.drawText(brandText, {
        x: x + (cardW - brandWidth) / 2,
        y: y + cardH - (isCompact ? 14 : 22),
        size: brandSize,
        font: fontBold,
        color: green,
      });

      const cacheKey = plant.qr_token ? `${plant.id}:${plant.qr_token}` : plant.id;
      const qrImage = qrImageCache.get(cacheKey)!;
      const qrSize = isCompact ? Math.min(cardW - 32, 64) : Math.min(cardW - 44, 96);
      page.drawImage(qrImage, {
        x: x + (cardW - qrSize) / 2,
        y: y + cardH - (isCompact ? 18 : 28) - qrSize - 4,
        width: qrSize,
        height: qrSize,
      });

      const titleSize = isCompact ? 8.5 : 10.5;
      const title = plant.name.slice(0, isCompact ? 18 : 22);
      const titleWidth = fontBold.widthOfTextAtSize(title, titleSize);
      page.drawText(title, {
        x: x + (cardW - titleWidth) / 2,
        y: y + (isCompact ? 26 : 40),
        size: titleSize,
        font: fontBold,
        color: dark,
      });

      const sciSize = isCompact ? 6.5 : 7.5;
      const sci = plant.scientific_name.slice(0, isCompact ? 22 : 26);
      const sciWidth = fontItalic.widthOfTextAtSize(sci, sciSize);
      page.drawText(sci, {
        x: x + (cardW - sciWidth) / 2,
        y: y + (isCompact ? 17 : 28),
        size: sciSize,
        font: fontItalic,
        color: muted,
      });

      const ctaSize = isCompact ? 6 : 7.5;
      const cta = plant.qr_token
        ? 'Escaneá y conocé su nombre'
        : 'Escanee para ver cuidados';
      const ctaWidth = fontRegular.widthOfTextAtSize(cta, ctaSize);
      page.drawText(cta, {
        x: x + (cardW - ctaWidth) / 2,
        y: y + (isCompact ? 7 : 12),
        size: ctaSize,
        font: fontRegular,
        color: green,
      });
    }
  }

  return pdfDoc.save();
}
