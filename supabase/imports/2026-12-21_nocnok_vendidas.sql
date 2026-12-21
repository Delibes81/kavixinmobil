-- Propiedades de Nocnok ya vendidas o rentadas (generado el 2026-12-21).
-- Se dan de alta como no disponibles (disponible = false) para mostrarlas con el letrero
-- VENDIDO o RENTADO. Ejecutar en Supabase > SQL Editor. Es idempotente: si una propiedad con
-- el mismo id_interno (código de Nocnok) ya existe, no se vuelve a insertar; solo se actualizan sus fotos.
-- Las fotos están en el Storage propio (bucket property-images, carpeta properties/nocnok/<código>/):
-- full/NN.webp = 1200 px para la galería, thumb/NN.webp = 800 px para tarjetas.

BEGIN;

-- NN-HJZ504 · 6,200,000 MXN Venta · 16 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Penthouse a estrenar en Ex Ejido San Francisco Culhuacán, Coyoacán$nh$, $nh$Se vende hermoso departamento NUEVO y con acabados DE LUJO en fraccionamiento cerrado con vigilancia 24 hrs dentro de la colonia Ex-Ejido San Francisco Culhuacán, alcaldía Coyoacán, Ciudad de México, muy cerca del Zoológico de los Coyotes, la Plaza Zapamundi, Azteca Estudios Miramontes y la Secretaría de Marina Armada de México.

El departamento 103 es interior, mide 100.65 m2 y se ubica en el 1er piso de un condominio conformado únicamente por 3 departamentos. Tiene 3 recámaras muy bien iluminadas (cada una con su clóset), 2 baños completos, cocina integral abierta, área de lavado interna, área de estancia-comedor, 3 cajones de estacionamiento con acceso mediante portón eléctrico, 1 bodega y un Roof Garden privado de 100 m2 con un medio baño adicional.

El desarrollo está a pocos metros de un amplio parque de áreas verdes y tiene acceso rápido a vías de comunicación cercanas muy importantes como Av. Canal de Miramontes, Av. Santa Ana, Calz. Taxqueña, Calz. de la Virgen, Av. H. Escuela Naval Militar y Calz. de Tlalpan.

¡Contáctame para conocerlo! 5544488414.$nh$, 6200000, 'venta', 'departamento',
    3, 2, 3,
    100, 0, 0, false, $nh$Ejido Xochimilco 229$nh$, $nh$Ex-Ejido de San Francisco Culhuacán$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04420$nh$, 19.330078, -99.1279586, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/16.webp$nh$]::text[],
    false, false, 'NN-HJZ504'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HJZ504')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de BBQ$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/16.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HJZ504' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HJZ504/full/16.webp$nh$]::text[];

-- NN-HBP502 · 5,500,000 MXN Venta · 36 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento nuevo en Granjas Coapa, junto a Pabellón Cuemanco$nh$, $nh$¡Aprovecha esta excelente oportunidad! Conoce el exclusivo desarrollo Cañaverales 40, ubicado en la colonia Granjas Coapa, Tlalpan, de solo 12 departamentos nuevos y con acabados de lujo. Quedan disponible el los último con las siguientes características:

Departamento 201 - $5,500,000. Mide 114.05 m2. Exterior en 2do piso. Tiene 3 recámaras (la principal con vestidor y las sencillas con clósets), balcón, 2 baños completos (uno de ellos en la recámara principal), cocina integral de estilo abierto, amplia área para sala y comedor, área de lavado interna y 2 cajones de estacionamiento independientes. 

El edificio cuenta con cisterna automática, elevador, portones eléctricos y Roof Garden común. Excelente ubicación cerca de Plaza Pabellón Cuemanco, Galerías Coapa, Paseo Acoxpa, la UAM Xochimilco, la Escuela Nacional Preparatoria 5, la Alameda del Sur y la Pista Olímpica de Remo y Canotaje de Cuemanco. Fácil acceso a Av. Cafetales, Calzada del Hueso, Calzada de los Tenorios, Calzada Acoxpa, Canal de Miramontes y Anillo Periférico Sur, además de diversas opciones de transporte público como la estación Cañaverales del Metrobús que está a unos pocos pasos.$nh$, 5500000, 'venta', 'departamento',
    3, 2, 2,
    114, 0, 0, false, $nh$Cañaverales 40$nh$, $nh$Granjas Coapa$nh$, $nh$Tlalpan$nh$,
    'Ciudad de México', $nh$14330$nh$, 19.2950327, -99.1136739, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/36.webp$nh$]::text[],
    false, false, 'NN-HBP502'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HBP502')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/36.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HBP502' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBP502/full/36.webp$nh$]::text[];

