-- Alta de propiedades publicadas en Nocnok (generado el 2026-12-15).
-- Ejecutar en Supabase > SQL Editor. Es idempotente: si una propiedad con el mismo
-- id_interno (código de Nocnok) ya existe, no se vuelve a insertar; solo se actualizan sus fotos.
-- Las fotos están en el Storage propio (bucket property-images, carpeta properties/nocnok/<código>/):
-- full/NN.webp = 1200 px para la galería, thumb/NN.webp = 800 px para tarjetas.

BEGIN;

-- NN-HJP274 · 20,000 MXN Renta · 27 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento de lujo en renta en Los Cedros, Coapa, Coyoacán$nh$, $nh$Se renta hermoso departamento NUEVO y DE LUJO en calle Ronchamp 5, colonia Los Cedros, Coyoacán (casi en esquina con Calz. de las Bombas, entre Av. Canal de Miramontes y Av. Cefatales) cerca de la plaza Galerías Coapa, la Alameda del Sur, el Zoológico de los Coyotes, la SEMAR, la UAM y la estación Las Bombas del metrobús. Edificio junto al nuevo "Tierra Garat" de Las Bombas.

Es de orientación exterior, tiene mucha luz natural, mide 81 m2 habitables, está en 1er piso y se compone de 2 recámaras con clóset (ambas con salida a un pequeño patio privado descubierto), 2 baños completos con ventilación natural (uno dentro de la recámara principal), cocina integral de estilo abierto con excelente ventilación, área de lavado dentro del mismo departamento, área para sala-comedor con balcón, 1 cajón de estacionamiento techado (en hilera compartida) y 1 amplia bodega. Incluye persianas. Renta $20,000 MXN al mes / Mantenimiento aparte: $1,800 MXN al mes.

El edificio tiene en total solo 10 departamentos, se ubica a pocos metros de un parque de áreas verdes y cuenta con elevador, portones eléctricos, cámaras de vigilancia, 2 cisternas (una normal automática y otra para captación de aguas pluviales), gas estacionario con medidores independientes, paneles solares para ahorro de energía asignados a cada departamento y un amplio ROOF GARDEN común con 2 medios baños.

**NO SE ACEPTAN PERROS**. Se pide como requisito acreditar ingresos 3 a 1, presentar un fiador con inmueble sin gravámenes dentro de la Ciudad de México que sirva como garantía, que el fiador igualmente acredite sus ingresos 3 a 1 y pagar 1 depósito (equivalente a 1 mes de renta) junto con el pago de la 1era renta a la firma del contrato de arrendamiento. Renta mínima por 1 año, no es posible menos tiempo.

¡Contáctame para conocerlo! 5544488414.$nh$, 20000, 'renta', 'departamento',
    2, 2, 1,
    81, 0, 0, false, $nh$Ronchamp 5$nh$, $nh$Los Cedros$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04800$nh$, 19.3117561, -99.113172, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/27.webp$nh$]::text[],
    true, false, 'NN-HJP274'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HJP274')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/27.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HJP274' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJP274/full/27.webp$nh$]::text[];

-- NN-HIV657 · 5,000,000 MXN Venta · 20 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Amplio departamento en Ex Ejido San Francisco Culhuacán, Coyoacán$nh$, $nh$Se vende hermoso departamento nuevo de 100 m2 en la colonia Ex-Ejido San Francisco Culhuacán, alcaldía Coyoacán, Ciudad de México, muy cerca del Zoológico de los Coyotes, Azteca Estudios Miramontes, la Secretaría de Marina Armada de México y la plaza comercial Zapamundi.  

El departamento es interior con acabados de lujo ubicado en el 2do piso de un condominio conformado únicamente por 8 departamentos. Tiene 3 recámaras muy bien iluminadas, 2 baños completos con ventilación natural (uno de ellos en la recámara principal), cocina integral abierta, área de lavado interna, área para sala-comedor, 1 balcón, 1 cajón de estacionamiento techado, 1 bodega y acceso a un amplio roof garden de uso compartido con 2 medios baños. 

El edificio se encuentra cerca de un parque de áreas verdes, cuenta con elevador y cisterna automática. Con acceso rápido a vías de comunicación cercanas importantes como Av. Canal de Miramontes, Av. Santa Ana, Calz. Taxqueña, Calz. de la Virgen, Av. H. Escuela Naval Militar y Calz. de Tlalpan. 

Bienvenidos créditos bancarios y de Fovissste. Si no tienes ya uno bancario aprobado, te apoyo a tramitarlo gratis.

