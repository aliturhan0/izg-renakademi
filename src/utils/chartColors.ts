const BASE_PALETTE = [
  { h: 239, s: 84, l: 55 },  // indigo
  { h: 189, s: 94, l: 43 },  // cyan
  { h: 158, s: 64, l: 52 },  // emerald
  { h: 38,  s: 92, l: 50 },  // amber
  { h: 357, s: 83, l: 57 },  // red
  { h: 263, s: 70, l: 55 },  // violet
  { h: 199, s: 89, l: 48 },  // sky
  { h: 142, s: 76, l: 36 },  // green
  { h: 32,  s: 95, l: 44 },  // orange
  { h: 335, s: 82, l: 54 },  // rose
  { h: 210, s: 79, l: 45 },  // blue
  { h: 60,  s: 91, l: 50 },  // yellow-green
];

const HSL_STEP = 360 / 200;
const SAT_RANGE = [70, 85];
const LIGHT_RANGE = [42, 58];

function stringToSeed(str: string): number {
  let hash = 0;
  for (let i = 0; i < str.length; i++) {
    hash = ((hash << 5) - hash) + str.charCodeAt(i);
    hash |= 0;
  }
  return Math.abs(hash);
}

function hslToHex(h: number, s: number, l: number): string {
  const a = s / 100;
  const b = l / 100;
  const c = a * (1 - Math.abs(2 * b - 1));
  const x = c * (1 - Math.abs((h / 60) % 2 - 1));
  const m = b - c / 2;
  let r = 0, g = 0, bl = 0;
  if (h < 60) { r = c; g = x; bl = 0; }
  else if (h < 120) { r = x; g = c; bl = 0; }
  else if (h < 180) { r = 0; g = c; bl = x; }
  else if (h < 240) { r = 0; g = x; bl = c; }
  else if (h < 300) { r = x; g = 0; bl = c; }
  else { r = c; g = 0; bl = x; }
  const toHex = (v: number) => Math.round((v + m) * 255).toString(16).padStart(2, '0');
  return `#${toHex(r)}${toHex(g)}${toHex(bl)}`;
}

export function getColorForKey(key: string): string {
  const seed = stringToSeed(key);
  const baseIdx = seed % BASE_PALETTE.length;
  const base = BASE_PALETTE[baseIdx];
  const variant = Math.floor(seed / BASE_PALETTE.length);
  const h = (base.h + variant * HSL_STEP) % 360;
  const s = SAT_RANGE[0] + (seed % (SAT_RANGE[1] - SAT_RANGE[0] + 1));
  const l = LIGHT_RANGE[0] + ((seed * 7) % (LIGHT_RANGE[1] - LIGHT_RANGE[0] + 1));
  return hslToHex(h, s, l);
}

export function getColorScale(key: string, count: number): string[] {
  const baseColor = getColorForKey(key);
  const hsl = hexToHsl(baseColor);
  const colors: string[] = [];
  for (let i = 0; i < count; i++) {
    const l = Math.max(25, Math.min(85, hsl.l + (i - count / 2) * 8));
    const s = Math.max(50, Math.min(95, hsl.s - i * 3));
    colors.push(hslToHex(hsl.h, s, l));
  }
  return colors;
}

function hexToHsl(hex: string): { h: number; s: number; l: number } {
  const r = parseInt(hex.slice(1, 3), 16) / 255;
  const g = parseInt(hex.slice(3, 5), 16) / 255;
  const b = parseInt(hex.slice(5, 7), 16) / 255;
  const max = Math.max(r, g, b);
  const min = Math.min(r, g, b);
  let h = 0, s = 0, l = (max + min) / 2;
  if (max !== min) {
    const d = max - min;
    s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
    switch (max) {
      case r: h = (g - b) / d + (g < b ? 6 : 0); break;
      case g: h = (b - r) / d + 2; break;
      case b: h = (r - g) / d + 4; break;
    }
    h *= 60;
  }
  return { h, s: s * 100, l: l * 100 };
}

export function getChartColor(key: string, idx: number): string {
  return getColorScale(key, 20)[idx % 20];
}

export function getCompanyColor(companyId: string): string {
  return getColorForKey(`company:${companyId}`);
}

export function getInventoryColor(inventoryId: string): string {
  return getColorForKey(`inventory:${inventoryId}`);
}

export function getScaleColor(scaleId: string, scaleIndex: number): string {
  return getChartColor(`scale:${scaleId}`, scaleIndex);
}