-- NN-HBK903 · 3,000,000 MXN Venta · 18 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Loft de lujo en Los Cedros, Coapa, Coyoacán$nh$, $nh$Se vende hermoso departamento tipo loft NUEVO y DE LUJO en la colonia Los Cedros, Coyoacán (casi sobre Calz. de las Bombas, entre Av. Canal de Miramontes y Av. Cefatales) cerca de la plaza Galerías Coapa, la Alameda del Sur, el Zoológico de los Coyotes, la SEMAR, la UAM y la estación Las Bombas del metrobús.

Es de orientación interior, tiene mucha luz natural, mide 43 m2 habitables, está en 4to piso y se compone de 1 recámara muy amplia con clóset (cabe cama king size), 1 baño completo con ventilación natural y pequeño lavadero incorporado, cocineta de cuarzo calacatta y madera natural, área para estancia, 1 cajón de estacionamiento techado (en hilera compartida con otro vecino) y 1 bodega. Precio $3,000,000.

El edificio tiene en total solo 10 departamentos, se ubica a pocos metros de un parque de áreas verdes y cuenta con elevador, portones eléctricos, cámaras de vigilancia, 2 cisternas (una normal automática y otra para captación de aguas pluviales), gas estacionario, paneles solares para ahorro de energía asignados a cada departamento y un amplio ROOF GARDEN común con 2 medios baños.

Se acepta cualquier tipo de crédito (excepto Banorte) y si no cuentas con uno, te apoyamos a tramitarlo de manera gratuita.

¡Contáctame para conocerlo! 5544488414.$nh$, 3000000, 'venta', 'departamento',
    1, 1, 1,
    43, 0, 0, false, $nh$Ronchamp 5$nh$, $nh$Los Cedros$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04800$nh$, 19.3117561, -99.113172, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/18.webp$nh$]::text[],
    false, false, 'NN-HBK903'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HBK903')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/18.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HBK903' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HBK903/full/18.webp$nh$]::text[];

-- NN-GXS309 · 2,500,000 MXN Venta · 18 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Amplio departamento en planta baja en Tepetlapa, Coapa, Coyoacán$nh$, $nh$¡Aprovecha esta excelente oportunidad! Se vende departamento de 96 m2 en PB. Cuenta con área para cocina, área de sala-comedor, cuarto de lavado interno, 3 recámaras (2 de ellas con clóset), 1 baño completo y 1 cajón de estacionamiento techado independiente.

La unidad es de los años 50's, cuenta con caseta de vigilancia y el departamento tiene todos sus servicios (agua, luz y gas) con medidores independientes. Se admiten créditos bancarios (no Infonavit, Isfam, Banjército ni Fovissste) y además ¡entra en Jornada Notarial para que tengas un excelente descuento en tus gastos de escrituración! 

Tiene muy cerca el Zoológico de los Coyotes, la UAM Xochimilco, la UVM Coyoacán, las Plazas Galerías Coapa, Súper Plaza Miramontes y Zapamundi, la Secretaría de Marina, la Universidad Naval, el Centro Médico Naval, Walmart Miramontes, la Alameda del Sur, la Clínica 32 del IMSS, el metrobús Las Bombas y mucho más. También, está muy cerca de vialidades principales como Eje 3 (Av. Cafetales), Av. Canal de Miramontes, Av. H. Escuela Naval Militar, Calz. de las Bombas, Calz. de la Virgen, Calz. del Hueso, Av. División del Norte y Calz. de Tlalpan.