¡Contáctame para conocerlos! 5544488414.$nh$, 5000000, 'venta', 'departamento',
    3, 2, 1,
    100, 0, 0, false, $nh$Ejido San Jerónimo 9$nh$, $nh$Ex-Ejido de San Francisco Culhuacán$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04420$nh$, 19.3320883, -99.121413, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/20.webp$nh$]::text[],
    true, false, 'NN-HIV657'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HIV657')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/20.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HIV657' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HIV657/full/20.webp$nh$]::text[];

-- MX25-EQ10031 · 3,800,000 MXN Venta · 20 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamentos nuevos en Pedregal de Santo Domingo, Coyoacán$nh$, $nh$Se venden hermosos departamentos nuevos en Pedregal de Santo Domingo, Coyoacán, Ciudad de México, cerca de Ciudad Universitaria. Edificio de sólo 4 unidades, de las cuales quedan 2 disponibles con estos precios:

DEPARTAMENTOS 201 Y 301.- Se ubican en los niveles 1ro y 2do, tienen 2 recámaras amplias con clósets y muy bien iluminadas, 2 baños completos con ventilación natural, cocina abierta, área de lavado interna bien ventilada, área de estancia-comedor y cada uno 1 cajón de estacionamiento en eleva-autos. Miden 85 m2 de superficie construida. Precio: $3,800,000.

Cuentan con toda su documentación jurídica en orden y se acepta pago con recursos propios o cualquier tipo de crédito excepto Banorte.

Principales avenidas cercanas: Av. Aztecas, Av. Delfín Madrigal, Av. Del Imán, Eje 10 y Calz. de Tlalpan.

¡Contáctame para conocerlos! 5544488414.$nh$, 3800000, 'venta', 'departamento',
    2, 2, 1,
    85, 0, 0, false, $nh$Aile 18$nh$, $nh$Pedregal de Santo Domingo$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04369$nh$, 19.3347768, -99.165392, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/20.webp$nh$]::text[],
    true, false, 'MX25-EQ10031'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10031')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Pet friendly$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/20.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10031' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10031/full/20.webp$nh$]::text[];

-- NN-EQ1000223 · 4,350,000 MXN Venta · 29 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamentos nuevos de lujo en Ciudad Jardín, Coyoacán$nh$, $nh$Se venden hermosos departamentos NUEVOS con acabados DE LUJO sobre Calz. de Tlalpan 2377 en la tranquila y hermosa colonia Ciudad Jardín, alcaldía Coyoacán, Ciudad de México. Precios desde $4,350,000 hasta $5,613,760. 

El edificio es de 10 departamentos (5 exteriores y 5 interiores), cuenta con elevador, cisterna automática, caseta para vigilancia, portón eléctrico y un Roof Garden común. Sólo quedan 3 cajones de estacionamiento a seleccionar libremente, ¡sé de los primeros en comprar para alcanzar el tuyo!

Los departamentos interiores miden 80 m2 y cuentan con 2 recámaras muy bien iluminadas (cada una con su clóset), 1 baño completo con ventilación natural, cocina integral abierta, área de estancia-comedor, área de lavado interior y opción a tener 1 cajón de estacionamiento. 

Los departamentos exteriores miden 84 m2 y cuentan con 2 recámaras muy bien iluminadas (cada una con su clóset), 1 baño completo con ventilación natural, cocina integral abierta, área de estancia-comedor, área de lavado interior, 2 balcones y 1 cajón de estacionamiento a elegir con acceso mediante portón eléctrico. El del 5to piso tiene su propio Roof Garden privado de 80 m2. 

El desarrollo está a sólo unos pasos del Parque Las Bombas  y se localiza sobre Calz. de Tlalpan a la altura entre las estaciones "Ciudad Jardín" y "La Virgen" del tren ligero, conectando de inmediato con vialidades principales como Av. División del Norte, Calz. de La Virgen, Calz. Taxqueña y Av. Canal de Miramontes, entre otras.

Se acepta pago con recursos propios o con crédito (excepto Infonavit). ¡Contáctame para conocerlo! Lic. Karla Grajeda 5544488414.$nh$, 4350000, 'venta', 'departamento',
    2, 1, 1,
    84, 0, 0, false, $nh$Calzada de Tlalpan 2377$nh$, $nh$Ciudad Jardín$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04370$nh$, 19.3329557, -99.1413993, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/29.webp$nh$]::text[],
    true, false, 'NN-EQ1000223'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000223')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/29.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-EQ1000223' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000223/full/29.webp$nh$]::text[];

