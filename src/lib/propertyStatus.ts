import type { Property } from '../types';

/** "Vendido" o "Rentado" cuando la propiedad ya no está disponible; null si sigue disponible. */
export function closedLabel(property: Pick<Property, 'disponible' | 'operacion'>): 'Vendido' | 'Rentado' | null {
  if (property.disponible !== false) return null;
  return property.operacion === 'renta' ? 'Rentado' : 'Vendido';
}

/** Primero las disponibles; dentro de cada grupo se respeta el orden recibido. */
export function availableFirst<T extends Pick<Property, 'disponible'>>(list: T[]): T[] {
  return [...list.filter((p) => p.disponible !== false), ...list.filter((p) => p.disponible === false)];
}