¡Mándanos WhatsApp para agendar tu visita!
Lic. Karla Grajeda 5544488414.
Lic. Fernando Uribe 5573799938 / 5610505545.$nh$, 2500000, 'venta', 'departamento',
    3, 1, 1,
    96, 0, 0, false, $nh$Cerrada Tepetlapa S/N$nh$, $nh$Alianza Popular Revolucionaria$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04800$nh$, 19.3165525, -99.1192785, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/18.webp$nh$]::text[],
    false, false, 'NN-GXS309'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-GXS309')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Jardín$nh$, $nh$Pet friendly$nh$, $nh$Seguridad 24/7$nh$, $nh$Área de juegos infantiles$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/18.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-GXS309' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-GXS309/full/18.webp$nh$]::text[];

-- NN-HAL104 · 7,750,000 MXN Venta · 40 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Bella casa a estrenar en San Pedro El Chico, Gustavo A. Madero$nh$, $nh$¡Excelente oportunidad! Conoce esta espectacular casa a estrenar en San Pedro El Chico, Gustavo A. Madero (CDMX) distribuida en PB + 3 niveles con las siguientes características: 

Cochera frontal al aire libre con capacidad para 3 vehículos, amplia área para sala y comedor con mucha luz natural y salida a un patio trasero de 18 m2, espacio para una cocina grande de estilo cerrado, espacio para sala de TV, 4 recámaras muy amplias y bien iluminadas, 2 baños completos y 1 medio baño (todos con ventilación natural), estudio de 3m x 3m, bodega, terraza abierta de 40 m2 en 2do piso, amplio cuarto de lavado con buena ventilación y un espacio adicional en azotea que puede adaptarse como una segunda terraza.

La casa fue construida hace 9 años. Tiene 184.25 m2 de terreno y 273.51 m2 de construcción, cuenta con cisterna y el portón es manual. No incluye tinaco, tanque de gas LP, calentadores, bomba para cisterna, closets, puertas, barandales, sockets, apagadores, cocina, retretes, muebles de baño ni accesorios para baño (excepto la cancelería en los 2 baños completos, que sí está instalada). 

Excelente ubicación a pocos minutos de Parque Tepeyac, Plaza Tepeyac, la Basílica de Guadalupe, el Bosque y Zoológico de San Juan de Aragón, la Clínica 23 del IMSS, la Unidad Deportiva Morelos, el Deportivo Francisco Zarco y Encuentro Oceanía.

Con rápida conexión a Calzada San Juan de Aragón, Avenida Eduardo Molina, Avenida Talismán, Gran Canal del Desagüe, Avenida 503 y Circuito Interior–Río Consulado, facilitando el acceso hacia La Villa, Aragón, Oceanía, el Aeropuerto y el Centro Histórico.

Se acepta cualquier tipo de crédito y, si no cuentas con uno, te apoyamos de manera gratuita a tramitarlo. ¡Contáctame para agendar tu visita! 5544488414.$nh$, 7750000, 'venta', 'casa',
    4, 2, 3,
    317.98, 184.25, 9, false, $nh$Norte 86 A 6554$nh$, $nh$San Pedro El Chico$nh$, $nh$Gustavo A. Madero$nh$,
    'Ciudad de México', $nh$07480$nh$, 19.4707114, -99.0972639, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/40.webp$nh$]::text[],
    false, false, 'NN-HAL104'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HAL104')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Estudio$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Terraza$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/40.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-HAL104' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-HAL104/full/40.webp$nh$]::text[];

-- NN-EQ1000154 · 4,600,000 MXN Venta · 22 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Magníficos departamentos en Prado Coapa 1ra Sección, Tlalpan$nh$, $nh$Se venden departamentos con acabados DE LUJO ubicados en un exclusivo y tranquilo edificio de sólo 8 unidades dentro de un fraccionamiento cerrado de acceso controlado y con seguridad 24/7 en colonia Prado Coapa 1ra Sección con acceso controlado y vigilancia. El condominio se encuentra frente a un amplio parque de áreas verdes, lo que ofrece una hermosa vista. No cuenta con elevador y se acepta cualquier tipo de crédito.

MODELO EXTERIOR: Ubicado en 4to piso, mide 92 m2 y cuenta con área de sala-comedor muy bien iluminada y de excelente tamaño, balcón, cocina integral abierta con barra de granito, área de lavado interior, 2 recámaras (la principal con walk-in closet y la sencilla con closet amplio), 2 baños completos (uno de ellos en la recámara principal), 1 lugar de estacionamiento (en hilera) con acceso mediante portón eléctrico y acceso a los 2 Roof Gardens generales de uso compartido. 

