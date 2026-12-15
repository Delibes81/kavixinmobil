import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Link } from 'react-router';
import { ChevronLeft, ChevronRight, Pause, Play } from 'lucide-react';
import PropertyCard from '../properties/PropertyCard';
import FadeInSection from '../ui/FadeInSection';
import LoadingSpinner from '../ui/LoadingSpinner';
import { useProperties } from '../../hooks/useProperties';

const AUTOPLAY_MS = 7000; // tiempo que se muestra cada grupo de tarjetas
const EXIT_MS = 380; // duración de la salida (debe coincidir con .nh-card-out)
const STAGGER_MS = 110; // desfase entre tarjetas al entrar/salir
const MAX_ITEMS = 12;

/** Tarjetas por página según el ancho: 3 escritorio, 2 tablet, 1 celular. */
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

const FeaturedProperties: React.FC = () => {
  const { properties, loading } = useProperties();
  const perPage = usePerPage();
  const reducedMotion = usePrefersReducedMotion();

  // Primero las destacadas y después el resto (más recientes primero).
  const items = useMemo(() => {
    const available = properties.filter((p) => p.disponible !== false);
    return [...available.filter((p) => p.destacado), ...available.filter((p) => !p.destacado)].slice(0, MAX_ITEMS);
  }, [properties]);

  const pageCount = Math.max(1, Math.ceil(items.length / perPage));
  const canRotate = pageCount > 1;

  const [page, setPage] = useState(0);
  const [leaving, setLeaving] = useState(false);
  const [hovered, setHovered] = useState(false);
  const [focused, setFocused] = useState(false);
  const [userPaused, setUserPaused] = useState(false);
  const [inView, setInView] = useState(false);
  const [tabVisible, setTabVisible] = useState(true);
  const sectionRef = useRef<HTMLDivElement>(null);
  const exitTimer = useRef<number>(undefined);
  const touchStartX = useRef<number | null>(null);

  // Al cambiar el número de tarjetas por página, mantenerse dentro del rango.
  useEffect(() => {
    setPage((p) => (p >= pageCount ? 0 : p));
  }, [pageCount]);

  // Solo rota cuando la sección está en pantalla y la pestaña visible.
  useEffect(() => {
    const el = sectionRef.current;
    if (!el) return;
    const io = new IntersectionObserver(([entry]) => setInView(entry.isIntersecting), { threshold: 0.25 });
    io.observe(el);
    const onVis = () => setTabVisible(document.visibilityState === 'visible');
    document.addEventListener('visibilitychange', onVis);
    return () => {
      io.disconnect();
      document.removeEventListener('visibilitychange', onVis);
    };
  }, [items.length]);

  useEffect(() => () => window.clearTimeout(exitTimer.current), []);

  const goTo = useCallback(
    (target: number) => {
      if (!canRotate || leaving) return;
      const next = ((target % pageCount) + pageCount) % pageCount;
      if (next === page) return;
      if (reducedMotion) {
        setPage(next);
        return;
      }
      setLeaving(true);
      exitTimer.current = window.setTimeout(
        () => {
          setPage(next);
          setLeaving(false);
        },
        EXIT_MS + STAGGER_MS * (perPage - 1),
      );
    },
    [canRotate, leaving, pageCount, page, reducedMotion, perPage],
  );

  const paused = userPaused || hovered || focused || !inView || !tabVisible || reducedMotion;

  // Avance automático.
  useEffect(() => {
    if (!canRotate || paused || leaving) return;
    const t = window.setTimeout(() => goTo(page + 1), AUTOPLAY_MS);
    return () => window.clearTimeout(t);
  }, [canRotate, paused, leaving, page, goTo]);

  // Siempre se llenan las páginas completas (la última toma del principio).
  const visible = useMemo(() => {
    if (!items.length) return [];
    const count = Math.min(perPage, items.length);
    return Array.from({ length: count }, (_, i) => items[(page * perPage + i) % items.length]);
  }, [items, page, perPage]);

  // Precarga las fotos de la siguiente página para que entren sin parpadeo.
  useEffect(() => {
    if (!canRotate) return;
    const nextPage = (page + 1) % pageCount;
    for (let i = 0; i < perPage; i++) {
      const src = items[(nextPage * perPage + i) % items.length]?.imagenes?.[0];
      if (src) new Image().src = src;
    }
  }, [page, pageCount, perPage, items, canRotate]);

  const onTouchStart = (e: React.TouchEvent) => {
    touchStartX.current = e.touches[0].clientX;
  };
  const onTouchEnd = (e: React.TouchEvent) => {
    if (touchStartX.current === null) return;
    const dx = e.changedTouches[0].clientX - touchStartX.current;
    touchStartX.current = null;
    if (Math.abs(dx) > 50) goTo(page + (dx < 0 ? 1 : -1));
  };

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

  const arrowClass =
    'h-11 w-11 flex items-center justify-center rounded-full border border-neutral-200 bg-white text-primary-700 shadow-sm transition-all duration-200 hover:bg-primary-600 hover:text-white hover:border-primary-600 hover:shadow-md focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary-600 disabled:opacity-40 disabled:pointer-events-none';

  return (
    <section className="section bg-white">
      <div className="container-custom">
        <FadeInSection>
          <div className="flex flex-col md:flex-row justify-between items-start md:items-end gap-6 mb-10">
            <div>
              <h2 className="mb-2">Propiedades destacadas</h2>
              <p className="text-neutral-600 max-w-2xl">
                Descubre nuestras propiedades más exclusivas seleccionadas por nuestros expertos inmobiliarios.
              </p>
            </div>
            <div className="flex items-center gap-3">
              {canRotate && (
                <>
                  <button type="button" onClick={() => goTo(page - 1)} className={arrowClass} aria-label="Propiedades anteriores">
                    <ChevronLeft className="h-5 w-5" />
                  </button>
                  <button type="button" onClick={() => goTo(page + 1)} className={arrowClass} aria-label="Siguientes propiedades">
                    <ChevronRight className="h-5 w-5" />
                  </button>
                </>
              )}
              <Link
                to="/propiedades"
                className="ml-2 flex items-center text-primary-600 font-medium hover:text-primary-700 transition-all duration-200 hover:translate-x-1"
              >
                Ver todas
                <ChevronRight className="h-5 w-5 ml-1" />
              </Link>
            </div>
          </div>
        </FadeInSection>

        <FadeInSection>
          <div
            ref={sectionRef}
            role="region"
            aria-roledescription="carrusel"
            aria-label="Propiedades destacadas"
            onMouseEnter={() => setHovered(true)}
            onMouseLeave={() => setHovered(false)}
            onFocus={() => setFocused(true)}
            onBlur={(e) => {
              if (!e.currentTarget.contains(e.relatedTarget as Node)) setFocused(false);
            }}
            onTouchStart={onTouchStart}
            onTouchEnd={onTouchEnd}
          >
            <div
              className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8"
              aria-live={paused ? 'polite' : 'off'}
            >
              {visible.map((property, i) => (
                <div
                  key={`${page}-${property.id}-${i}`}
                  role="group"
                  aria-roledescription="propiedad"
                  aria-label={`${page * perPage + i + 1} de ${items.length}`}
                  className={`property-card h-full ${leaving ? 'nh-card-out' : 'nh-card-in'}`}
                  style={{ animationDelay: `${i * STAGGER_MS}ms` }}
                >
                  <PropertyCard property={property} />
                </div>
              ))}
            </div>

            {canRotate && (
              <div className="mt-10 flex items-center justify-center gap-4">
                <div className="flex items-center gap-2" role="tablist" aria-label="Elegir grupo de propiedades">
                  {Array.from({ length: pageCount }, (_, i) => {
                    const active = i === page;
                    return (
                      <button
                        key={i}
                        type="button"
                        role="tab"
                        aria-selected={active}
                        aria-label={`Grupo ${i + 1} de ${pageCount}`}
                        onClick={() => goTo(i)}
                        className={`relative h-2 rounded-full overflow-hidden transition-all duration-500 ease-out focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-primary-600 ${
                          active ? 'w-12 bg-primary-100' : 'w-2 bg-neutral-300 hover:bg-neutral-400'
                        }`}
                      >
                        {active && (
                          <span
                            key={`${page}-${leaving}`}
                            className="nh-progress absolute inset-0 origin-left rounded-full bg-primary-600"
                            style={{
                              animationDuration: `${AUTOPLAY_MS}ms`,
                              animationPlayState: paused ? 'paused' : 'running',
                            }}
                          />
                        )}
                      </button>
                    );
                  })}
                </div>
                <button
                  type="button"
                  onClick={() => setUserPaused((v) => !v)}
                  className="h-8 w-8 flex items-center justify-center rounded-full text-neutral-500 hover:text-primary-700 hover:bg-neutral-100 transition-colors focus-visible:outline-2 focus-visible:outline-primary-600"
                  aria-label={userPaused ? 'Reanudar rotación' : 'Pausar rotación'}
                >
                  {userPaused ? <Play className="h-4 w-4" /> : <Pause className="h-4 w-4" />}
                </button>
              </div>
            )}
          </div>
        </FadeInSection>
      </div>
    </section>
  );
};

export default FeaturedProperties;
