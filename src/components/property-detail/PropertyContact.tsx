import React from 'react';
import { MessageCircle, Share2 } from 'lucide-react';

interface PropertyContactProps {
  propertyTitle: string;
  propertyId: string;
  /** "Vendido" o "Rentado" si la propiedad ya no está disponible. */
  closed?: 'Vendido' | 'Rentado' | null;
}

const PropertyContact: React.FC<PropertyContactProps> = ({ propertyTitle, propertyId, closed = null }) => {
  const handleContactClick = () => {
    const message = encodeURIComponent(
      closed
        ? `Hola, vi la propiedad "${propertyTitle}" (ID: ${propertyId}), que ya fue ${closed === 'Vendido' ? 'vendida' : 'rentada'}. Busco algo similar, ¿me pueden ayudar?`
        : `Hola, estoy interesado en la propiedad "${propertyTitle}" (ID: ${propertyId}). ¿Podría obtener más información?`
    );
    window.open(`https://wa.me/525544488414?text=${message}`, '_blank');
  };

  const handleShareClick = () => {
    const shareUrl = `${window.location.origin}/propiedades/${propertyId}`;
    const shareMessage = encodeURIComponent(
      `¡Mira esta propiedad! "${propertyTitle}": ${shareUrl}`
    );
    window.open(`https://wa.me/?text=${shareMessage}`, '_blank');
  };

  return (
    <div className="bg-white rounded-lg shadow-md p-6 mb-8">
      <h3 className="text-xl font-semibold mb-4">{closed ? '¿Buscas algo similar?' : '¿Te interesa esta propiedad?'}</h3>
      <p className="text-neutral-600 mb-6">
        {closed
          ? 'Cuéntanos qué buscas y nuestros asesores te mostrarán opciones parecidas disponibles.'
          : 'Nuestros asesores inmobiliarios están listos para atenderte y resolver todas tus dudas sobre esta propiedad.'}
      </p>
      
      <div className="flex flex-col sm:flex-row gap-4">
        <button 
          onClick={handleContactClick}
          className="btn btn-primary flex-1"
        >
          <MessageCircle className="h-5 w-5 mr-2" />
          Contactar por WhatsApp
        </button>
        
        <button 
          onClick={handleShareClick}
          className="btn btn-outline flex-1"
        >
          <Share2 className="h-5 w-5 mr-2" />
          Compartir propiedad
        </button>
      </div>
    </div>
  );
};

export default PropertyContact;