MODELO INTERIOR: También ubicado en 4to piso, mide 83 m2 y cuenta con área de sala-comedor muy bien iluminada y de excelente tamaño, cocina integral abierta con barra de granito, área de lavado interior, 2 recámaras (la principal con walk-in closet y la sencilla con closet amplio), 2 baños completos (cada uno en una recámara), 1 medio baño, 1 lugar de estacionamiento (en hilera) con acceso mediante portón eléctrico y acceso a los 2 Roof Gardens generales de uso compartido. 

El desarrollo está muy cerca de las plazas Paseo Acoxpa, Gran Terraza Coapa y Galerías Coapa, así como del Instituto Tecnológico de Monterrey CCM, conectándose muy rápido a vialidades importantes como Av. División del Norte, Calz. Acoxpa, Viaducto Tlalpan, Anillo Periférico, Av. Canal de Miramontes, Calz. Del Hueso y Calz. De las Bombas.

¡Contáctame para conocerlo! 5544488414.$nh$, 4600000, 'venta', 'departamento',
    2, 2, 1,
    92, 0, 2, false, $nh$Rancho Almoloya 21$nh$, $nh$Prado Coapa 1A Sección$nh$, $nh$Tlalpan$nh$,
    'Ciudad de México', $nh$14350$nh$, 19.34188842, -99.126801962, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/22.webp$nh$]::text[],
    false, false, 'NN-EQ1000154'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000154')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Control de acceso$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Jardín$nh$, $nh$Roof garden$nh$, $nh$Seguridad 24/7$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/22.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'NN-EQ1000154' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/NN-EQ1000154/full/22.webp$nh$]::text[];

-- MX25-EQ10066 · 7,900,000 MXN Venta · 32 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Penthouse en Ventanas Coyoacán, Ex Hacienda Coapa$nh$, $nh$Bello y moderno Penthouse DE LUJO en venta en el desarrollo VENTANAS COYOACÁN con excelente ubicación en colonia Ex-Hacienda Coapa, a 3 minutos de Calz. de Tlalpan y la UVM Coyoacán y a 5 minutos de Calz. Acoxpa.

Está distribuido en 2 niveles, es interior, mide 195 m2, se encuentra en el 5to piso y cuenta con 3 recámaras (la principal con vestidor y las 2 secundarias con clósets), 3 baños completos, 1 medio baño, área de sala - comedor, cocina integral abierta, área de lavado interior, barra de bar bajo las escaleras, terraza privada, 1 bodega y 2 cajones de estacionamiento techados.

El condominio cuenta con estacionamiento para visitas, elevadores, vigilancia las 24 hrs, gimnasio, vapor, spa, vestidores, biblioteca, ludoteca, salón para eventos, carril de nado, jardín de áreas verdes, juegos infantiles al aire libre y pista de jogging.

¡Contáctame para conocerlo! 5544488414.$nh$, 7900000, 'venta', 'departamento',
    3, 3, 2,
    195, 0, 10, false, $nh$El Bordo 85$nh$, $nh$Ex-Hacienda Coapa$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04980$nh$, 19.298664156, -99.142755086, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/32.webp$nh$]::text[],
    false, false, 'MX25-EQ10066'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10066')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Alberca$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Control de acceso$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Gimnasio$nh$, $nh$Jardín$nh$, $nh$Pet friendly$nh$, $nh$Seguridad 24/7$nh$, $nh$Spa$nh$, $nh$Terraza$nh$, $nh$Área de BBQ$nh$, $nh$Área de juegos infantiles$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/32.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10066' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10066/full/32.webp$nh$]::text[];

-- MX25-EQ10073 · 5,000,000 MXN Venta · 24 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento de lujo en Prado Coapa 2da Sección, Tlalpan$nh$, $nh$Se vende amplio departamento DE LUJO ubicado en 1er nivel. Es exterior, mide 118 m2 con balcón en sala-comedor, ventanales de piso a techo, estancia muy cómoda y de excelente tamaño, cocina integral abierta con gran barra de granito, mucho espacio de alacena, área de lavado, 2 recámaras con clósets amplios, 2 baños completos (uno de ellos en la recámara principal), 1/2 baño en el área de lavado, 1 lugar de estacionamiento en una línea de 3 (es el de en medio), y área de jaulas con lavaderos en azotea. 