-- NN-EQ1000170 · 5,200,000 MXN Venta · 19 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Magníficos departamentos nuevos en Los Cedros, Coapa, Coyoacán$nh$, $nh$Se venden hermosos departamentos NUEVOS y DE LUJO en la colonia Los Cedros, Coyoacán (casi sobre Calz. de las Bombas, entre Av. Canal de Miramontes y Av. Cefatales) cerca de la plaza Galerías Coapa, la Alameda del Sur, el Zoológico de los Coyotes, la SEMAR, la UAM y la estación Las Bombas del metrobús.

En el condominio son en total 10 departamentos, de los cuales los 2 disponibles tienen los siguientes precios:

DEPTO 6:  Interior de 80 m2 en 2do piso con 2 recámaras, 2 baños completos, cocina integral, estancia, área de lavado interna, 1 cajón de estacionamiento y 1 bodega. Precio $5,100,000.

DEPTO 7: Exterior de 81 m2 en 3er piso con 2 recámaras, 1 baño completo, terraza privada de 10 m2, cocina integral, estancia, área de lavado interna, 1 cajón de estacionamiento y 1 bodega. Precio $5,200,000.

El edificio se ubica a pocos metros de un parque de áreas verdes y cuenta con elevador, portones eléctricos, cámaras de vigilancia, 2 cisternas (una normal automática y otra para captación de aguas pluviales), gas estacionario, paneles solares para ahorro de energía asignados a cada departamento y un amplio ROOF GARDEN común con 2 medios baños.

La bodega y el cajón de estacionamiento (que está en una hilera compartida solo con 1 cajón adicional) son a elegir libremente.

Ya están listos para entrega y se acepta pago con recursos propios o con crédito bancario o Fovissste.

Contáctame para conocerlos: 5544488414.$nh$, 5200000, 'venta', 'departamento',
    2, 2, 1,
    81, 0, 0, false, $nh$Ronchamp 5$nh$, $nh$Los Cedros$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04800$nh$, 19.31524944, -99.113190742, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/19.webp$nh$]::text[],
    true, false, 'NN-EQ1000170'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000170')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/19.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-EQ1000170' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000170/full/19.webp$nh$]::text[];

-- NN-EQ1000149 · 6,900,000 MXN Venta · 29 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Amplia casa en Zona Escolar Oriente, Gustavo A. Madero$nh$, $nh$¡Excelente oportunidad! Conoce esta espectacular casa en venta en Zona Escolar Oriente, Gustavo A. Madero (CDMX), con 5 recámaras muy amplias de 3.5m x 3.5m (de las cuales 2 cuentan con balcón), 2 baños completos con ventilación natural, 1 medio baño, sala bien iluminada, comedor con salida a terraza, cocina integral (con campana, estufa, horno y tarja), estacionamiento con capacidad para 7 u 8 autos (4 de ellos techados), bodega grande en PB, clóset de blancos, amplio cuarto de servicio en azotea con calentador incluido y un espacio en la misma azotea que puede adaptarse como Roof Garden con muy buena vista panorámica. Pisos de porcelanato, 2 tinacos y cisterna automática con capacidad de 1,600 lts.

La casa, construida hace 16 años, tiene 211 m2 de terreno y 449.60 m2 de construcción, con una ubicación muy cerca del la estación Campos Revolución del cablebús, el Cerro del Chiquihuite, el Reclusorio Norte, el Hospital Materno Infantil, el Mercado Zona Escolar (a 2 cuadras), la Plaza Bravo, la Secundaria Diurna No. 251 y a 1 cuadra del Parque Recreativo El Ranchito con áreas verdes, juegos, canchas y un centro cultural. 

Se acepta cualquier tipo de crédito y, si no cuentas con uno, te apoyamos de manera gratuita a tramitarlo. ¡Contáctame para agendar tu visita! 5544488414.$nh$, 6900000, 'venta', 'casa',
    5, 2, 7,
    450, 211, 16, false, $nh$Adolfo Ruiz Cortínez Lt 14 Mz 104$nh$, $nh$Zona Escolar Oriente$nh$, $nh$Gustavo A. Madero$nh$,
    'Ciudad de México', $nh$07239$nh$, 19.5389974, -99.1440246, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/29.webp$nh$]::text[],
    true, false, 'NN-EQ1000149'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000149')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Cuarto de servicio$nh$, $nh$Pet friendly$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/29.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-EQ1000149' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000149/full/29.webp$nh$]::text[];

COMMIT;

-- Comprobación:
-- SELECT id_interno, titulo, precio, operacion, array_length(imagenes, 1) AS fotos
-- FROM properties WHERE id_interno IN ('NN-HJP274','NN-HIV657','MX25-EQ10031','NN-EQ1000223','NN-EQ1000170','NN-EQ1000149');
