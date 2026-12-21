import React, { useEffect, useMemo, useRef, useState } from 'react';
import { Link } from 'react-router';
import { ChevronRight } from 'lucide-react';
import PropertyCard from '../properties/PropertyCard';
import FadeInSection from '../ui/FadeInSection';
import LoadingSpinner from '../ui/LoadingSpinner';
import { useProperties } from '../../hooks/useProperties';
import type { Property } from '../../types';
import { cardImage } from '../../lib/images';

const INTERVAL_MS = 6000; // tiempo que se muestra cada grupo
const STAGGER_MS = 260; // separación entre el cambio de una tarjeta y la siguiente
const REVEAL_MS = 1400; // duración de la revelación (igual que .nh-reveal)
const MAX_ITEMS = 12;

/** Tarjetas visibles según el ancho: 3 escritorio, 2 tablet, 1 celular. */
function usePerPage() {
  const get = () => {
    if (typeof window === 'undefined') return 3;
    if (window.matchMedia('(min-width: 1024px)').matches) return 3;
    if (window.matchMedia('(min-width: 768px)').matches) return 2;
    return 1;
  };
  const [perPage, setPerPage] = useState(get);
  useEffect(() => {
    const queries = ['(min-width: 1024px)', '(min-width: 768px)'].map((q) => window.matchMedia(q));
    const update = () => setPerPage(get());
    queries.forEach((q) => q.addEventListener('change', update));
    return () => queries.forEach((q) => q.removeEventListener('change', update));
  }, []);
  return perPage;
}

function usePrefersReducedMotion() {
  const [reduced, setReduced] = useState(
    () => typeof window !== 'undefined' && window.matchMedia('(prefers-reduced-motion: reduce)').matches,
  );
  useEffect(() => {
    const mq = window.matchMedia('(prefers-reduced-motion: reduce)');
    const update = () => setReduced(mq.matches);
    mq.addEventListener('change', update);
    return () => mq.removeEventListener('change', update);
  }, []);
  return reduced;
}

function shuffle<T>(arr: T[]): T[] {
  const a = [...arr];
  for (let i = a.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [a[i], a[j]] = [a[j], a[i]];
  }
  return a;
}

/** Descarga y decodifica las fotos antes de mostrarlas (máximo 4 s). */
function preload(props: Property[]): Promise<void> {
  const loads = props.map((p) => {
    const src = cardImage(p.imagenes?.[0]);
    if (!src) return Promise.resolve();
    const img = new Image();
    img.src = src;
    return img.decode().catch(() => undefined);
  });
  const timeout = new Promise<void>((resolve) => window.setTimeout(resolve, 4000));
  return Promise.race([Promise.all(loads).then(() => undefined), timeout]);
}

type Slot = { current: Property; previous: Property | null; version: number };

/** Elige al azar propiedades que no estén en pantalla (si alcanzan). */
function pickNext(items: Property[], onScreen: Property[], count: number): Property[] {
  const shown = new Set(onScreen.map((p) => p.id));
  const fresh = shuffle(items.filter((p) => !shown.has(p.id)));
  if (fresh.length >= count) return fresh.slice(0, count);
  return [...fresh, ...shuffle(items.filter((p) => shown.has(p.id)))].slice(0, count);
}