El desarrollo se compone de sólo 8 departamentos, tiene gas natural, y cuenta con elevador y vigilancia 24/7. Se localiza muy cerca de las plazas Paseo Acoxpa, Galerías Coapa y Pabellón Cuemanco, así como del Instituto Tecnológico de Monterrey CCM, conectándose muy rápido a vialidades importantes como Av. División del Norte, Calz. Acoxpa, Viaducto Tlalpan, Anillo Periférico, Av. Canal de Miramontes, Av. De las Torres, Calz. De los Tenorios, Calz. Del Hueso y Calz. De las Bombas.

Es una excelente inversión ¡Contáctame para conocerlo! 5544488414.$nh$, 5000000, 'venta', 'departamento',
    2, 2, 1,
    118, 0, 42, false, $nh$Hacienda San José de Vistahermosa 15$nh$, $nh$Prado Coapa 2A Sección$nh$, $nh$Tlalpan$nh$,
    'Ciudad de México', $nh$14357$nh$, 19.297789156, -99.131088362, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/24.webp$nh$]::text[],
    false, false, 'MX25-EQ10073'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10073')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Balcón$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Seguridad 24/7$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/24.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10073' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10073/full/24.webp$nh$]::text[];

-- MX25-EQ10064 · 3,900,000 MXN Venta · 9 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento exterior en Paseos de Taxqueña, Coyoacán$nh$, $nh$Se vende departamento en la colonia Paseos de Taxqueña, alcaldía Coyoacán, Ciudad de México, con acceso rápido a vías de comunicación cercanas muy importantes como Av. Canal de Miramontes, Av. Santa Ana, Calz. Taxqueña, Calz. de la Virgen, Av. H. Escuela Naval Militar y Calz. de Tlalpan.

El departamento es exterior, está en 2do piso, mide 100 m2 y está en un condominio conformado únicamente por 16 departamentos. Tiene 3 recámaras muy bien iluminadas (cada una con su clóset), 2 baños completos, cocina integral abierta, área de lavado con jaula de tendido en azotea, área de estancia-comedor, 1 balcón y 1 cajón de estacionamiento en hilera compartida.

¡Contáctame para conocerlo! 5544488414.$nh$, 3900000, 'venta', 'departamento',
    3, 2, 1,
    100, 0, 38, false, $nh$Paseo de los Laureles 176$nh$, $nh$Paseos de Taxqueña$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04250$nh$, 19.3434893, -99.1221547, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/09.webp$nh$]::text[],
    false, false, 'MX25-EQ10064'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10064')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Cocina integral$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/09.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10064' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10064/full/09.webp$nh$]::text[];

-- MX25-EQ10072 · 2,800,000 MXN Venta · 17 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento en Residencial Montecarlo, Arenal Tepepan, Tlalpan$nh$, $nh$Se vende departamento en Residencial Montecarlo, colonia Arenal Tepepan, alcaldía Tlalpan. Es interior, mide 65 m2 y cuenta con cocina integral, área de sala-comedor, área de lavado, 2 recámaras, 2 baños completos y 1 cajón de estacionamiento. El desarrollo cuenta con gym, salón para eventos, circuito de cámaras y caseta de vigilancia para acceso controlado 24/7.

La ubicación es excelente: A sólo 2 minutos del Tec de Monterrey, a 15 minutos del centro de Tlalpan, a 1 km de la Glorieta de Vaqueritos, a 1 cuadra de Periférico Sur y muy cerca del Club de Golf México y de Viaducto Tlalpan. Tiene justo enfrente una pequeña plaza comercial con: Starbucks Coffee, El Globo, Bonpane, Rozt, La Europea, WildFork, Subway, McDonald's, GoMart y una gasolinería Pemex.

¡Contáctame para conocerlo! 5544488414.$nh$, 2800000, 'venta', 'departamento',
    2, 2, 1,
    65, 0, 9, false, $nh$Arenal 581$nh$, $nh$Arenal Tepepan$nh$, $nh$Tlalpan$nh$,
    'Ciudad de México', $nh$14610$nh$, 19.284566517, -99.126371698, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/17.webp$nh$]::text[],
    false, false, 'MX25-EQ10072'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10072')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Control de acceso$nh$, $nh$Cámaras de seguridad$nh$, $nh$Gimnasio$nh$, $nh$Seguridad 24/7$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/17.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10072' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10072/full/17.webp$nh$]::text[];

