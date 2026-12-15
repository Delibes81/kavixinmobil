import React, { useState } from 'react';
import { Link } from 'react-router';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import Slider from '../../lib/slick';
import 'slick-carousel/slick/slick.css';
import 'slick-carousel/slick/slick-theme.css';
import PropertyCard from '../properties/PropertyCard';
import FadeInSection from '../ui/FadeInSection';
import LoadingSpinner from '../ui/LoadingSpinner';
import { useProperties } from '../../hooks/useProperties';

const FeaturedProperties: React.FC = () => {
  const { properties, loading } = useProperties();
  const [sliderRef, setSliderRef] = useState<Slider | null>(null);

  // Carrusel con todas las propiedades disponibles: primero las destacadas y
  // después el resto, ambas en el orden del hook (más recientes primero).
  const available = properties.filter(p => p.disponible !== false);
  const displayProperties = [
    ...available.filter(p => p.destacado),
    ...available.filter(p => !p.destacado),
  ].slice(0, 12);
  const canRotate = displayProperties.length > 3;

  const settings = {
    dots: true,
    infinite: canRotate,
    speed: 600,
    slidesToShow: 3,
    slidesToScroll: 1,
    autoplay: canRotate,
    autoplaySpeed: 5000,
    pauseOnHover: true,
    responsive: [
      { breakpoint: 1024, settings: { slidesToShow: 2, slidesToScroll: 1, infinite: displayProperties.length > 2, autoplay: displayProperties.length > 2 } },
      { breakpoint: 768, settings: { slidesToShow: 1, slidesToScroll: 1, infinite: displayProperties.length > 1, autoplay: displayProperties.length > 1 } },
    ],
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
              <ChevronRight className="h-5 w-5 ml-1 transition-transform duration-200 group-hover:translate-x-1" />
            </Link>
          </div>
        </FadeInSection>

        <FadeInSection>
          <div className="featured-slider relative -mx-4">
            <Slider ref={setSliderRef} {...settings}>
              {displayProperties.map((property) => (
                <div key={property.id} className="px-4 pt-3 pb-6 h-full">
                  <div className="property-card h-full">
                    <PropertyCard property={property} />
                  </div>
                </div>
              ))}
            </Slider>

            {canRotate && (
              <>
                <button
                  onClick={() => sliderRef?.slickPrev()}
                  className="absolute top-1/2 left-0 -translate-y-1/2 -translate-x-1 z-10 bg-white rounded-full p-2 shadow-md hover:bg-neutral-100 focus:outline-hidden hidden lg:block"
                  aria-label="Propiedad anterior"
                >
                  <ChevronLeft className="h-6 w-6 text-primary-600" />
                </button>
                <button
                  onClick={() => sliderRef?.slickNext()}
                  className="absolute top-1/2 right-0 -translate-y-1/2 translate-x-1 z-10 bg-white rounded-full p-2 shadow-md hover:bg-neutral-100 focus:outline-hidden hidden lg:block"
                  aria-label="Siguiente propiedad"
                >
                  <ChevronRight className="h-6 w-6 text-primary-600" />
                </button>
              </>
            )}
          </div>
        </FadeInSection>
      </div>
    </section>
  );
};

export default FeaturedProperties;