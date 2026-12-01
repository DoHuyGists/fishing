import type { DayPhaseKey, FishingSceneVariants } from '../types/model/fishingScene';

// Register only assets that exist. Weather codes must match weathers.code.
export const fishingSceneVariants: FishingSceneVariants = {
  '/area/VN/TpHCM': {
    day: { RAIN: 'day_rain.webp' },
    night: { RAIN: 'night_rain.webp' },
  },
  '/area/VN/DaNang': {
    day: { RAIN: 'day_rain.webp' },
    night: { RAIN: 'night_rain.webp' },
  },
};

export function resolveFishingScene(scenePath: string | null | undefined, phase: DayPhaseKey | null, weatherCode?: string | null) {
  if (!scenePath || !phase) return '';
  const path = scenePath.replace(/\/+$/, '');
  const code = weatherCode?.trim().toUpperCase();
  const variant = code ? fishingSceneVariants[path]?.[phase]?.[code] : undefined;
  const extension = path.startsWith('/area/') ? 'webp' : 'png';
  return `${path}/${variant ?? `${phase}.${extension}`}`;
}