-- MX25-EQ10059 · 3,200,000 MXN Venta · 17 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento exterior en Ex Ejido San Francisco Culhuacán, Coyoacán$nh$, $nh$Se vende hermoso departamento con acabados DE LUJO en la colonia Ex-Ejido San Francisco Culhuacán, alcaldía Coyoacán, Ciudad de México, muy cerca del Zoológico de los Coyotes, la Plaza Zapamundi, Azteca Estudios Miramontes y la Secretaría de Marina Armada de México.

El departamento es exterior, mide 75 m2 y se ubica en 5to piso. Tiene 2 recámaras muy bien iluminadas (cada una con su clóset), 1 baño completo, cocina integral abierta, área de estancia-comedor con balcón, 1 cajón de estacionamiento con acceso mediante portón eléctrico, lavadero y cuarto de lavado en azotea (se puede usar también como bodega). En el edificio hay elevador, caseta de vigilancia 24/7 y sistema de cámaras. Pocos años de construcción.

El desarrollo está a pocos metros del cruce entre Av. H. Escuela Naval Militar y Av. Santa Ana, teniendo además acceso rápido a otras vías de comunicación cercanas muy importantes como Av. Canal de Miramontes, Calz. Taxqueña, Calz. de la Virgen y Calz. de Tlalpan.

¡Contáctame para conocerlo! 5544488414.$nh$, 3200000, 'venta', 'departamento',
    2, 2, 1,
    75, 0, 0, false, $nh$Ejido Héroes de Padierna 18$nh$, $nh$Ex-Ejido de San Francisco Culhuacán$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04420$nh$, 19.330863, -99.1234711, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/17.webp$nh$]::text[],
    false, false, 'MX25-EQ10059'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10059')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Control de acceso$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Seguridad 24/7$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/17.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10059' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10059/full/17.webp$nh$]::text[];

-- MX25-EQ10067 · 16,000,000 MXN Venta · 21 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Bella casa porfiriana en San Rafael, Cuauhtémoc$nh$, $nh$Se vende hermosa y amplia casa estilo porfiriana en la colonia San Rafael, alcaldía Cuauhtémoc. 

Se conforma de PB y 1 nivel, con 364.14 m2 de terreno y 276 m2 de construcción. Cuenta con cocina, área de sala-comedor, 7 habitaciones, 3 baños completos, 1 medio baño, área de lavado, jardín trasero, patio interior y 1 cajón de estacionamiento techado con acceso mediante portón eléctrico.

Dichos espacios están distribuidos de la siguiente manera:
- EN PLANTA BAJA: Garage techado para 1 auto con portón automático, 4 habitaciones, cocina, área de sala-comedor, patio interior, jardín trasero y 1.5 baños.
- EN PRIMER PISO: 3 habitaciones, 2 baños, área de lavado, área de asador y área de tendido.

Equipamiento de la casa: Gas estacionario, 2 boilers, lavadero, clósets en recámaras, libreros empotrados, tinaco y alarma de seguridad electrónica. Uso de suelo habitacional, antigüedad de aproximadamente 70 años.

La ubicación es excelente:  A 200 m de Circuito Interior, a 1 km de Av. Insurgentes Norte, a media cuadra del Mercado San Cosme, y a 1.5 km de Av. Paseo de la Reforma, Centro comercial Fórum Buenavista, metro y microbús.

¡Contáctame para conocerlo! 5544488414.$nh$, 16000000, 'venta', 'casa',
    7, 3, 1,
    276, 364, 0, false, $nh$Joaquín García Icazbalceta 81$nh$, $nh$San Rafael$nh$, $nh$Cuauhtémoc$nh$,
    'Ciudad de México', $nh$06470$nh$, 19.441344115, -99.161670544, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/21.webp$nh$]::text[],
    false, false, 'MX25-EQ10067'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10067')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Cocina integral$nh$, $nh$Jardín$nh$, $nh$Pet friendly$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/21.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10067' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10067/full/21.webp$nh$]::text[];

