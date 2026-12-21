import React, { useState, useEffect } from 'react';
import { Link, useLocation, useNavigate } from 'react-router';
import { Building2, ChevronLeft, ChevronRight } from 'lucide-react';
import PropertySearchFilters from '../components/properties/PropertySearchFilters';
import PropertyCard from '../components/properties/PropertyCard';
import { availableFirst } from '../lib/propertyStatus';
import FadeInSection from '../components/ui/FadeInSection';
import LoadingSpinner from '../components/ui/LoadingSpinner';
import { useProperties } from '../hooks/useProperties';
import { Property, SearchFilters } from '../types';
import Seo from '../seo/Seo';
import { SITE_URL } from '../seo/siteUrl';
import { staticPageMeta } from '../seo/meta';

const PAGE_SIZE = 12;

/** Números de página a mostrar, con '…' cuando hay muchas: 1 … 4 5 6 … 10 */
function pageList(current: number, total: number): (number | '…')[] {
  if (total <= 7) return Array.from({ length: total }, (_, i) => i + 1);
  const pages: (number | '…')[] = [1];
  const start = Math.max(2, current - 1);
  const end = Math.min(total - 1, current + 1);
  if (start > 2) pages.push('…');
  for (let i = start; i <= end; i++) pages.push(i);
  if (end < total - 1) pages.push('…');
  pages.push(total);
  return pages;
}