const FeaturedProperties: React.FC = () => {
  const { properties, loading } = useProperties();
  const perPage = usePerPage();
  const reducedMotion = usePrefersReducedMotion();

  // Primero las destacadas y después el resto (más recientes primero).
  const items = useMemo(() => {
    const available = properties.filter((p) => p.disponible !== false);
    return [...available.filter((p) => p.destacado), ...available.filter((p) => !p.destacado)].slice(0, MAX_ITEMS);
  }, [properties]);

  const count = Math.min(perPage, items.length);
  const canRotate = items.length > count && !reducedMotion;

  const [slots, setSlots] = useState<Slot[]>([]);
  const [hovered, setHovered] = useState(false);
  const [inView, setInView] = useState(false);
  const [tabVisible, setTabVisible] = useState(true);
  const regionRef = useRef<HTMLDivElement>(null);
  const timers = useRef<number[]>([]);
  const upcoming = useRef<Property[]>([]);

  // Arranque: las primeras (destacadas) en orden.
  useEffect(() => {
    setSlots(items.slice(0, count).map((p) => ({ current: p, previous: null, version: 0 })));
  }, [items, count]);

  useEffect(() => {
    const el = regionRef.current;
    if (!el) return;
    const io = new IntersectionObserver(([entry]) => setInView(entry.isIntersecting), { threshold: 0.2 });
    io.observe(el);
    const onVis = () => setTabVisible(document.visibilityState === 'visible');
    document.addEventListener('visibilitychange', onVis);
    return () => {
      io.disconnect();
      document.removeEventListener('visibilitychange', onVis);
    };
  }, [items.length]);

  useEffect(() => () => timers.current.forEach((t) => window.clearTimeout(t)), []);

  // Prepara (y precarga) el siguiente grupo mientras se muestra el actual.
  useEffect(() => {
    if (!canRotate || !slots.length) return;
    upcoming.current = pickNext(items, slots.map((s) => s.current), slots.length);
    void preload(upcoming.current);
    // Solo cuando cambia el contenido en pantalla.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [canRotate, items, slots.map((s) => s.current.id).join()]);

  const paused = hovered || !inView || !tabVisible;

  // Cambio automático: cada tarjeta se reemplaza en orden aleatorio, una tras otra.
  useEffect(() => {
    if (!canRotate || paused || !slots.length) return;
    let cancelled = false;
    const tick = window.setTimeout(async () => {
      const next = upcoming.current.length === slots.length
        ? upcoming.current
        : pickNext(items, slots.map((s) => s.current), slots.length);
      await preload(next);
      if (cancelled) return;
      shuffle(slots.map((_, i) => i)).forEach((slotIndex, order) => {
        const t = window.setTimeout(() => {
          setSlots((prev) =>
            prev.map((s, i) =>
              i === slotIndex ? { current: next[slotIndex], previous: s.current, version: s.version + 1 } : s,
            ),
          );
          const clear = window.setTimeout(() => {
            setSlots((prev) => prev.map((s, i) => (i === slotIndex ? { ...s, previous: null } : s)));
          }, REVEAL_MS + 80);
          timers.current.push(clear);
        }, order * STAGGER_MS);
        timers.current.push(t);
      });
    }, INTERVAL_MS);
    return () => {
      cancelled = true;
      window.clearTimeout(tick);
    };
    // Reinicia el ciclo cuando termina un cambio completo.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [canRotate, paused, slots.map((s) => s.version).join(), items]);

  if (loading) {
    return (
      <section className="section bg-white">
        <div className="container-custom">
          <div className="text-center py-16">
            <LoadingSpinner size="lg" className="mx-auto mb-4" />
            <p className="text-neutral-600">Cargando propiedades destacadas...</p>
          </div>
        </div>
      </section>
    );
  }

  return (
    <section className="section bg-white">
      <div className="container-custom">
        <FadeInSection>
          <div className="flex flex-col md:flex-row justify-between items-start md:items-center mb-10">
            <div>
              <h2 className="mb-2">Propiedades destacadas</h2>
              <p className="text-neutral-600 max-w-2xl">
                Descubre nuestras propiedades más exclusivas seleccionadas por nuestros expertos inmobiliarios.
              </p>
            </div>
            <Link
              to="/propiedades"
              className="mt-4 md:mt-0 flex items-center text-primary-600 font-medium hover:text-primary-700 transition-all duration-200 hover:translate-x-1"
            >
              Ver todas las propiedades
              <ChevronRight className="h-5 w-5 ml-1" />
            </Link>
          </div>
        </FadeInSection>

        <FadeInSection>
          <div
            ref={regionRef}
            aria-label="Propiedades destacadas"
            className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8"
            onMouseEnter={() => setHovered(true)}
            onMouseLeave={() => setHovered(false)}
          >
            {slots.map((slot, i) => (
              // Ambas tarjetas ocupan la misma celda para que el cambio sea un fundido cruzado sin saltos.
              <div key={i} className="grid grid-cols-1 min-w-0 h-full [&>*]:col-start-1 [&>*]:row-start-1 [&>*]:min-w-0">
                {slot.previous && (
                  <div key={`old-${slot.version}`} className="property-card h-full pointer-events-none nh-leaving" aria-hidden="true" inert>
                    <PropertyCard property={slot.previous} eagerImage />
                  </div>
                )}
                <div
                  key={`card-${slot.version}`}
                  className={`property-card h-full relative ${slot.version > 0 ? 'nh-reveal' : ''}`}
                >
                  <PropertyCard property={slot.current} eagerImage={slot.version > 0} />
                </div>
              </div>
            ))}
          </div>
        </FadeInSection>
      </div>
    </section>
  );
};

export default FeaturedProperties;