-- MX25-EQ10034 · 3,350,000 MXN Venta · 23 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamentos nuevos en Presidentes Ejidales, Coyoacán$nh$, $nh$Se venden hermosos departamentos nuevos en la colonia Presidentes Ejidales 2da Sección, alcaldía Coyoacán, Ciudad de México, muy cerca del Zoológico de los Coyotes, la Secretaría de Marina Armada de México y la estación La Virgen del metrobús.

Son exteriores y se ubican en el 1er, 2do y 3er piso de un condominio conformado únicamente por 9 departamentos, tienen 2 recámaras amplias y muy bien iluminadas (cada una con balcón), 1 baño completo con ventilación natural, cocina integral abierta, área de lavado interna, área de estancia-comedor y cada uno 1 cajón de estacionamiento con acceso mediante portón eléctrico. 

El edificio se ubica en una calle cerrada de acceso controlado y cuenta con elevador, cisterna y un amplio roof garden de uso compartido.

Miden aproximadamente 70 m2 de superficie construida.

Principales avenidas cercanas: Av. H. Escuela Naval Militar, Av. Santa Ana, Calz. De La Virgen y Canal de Miramontes.

¡Contáctame para conocerlos! 5544488414.$nh$, 3350000, 'venta', 'departamento',
    2, 1, 1,
    70, 0, 3, false, $nh$Aurelio Bojórquez 33$nh$, $nh$Presidentes Ejidales 2a Sección$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04470$nh$, 19.331491115, -99.11676452, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/23.webp$nh$]::text[],
    false, false, 'MX25-EQ10034'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10034')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/23.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10034' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10034/full/23.webp$nh$]::text[];

-- MX25-EQ10035 · 4,850,000 MXN Venta · 48 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamentos nuevos en Prado Coapa 2da Sección, Tlalpan$nh$, $nh$Se venden hermosos departamentos nuevos en la colonia Prado Coapa 2da Sección, alcaldía Tlalpan, Ciudad de México, muy cerca del Tec de Monterrey CCM, el Hospital Ángeles Acoxpa y las plazas Paseo Acoxpa y Gran Terraza Coapa. En general, el desarrollo tiene acceso directo a vías de comunicación cercanas muy importantes como Av. Canal de Miramontes, Calz. Acoxpa, Av. División del Norte y Periférico Sur.

Son interiores y se ubican en el 2do, 3er y 4to piso de un condominio conformado únicamente por 7 departamentos, tienen 2 recámaras amplias y muy bien iluminadas, 2 baños completos (uno en cada recámara), medio baño para visitas, vestidor/walk-in closet en la recámara principal, cocina integral abierta, área de lavado interna, área de estancia-comedor y 1 cajón de estacionamiento con acceso mediante portón eléctrico. Cada departamento cuenta con videoportero.

El edificio se ubica en un pequeño fraccionamiento cerrado de acceso controlado (el cual tiene al fondo un parque de áreas verdes) y cuenta con elevador, cisterna, caseta de vigilacia, lobby, circuito de cámaras y un amplio roof garden de uso compartido con cocineta y medio baño.

Cada departamento mide 100 m2  y tiene acabados de lujo.

Cuentan con toda su documentación jurídica en orden, se acepta pago con recursos propios o crédito y ya están listos para entregarse.

¡Contáctame para conocerlos! 5544488414.$nh$, 4850000, 'venta', 'departamento',
    2, 2, 1,
    100, 0, 1, false, $nh$Hacienda Acambay 23$nh$, $nh$Prado Coapa 2A Sección$nh$, $nh$Tlalpan$nh$,
    'Ciudad de México', $nh$14357$nh$, 19.2938378, -99.131262, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/40.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/41.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/42.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/43.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/44.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/45.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/46.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/47.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/48.webp$nh$]::text[],
    false, false, 'MX25-EQ10035'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10035')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Control de acceso$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$, $nh$Seguridad 24/7$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/40.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/41.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/42.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/43.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/44.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/45.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/46.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/47.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/48.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10035' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/19.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/20.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/21.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/22.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/23.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/24.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/25.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/26.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/27.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/28.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/29.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/30.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/31.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/32.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/33.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/34.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/35.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/36.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/37.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/38.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/39.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/40.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/41.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/42.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/43.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/44.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/45.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/46.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/47.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10035/full/48.webp$nh$]::text[];