const PropertiesPage: React.FC = () => {
  const location = useLocation();
  const navigate = useNavigate();
  const resultsRef = React.useRef<HTMLDivElement>(null);
  const { properties, loading, error } = useProperties();
  const [filteredProperties, setFilteredProperties] = useState<Property[]>([]);
  const [sortBy, setSortBy] = useState('recent');
  const [isInitializing, setIsInitializing] = useState(true);
  const [activeFilters, setActiveFilters] = useState<SearchFilters>({
    operacion: '',
    tipo: '',
    precio_min: null,
    precio_max: null,
    recamaras: null,
    banos: null,
    estacionamientos: null,
    ubicacion: '',
    metros_construccion_min: null,
    metros_construccion_max: null,
    amueblado: null,
  });

  useEffect(() => {
    // Scroll to top when component mounts
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }, []);

  // Initialize filters from URL and apply them immediately
  useEffect(() => {
    const urlParams = new URLSearchParams(location.search);
    console.log('PropertiesPage - URL search params:', location.search);
    
    const filtersFromUrl: SearchFilters = {
      operacion: urlParams.get('operacion') || '',
      tipo: urlParams.get('tipo') || '',
      precio_min: urlParams.get('precio_min') ? Number(urlParams.get('precio_min')) : null,
      precio_max: urlParams.get('precio_max') ? Number(urlParams.get('precio_max')) : null,
      recamaras: urlParams.get('recamaras') ? Number(urlParams.get('recamaras')) : null,
      banos: urlParams.get('banos') ? Number(urlParams.get('banos')) : null,
      estacionamientos: null,
      ubicacion: urlParams.get('ubicacion') || '',
      metros_construccion_min: null,
      metros_construccion_max: null,
      amueblado: null,
    };
    
    const hasFilters = Object.values(filtersFromUrl).some(value => value !== '' && value !== null);
    console.log('PropertiesPage - Filters from URL:', filtersFromUrl);
    console.log('PropertiesPage - Has filters:', hasFilters);
    
    setActiveFilters(filtersFromUrl);
    
    // Apply filters when properties are available
    if (properties.length > 0) {
      if (hasFilters) {
        console.log('Applying URL filters to properties:', filtersFromUrl);
        applyFilters(filtersFromUrl);
      } else {
        console.log('No URL filters, showing all properties');
        setFilteredProperties(applySorting(properties, sortBy));
      }
      setIsInitializing(false);
    }
  }, [location.search, properties]);

  const applyFilters = (filters: SearchFilters) => {
    console.log('Applying filters:', filters);
    console.log('Total properties to filter:', properties.length);
    
    setActiveFilters(filters);
    
    let filtered = [...properties];
    
    // Apply filters
    if (filters.operacion) {
      filtered = filtered.filter(property => property.operacion === filters.operacion);
    }
    
    if (filters.tipo) {
      filtered = filtered.filter(property => property.tipo === filters.tipo);
    }
    
    if (filters.precio_min) {
      filtered = filtered.filter(property => property.precio >= filters.precio_min!);
    }
    
    if (filters.precio_max) {
      filtered = filtered.filter(property => property.precio <= filters.precio_max!);
    }
    
    if (filters.recamaras) {
      filtered = filtered.filter(property => property.recamaras >= filters.recamaras!);
    }
    
    if (filters.banos) {
      filtered = filtered.filter(property => property.banos >= filters.banos!);
    }
    
    if (filters.estacionamientos) {
      filtered = filtered.filter(property => property.estacionamientos >= filters.estacionamientos!);
    }

    if (filters.metros_construccion_min) {
      filtered = filtered.filter(property => property.metros_construccion >= filters.metros_construccion_min!);
    }

    if (filters.metros_construccion_max) {
      filtered = filtered.filter(property => property.metros_construccion <= filters.metros_construccion_max!);
    }

    if (filters.amueblado !== null) {
      filtered = filtered.filter(property => property.amueblado === filters.amueblado);
    }
    
    if (filters.ubicacion) {
      const searchTerm = filters.ubicacion.toLowerCase();
      filtered = filtered.filter(property => 
        property.direccion.toLowerCase().includes(searchTerm) ||
        property.colonia.toLowerCase().includes(searchTerm) ||
        property.ciudad.toLowerCase().includes(searchTerm) ||
        property.estado.toLowerCase().includes(searchTerm)
      );
    }
    
    // Apply sorting after filtering
    const sorted = applySorting(filtered, sortBy);
    setFilteredProperties(sorted);
    setIsInitializing(false);
  };

  // Las vendidas o rentadas siempre van al final.
  const applySorting = (propertiesToSort: Property[], sortOption: string): Property[] =>
    availableFirst(sortProperties(propertiesToSort, sortOption));

  const sortProperties = (propertiesToSort: Property[], sortOption: string): Property[] => {
    const sorted = [...propertiesToSort];
    
    switch (sortOption) {
      case 'recent':
        return sorted.sort((a, b) => new Date(b.fecha_creacion).getTime() - new Date(a.fecha_creacion).getTime());
      
      case 'price_asc':
        return sorted.sort((a, b) => a.precio - b.precio);
      
      case 'price_desc':
        return sorted.sort((a, b) => b.precio - a.precio);
      
      case 'area_asc':
        return sorted.sort((a, b) => a.metros_construccion - b.metros_construccion);
      
      case 'area_desc':
        return sorted.sort((a, b) => b.metros_construccion - a.metros_construccion);
      
      case 'title_asc':
        return sorted.sort((a, b) => a.titulo.localeCompare(b.titulo, 'es'));
      
      case 'title_desc':
        return sorted.sort((a, b) => b.titulo.localeCompare(a.titulo, 'es'));
      
      default:
        return sorted;
    }
  };

  const handleSortChange = (newSortBy: string) => {
    console.log('Changing sort to:', newSortBy);
    setSortBy(newSortBy);
    
    // Apply sorting to current filtered properties immediately
    const sorted = applySorting([...filteredProperties], newSortBy);
    setFilteredProperties(sorted);
    goToPage(1, false);
  };

  // Página actual desde la dirección (?pagina=2), para que funcionen "atrás" y los enlaces.
  const totalPages = Math.max(1, Math.ceil(filteredProperties.length / PAGE_SIZE));
  const requestedPage = Number(new URLSearchParams(location.search).get('pagina')) || 1;
  const currentPage = Math.min(Math.max(1, Math.floor(requestedPage)), totalPages);
  const pageStart = (currentPage - 1) * PAGE_SIZE;
  const pagedProperties = filteredProperties.slice(pageStart, pageStart + PAGE_SIZE);

  const pageHref = (page: number) => {
    const params = new URLSearchParams(location.search);
    if (page <= 1) params.delete('pagina');
    else params.set('pagina', String(page));
    const qs = params.toString();
    return `${location.pathname}${qs ? `?${qs}` : ''}`;
  };

  function goToPage(page: number, scroll = true) {
    const href = pageHref(page);
    if (href !== `${location.pathname}${location.search}`) navigate(href);
    if (scroll) scrollToResults();
  }

  function scrollToResults() {
    const top = (resultsRef.current?.getBoundingClientRect().top ?? 0) + window.scrollY - 100;
    window.scrollTo({ top: Math.max(0, top), behavior: 'smooth' });
  }

  if (loading || isInitializing) {
    return (
      <div className="pt-20">
        <div className="bg-primary-800 text-white py-12">
          <div className="container-custom">
            <FadeInSection>
              <div className="flex items-center mb-4">
                <Building2 className="h-8 w-8 text-secondary-400 mr-3" />
                <h1 className="text-white">Propiedades</h1>
              </div>
              <p className="text-white/80 max-w-3xl">
                Encuentra la propiedad perfecta para ti entre nuestra selección de casas, departamentos, locales y terrenos disponibles.
              </p>
            </FadeInSection>
          </div>
        </div>
        <div className="container-custom py-16 text-center">
          <LoadingSpinner size="lg" className="mx-auto mb-4" />
          <p className="text-neutral-600">
            {loading ? 'Cargando propiedades...' : 'Aplicando filtros...'}
          </p>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="pt-20">
        <div className="bg-primary-800 text-white py-12">
          <div className="container-custom">
            <FadeInSection>
              <div className="flex items-center mb-4">
                <Building2 className="h-8 w-8 text-secondary-400 mr-3" />
                <h1 className="text-white">Propiedades</h1>
              </div>
              <p className="text-white/80 max-w-3xl">
                Encuentra la propiedad perfecta para ti entre nuestra selección de casas, departamentos, locales y terrenos disponibles.
              </p>
            </FadeInSection>
          </div>
        </div>
        <div className="container-custom py-16 text-center">
          <div className="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-sm mb-4">
            <p>Error al cargar las propiedades: {error}</p>
          </div>
          <p className="text-neutral-600">Por favor, intenta recargar la página.</p>
        </div>
      </div>
    );
  }

  return (
    <div className="pt-20">
      <Seo {...staticPageMeta(SITE_URL, '/propiedades')} />
      {/* Page Header */}
      <div className="bg-primary-800 text-white py-12">
        <div className="container-custom">
          <FadeInSection>
            <div className="flex items-center mb-4">
              <Building2 className="h-8 w-8 text-secondary-400 mr-3" />
              <h1 className="text-white">Propiedades</h1>
            </div>
            <p className="text-white/80 max-w-3xl">
              Encuentra la propiedad perfecta para ti entre nuestra selección de casas, departamentos, locales y terrenos disponibles.
            </p>
          </FadeInSection>
        </div>
      </div>

      <div className="container-custom py-8">
        {/* Search Filters */}
        <FadeInSection>
          <PropertySearchFilters onApplyFilters={applyFilters} />
        </FadeInSection>
        
        {/* Results Section */}
        <div className="mb-6">
          <FadeInSection>
            <div className="flex items-center justify-between mb-6">
              <h2 className="text-2xl font-semibold">
                {filteredProperties.length > PAGE_SIZE
                  ? `Mostrando ${pageStart + 1}–${pageStart + pagedProperties.length} de ${filteredProperties.length} propiedades`
                  : `${filteredProperties.length} ${filteredProperties.length === 1 ? 'propiedad encontrada' : 'propiedades encontradas'}`}
              </h2>
              <div>
                <select 
                  className="select-field w-auto"
                  value={sortBy}
                  onChange={(e) => handleSortChange(e.target.value)}
                >
                  <option value="recent">Más recientes</option>
                  <option value="price_asc">Precio: menor a mayor</option>
                  <option value="price_desc">Precio: mayor a menor</option>
                  <option value="area_asc">Área: menor a mayor</option>
                  <option value="area_desc">Área: mayor a menor</option>
                  <option value="title_asc">Título: A-Z</option>
                  <option value="title_desc">Título: Z-A</option>
                </select>
              </div>
            </div>
          </FadeInSection>
          
          {/* Active Filters */}
          {Object.values(activeFilters).some(value => value !== '' && value !== null) && (
            <FadeInSection>
              <div className="flex flex-wrap gap-2 mb-6 bg-neutral-50 p-4 rounded-lg">
                <span className="text-neutral-700 font-medium">Filtros activos:</span>
                
                {activeFilters.operacion && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.operacion === 'venta' ? 'Venta' : 'Renta'}
                  </span>
                )}
                
                {activeFilters.tipo && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.tipo === 'casa' ? 'Casa' : 
                     activeFilters.tipo === 'departamento' ? 'Departamento' : 
                     activeFilters.tipo === 'local' ? 'Local' : 
                     activeFilters.tipo === 'oficina' ? 'Oficina' : 'Terreno'}
                  </span>
                )}
                
                {activeFilters.precio_min && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    Desde ${activeFilters.precio_min.toLocaleString()}
                  </span>
                )}
                
                {activeFilters.precio_max && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    Hasta ${activeFilters.precio_max.toLocaleString()}
                  </span>
                )}
                
                {activeFilters.recamaras && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.recamaras}+ Recámaras
                  </span>
                )}
                
                {activeFilters.banos && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.banos}+ Baños
                  </span>
                )}
                
                {activeFilters.estacionamientos && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.estacionamientos}+ Estacionamientos
                  </span>
                )}

                {activeFilters.amueblado !== null && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    {activeFilters.amueblado ? 'Amueblado' : 'Sin amueblar'}
                  </span>
                )}
                
                {activeFilters.ubicacion && (
                  <span className="px-3 py-1 text-xs font-medium rounded-full bg-primary-100 text-primary-700">
                    Ubicación: {activeFilters.ubicacion}
                  </span>
                )}
              </div>
            </FadeInSection>
          )}
          
          {/* Property Grid */}
          <div ref={resultsRef} />
          {filteredProperties.length > 0 ? (
            <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
              {pagedProperties.map((property, index) => (
                // El desfase solo dentro de cada fila: antes la tarjeta 24 esperaba 2.4 s en aparecer.
                <FadeInSection key={property.id} delay={(index % 3) * 100}>
                  <PropertyCard property={property} priority={currentPage === 1 && index < 3} />
                </FadeInSection>
              ))}
            </div>
          ) : (
            <FadeInSection>
              <div className="text-center py-16">
                <Building2 className="h-16 w-16 text-neutral-300 mx-auto mb-4" />
                <h3 className="text-2xl font-semibold mb-2">No se encontraron propiedades</h3>
                <p className="text-neutral-600 mb-6">
                  No hay propiedades que coincidan con los filtros seleccionados. 
                  Intenta modificar los criterios de búsqueda.
                </p>
                <button
                  onClick={() => applyFilters({
                    operacion: '',
                    tipo: '',
                    precio_min: null,
                    precio_max: null,
                    recamaras: null,
                    banos: null,
                    estacionamientos: null,
                    ubicacion: '',
                    metros_construccion_min: null,
                    metros_construccion_max: null,
                    amueblado: null,
                  })}
                  className="btn btn-primary transform transition-all duration-200 hover:scale-105"
                >
                  Limpiar filtros
                </button>
              </div>
            </FadeInSection>
          )}
          
          {/* Paginación: 12 propiedades por página */}
          {totalPages > 1 && (
            <nav className="flex justify-center items-center gap-1 sm:gap-2 mt-12" aria-label="Paginación de propiedades">
              {currentPage > 1 ? (
                <Link
                  to={pageHref(currentPage - 1)}
                  onClick={scrollToResults}
                  className="flex items-center gap-1 px-3 py-2 rounded-md text-primary-700 hover:bg-primary-50 transition-colors"
                  rel="prev"
                >
                  <ChevronLeft className="h-4 w-4" />
                  <span className="hidden sm:inline">Anterior</span>
                </Link>
              ) : (
                <span className="flex items-center gap-1 px-3 py-2 rounded-md text-neutral-300 cursor-not-allowed" aria-hidden="true">
                  <ChevronLeft className="h-4 w-4" />
                  <span className="hidden sm:inline">Anterior</span>
                </span>
              )}

              {pageList(currentPage, totalPages).map((item, i) =>
                item === '…' ? (
                  <span key={`gap-${i}`} className="px-2 text-neutral-400">…</span>
                ) : item === currentPage ? (
                  <span key={item} aria-current="page" className="min-w-10 px-3 py-2 rounded-md bg-primary-600 text-white text-center font-medium">
                    {item}
                  </span>
                ) : (
                  <Link
                    key={item}
                    to={pageHref(item)}
                    onClick={scrollToResults}
                    aria-label={`Página ${item}`}
                    className="min-w-10 px-3 py-2 rounded-md text-neutral-700 text-center hover:bg-neutral-100 transition-colors"
                  >
                    {item}
                  </Link>
                ),
              )}

              {currentPage < totalPages ? (
                <Link
                  to={pageHref(currentPage + 1)}
                  onClick={scrollToResults}
                  className="flex items-center gap-1 px-3 py-2 rounded-md text-primary-700 hover:bg-primary-50 transition-colors"
                  rel="next"
                >
                  <span className="hidden sm:inline">Siguiente</span>
                  <ChevronRight className="h-4 w-4" />
                </Link>
              ) : (
                <span className="flex items-center gap-1 px-3 py-2 rounded-md text-neutral-300 cursor-not-allowed" aria-hidden="true">
                  <span className="hidden sm:inline">Siguiente</span>
                  <ChevronRight className="h-4 w-4" />
                </span>
              )}
            </nav>
          )}
        </div>
      </div>
    </div>
  );
};

export default PropertiesPage;