-- MX25-EQ10042 · 21,000 MXN Renta · 19 fotos
WITH nueva AS (
  INSERT INTO properties (
    titulo, descripcion, precio, operacion, tipo, recamaras, banos, estacionamientos,
    metros_construccion, metros_terreno, antiguedad, amueblado, direccion, colonia, ciudad,
    estado, codigo_postal, latitud, longitud, map_mode, area_radius, imagenes, disponible,
    destacado, id_interno
  )
  SELECT $nh$Departamento en renta en Ex Ejido San Francisco Culhuacán, Coyoacán$nh$, $nh$Se renta hermoso departamento nuevo de 100 m2 en la colonia Ex-Ejido San Francisco Culhuacán, alcaldía Coyoacán, Ciudad de México, muy cerca del Zoológico de los Coyotes, Azteca Estudios Miramontes, la Secretaría de Marina Armada de México y las plazas comerciales Galerías Coapa y Zapamundi. 

El desarrollo tiene acceso rápido a vías de comunicación cercanas muy importantes como Av. Canal de Miramontes, Av. Santa Ana, Calz. Taxqueña, Calz. de la Virgen, Av. H. Escuela Naval Militar y Calz. de Tlalpan.

Es un departamento exterior con acabados de lujo ubicado en el 4to piso de un condominio conformado únicamente por 8 departamentos.  Tiene 3 recámaras muy bien iluminadas, 2 baños completos con ventilación natural (uno de ellos en la recámara principal), cocina integral abierta, área de lavado interna, área de estancia/sala-comedor, 1 balcón, 1 cajón de estacionamiento techado y acceso a un amplio roof garden de uso compartido con 2 medios baños.

El edificio se encuentra cerca de un pequeño parque de áreas verdes y cuenta con elevador y cisterna.
La renta es de $21,000 y ya incluye el mantenimiento.

¡Contáctame para conocerlos! 5544488414.$nh$, 21000, 'renta', 'departamento',
    3, 2, 1,
    100, 0, 1, false, $nh$$nh$, $nh$Ex-Ejido de San Francisco Culhuacán$nh$, $nh$Coyoacán$nh$,
    'Ciudad de México', $nh$04420$nh$, 19.331282727, -99.12128557, 'pin', 500,
    ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/19.webp$nh$]::text[],
    false, false, 'MX25-EQ10042'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10042')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

UPDATE properties SET imagenes = ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/19.webp$nh$]::text[], fecha_actualizacion = now()
WHERE id_interno = 'MX25-EQ10042' AND imagenes IS DISTINCT FROM ARRAY[$nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/01.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/02.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/03.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/04.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/05.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/06.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/07.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/08.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/09.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/10.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/11.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/12.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/13.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/14.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/15.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/16.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/17.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/18.webp$nh$,
    $nh$https://aqcwlonrebvdpagediwn.supabase.co/storage/v1/object/public/property-images/properties/nocnok/MX25-EQ10042/full/19.webp$nh$]::text[];

-- Marca como no disponibles todas las de la lista, incluidas las que ya estaban en la web
-- (algunas tienen un sufijo en id_interno, p. ej. 'MX25-EQ10051 (LOMCORT_VENTA)').
UPDATE properties SET disponible = false, fecha_actualizacion = now()
WHERE split_part(id_interno, ' ', 1) IN ('NN-HJZ504', 'NN-HBP502', 'NN-HBK903', 'NN-GXS309', 'NN-HAL104', 'NN-EQ1000154', 'MX25-EQ10066', 'MX25-EQ10073', 'MX25-EQ10064', 'MX25-EQ10072', 'MX25-EQ10059', 'MX25-EQ10067', 'MX25-EQ10034', 'MX25-EQ10035', 'MX25-EQ10042', 'MX25-EQ10051', 'MX25-EQ10060')
  AND disponible IS DISTINCT FROM false;

COMMIT;

-- Comprobación:
-- SELECT id_interno, titulo, operacion, disponible, array_length(imagenes, 1) AS fotos
-- FROM properties WHERE disponible = false ORDER BY id_interno;
