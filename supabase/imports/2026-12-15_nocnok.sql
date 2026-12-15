-- Alta de propiedades publicadas en Nocnok (generado el 2026-12-15).
-- Ejecutar en Supabase > SQL Editor. Es idempotente: si una propiedad con el mismo
-- id_interno (código de Nocnok) ya existe, no se vuelve a insertar.
-- Las fotos se enlazan desde el almacenamiento de Nocnok (s3.amazonaws.com/nocnok-img).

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-261208160246-94d227b781e6491383480195be1ae95el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160245-5db3d9d736ac43a08816f2db4a166909l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160247-895fb166575d413697f84b1d60ca3a50l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160245-483760dfe5394afcb4a08470059ff64bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160246-4dd50b7e4dc44e2fa70c093ee190efecl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160247-7ca8fe7aafc54dd999f2110eb1030708l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160246-8186d25379284224a922b6568c1204cbl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160245-c23de766052c40a48835e33c87446f63l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160248-447bf1905b2242b0993c3666d66e015cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-a5fe7e6ca353446981c0ca39d7000edcl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-fd766bbddb094919b06bfeb9ee095fd8l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-22ef991fe9174e8c95d5cd14c941cb60l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-65e92964367b4f9fba65615d7f69c608l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-f23424403e9046489ed51c53db1b95a7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-a10a3180c3d548f9959f7f4dbb9c7c19l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-b6c99397bd314b1cbcc050f5273442f8l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160243-9f376a37724c46e0a60ff5d9464c6cc6l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160248-6b5e805266514cd49771b36dfd69b067l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160248-b94292b03d804aa98a4e2c208ad9925dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160246-9009a19728ca46a399c8c944629f2068l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160246-d862c38843de44fba5c30d0f62ffec6cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160559-c3dfd1e0de104cf0808c7c27bd57209dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160248-ea9ece189eae43129941d55415efb2d2l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201195040-2735833ea8d445acb87de470ac0e8947l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201195040-249146533cd04c62b77523c2341a70ccl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261208160247-ae6895ca50104b2987d12369d9422663l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201195040-776b1abfcf1e4cd7ac016909bbf6eb64l.webp$nh$]::text[],
    true, false, 'NN-HJP274'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HJP274')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Cámaras de seguridad$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$);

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-cbf6fdb2ed3840a88a9e849e2068c952l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-26039778d2224bb08a836e429c105ba7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193757-6898e4bcadea4490b4ee3c4fb2e93e50l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193758-aadbc6d9ae9a43c897735c84538d1122l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193757-90e1b41f8fac4e159d059fbfc50a9dc4l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-550740aa7f434ad8b3968ed2d14f818fl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-48bd810f73b243fe89b5ce37da6d7abal.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-35515b6996e6459b86de126c3b67b1c7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193759-8a2d31fe380a42ca873139c1fc5136ccl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193801-235aa80c4bd846cebe0887f5165b703el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193800-eb3906010573466ea11a7054fca1c9b1l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193800-eed3f9354b0c476d9d475c9d786f5f3fl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193758-8acce5a5e29a432288b3395abff8cc2fl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193758-31eef403e671411e848eb10d7134b478l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193757-743eb0a88d6b4d5e95220657c27f849cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193758-5fb4cb5faae44aa98f1f565585ab4f27l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193800-31ca472a323445549c8b2d2f9a16e321l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193800-d86eb949615c4ed5bdd2cd63e0e7a14bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193757-455b04fddbf04a828679e96611cf2d23l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261201193800-53581446ddf5449db80f482527a0cb64l.webp$nh$]::text[],
    true, false, 'NN-HIV657'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-HIV657')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-1225918fd52746c8aa15f2c155b3c76bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193450-b9f4eb4109cf4a54a991cdc5e4c9ebc2l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193449-5d209ad5788c468d98a1e618b55c9e90l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193449-bbdfdcc83eb8438597e2849fc502a2a0l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250528192631-3c515a2b83be4d71b1e1a7e975950f70l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193450-12de18a2e4d34e9496b93e53e69ec74cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193455-431574916aab43ea940087c496978310l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-5110fc297fc64fb8985426c5bf4e94c5l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250528192628-e55f01710e964e7c9bb72ecad0df7d6al.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193450-8944dd85a1a04083aa47bbc7c248ac91l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250501102935-0448ea70d30a4bf0a89f7382e8440190l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-701d43be5cb1417094e1700570613080l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-cdef1687f774415d948f734b2ec9291el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193450-df7f8112af9a4067aba39a40ba497010l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193449-d3e5e31622ac4a91b0729464b5e4c7a3l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-4c359de51a8b4390a2528db8937ef8ddl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250910193454-b7523db7e20540fbb7f92bf6a9d30414l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724163639-3d3b4461577c4ec1ba5b0e00dd6f7e75l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250315223945-3482e86388d84210be03ac1cd5616420l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-250501102939-1d4a6bf7931d49a28f231f6c886d8831l.webp$nh$]::text[],
    true, false, 'MX25-EQ10031'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'MX25-EQ10031')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Pet friendly$nh$, $nh$Área de lavado$nh$);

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-260903132539-7982890309f241f683f23f8de7a9f0edl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213024-a0c8b6781e06461eb248e5608ef622b4l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213023-7efc4ee405614199af10ea7d1d61a7bcl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-54f7d4397b994d17b0f100ce0744be9al.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-dd2d0baa2194414aaa8940ca99df0106l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-8165f4a0762840d6a488fa10e9ddf00el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-94e91926a2594d7fb0fcb2fd57eacf2dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-5aa115ff2931450888e84e089a11be7dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213020-bdfc0fe8712444bdb7b7d9843f9af686l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260903132812-4b2aa0433a804164b3da7c49f249745cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260903132539-7d6cf32863e74e0bb723cc4f0cefe052l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213024-620dd21838b74e4aae290305db60eb26l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260106103410-c5d63e3152504487ad32ae4de3de0cf7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-1aa9a31274694db68e8cf43d80c033e5l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-374c0303f7344dc58b4a9f8ff33ff515l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213024-b674217135cf4828a94ef10499afb8c4l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-7560afbe52374e8cb61481ef79f5096cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213026-fb7c7d8ae9a8429eb092af60169a5db3l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-ea0dbeff7bc9405298e8d0bb76d9c7f3l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-bb3e332a83194b489f2c20e8c9f773c4l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213022-e897219ca7e644f3b118238072de8189l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213024-3b6474ae7cef44e3a1215a48b90e9ff8l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213025-50472342199e4e0f8409e50ff8a467cel.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213025-d310fe90182045de98695faed365b4acl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213026-5bcade0359f84789ab610c0b99ab08a5l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213025-971bdc2bf7cc44ffb751f0b8e892adc6l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260724213026-89fe82e3929f4a9eafc5ea0c3d4dffc7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260903132539-b707333dcd5b4e52b324faec02955a26l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260716213523-230f6c75612b4bfcb214b95d23038382l.webp$nh$]::text[],
    true, false, 'NN-EQ1000223'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000223')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-251218142850-d4afa63e845d436ca0f3eabd30ded0bbl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142847-94f0fc211716438082e6ebb9391fb908l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142850-bad27991a0684aada388eb2601471f27l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142856-98f0feff3759409eb968eba8560da6a4l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142847-683704eabae248b4b04c8fefb6158e93l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142856-097295191e894181bb086d24a598d9f7l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261212220347-191c13a50f174ac9bc26b2399bc649b3l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261212220318-6bf66a8bd6464cdab724ea34c4851fa5l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261212220318-38b077c8601342838894b62d30fa634el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-261212220347-115bcf8991ca4f1f8e34b600415be7eel.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142846-028664d83a964de2b67e99a1082741f6l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142846-a1be57953648484b9afaabffb753edbcl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142845-d72a5d7f3fbd438c8b2bd2f36f46e19el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142856-b00a850e576d461287eeacf938877281l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142847-8737afa81b864305b6021e7a83e1d13bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142851-261cf2f7c16640799c1532902acbb0ffl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142857-a30a92b7146f4834b1cae83b8cc2ab4al.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142843-c146322dafdc47658eeec089b27fe330l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-251218142843-6bbdbe089a4547008c9ec6ed744afebdl.webp$nh$]::text[],
    true, false, 'NN-EQ1000170'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000170')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Acceso para discapacitados$nh$, $nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Elevador$nh$, $nh$Pet friendly$nh$, $nh$Roof garden$nh$, $nh$Área de lavado$nh$);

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
    ARRAY[$nh$https://s3.amazonaws.com/nocnok-img/pp-260415183425-285696257fe245bcaa9a05e996888396l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183425-e40ac73f3a444855b32d9d0ed95c1004l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183430-a472d705594b494b9c8ade2e21c7f15dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183432-d6e6a3029f7e4f2dbfcee19220e622c0l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183432-92f0910e8e13463b9f49b414f3a85038l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183431-d317fadc6f8e411dbdac28c36c22c5b6l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183436-d128544c8a56413683802998f8aaef9dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183433-ddf0832105dd437c99287049377dcfael.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183435-8de0f635a07a4cd4a3b1298433c98c79l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183428-60d702536f714b16b6d7d8b89604ecabl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183429-0c5e5070a49b4b02a2a9be416a79eb1bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183431-54d3b3f0a34b43c09f31685fbeb6e94el.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183430-b01e4d11400c483f82f09f5be864c593l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183441-3f660d4664af47e889f60e469c57afe3l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183441-3212c8f0e145448c90267abbec40054cl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183438-061b6921182e4e989ba211791f603223l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183440-5b3731cb0ea74c159d2fd86f662c8826l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183424-6cb6e2ef8c574d438c07335fb662eceal.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183423-dceb7ee7e4774c3489fb960525e4ed61l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183438-1d3f8c3e85e74fafa1541d78a3ccb97bl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183437-405b1ebfc3f04eaaa69cd7977c9e53c9l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183436-4380debc485f4fcab719d1c3a52aa24dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183436-b6e596c210c8440eb0ad8b73a3f6a45dl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183436-799a59cb012349e5835e84f80db10848l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183441-e2d68640ef1043d1b1604eb516ae5a89l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183425-94f11120379345e39fdab50c359be3dbl.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183426-03da5cac03844c3ca84be5a8ae9aa831l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183426-c236e8f13ffa487a98f8b0d2dc2b4678l.webp$nh$,
    $nh$https://s3.amazonaws.com/nocnok-img/pp-260415183424-2eb643ae817a46009b60c1eb02d6cf29l.webp$nh$]::text[],
    true, false, 'NN-EQ1000149'
  WHERE NOT EXISTS (SELECT 1 FROM properties WHERE id_interno = 'NN-EQ1000149')
  RETURNING id
)
INSERT INTO property_amenities (property_id, amenity_id)
SELECT nueva.id, a.id FROM nueva JOIN amenities a ON a.nombre IN ($nh$Balcón$nh$, $nh$Bodega$nh$, $nh$Cisterna$nh$, $nh$Cocina integral$nh$, $nh$Cuarto de servicio$nh$, $nh$Pet friendly$nh$, $nh$Área de lavado$nh$);

COMMIT;

-- Comprobación:
-- SELECT id_interno, titulo, precio, operacion, array_length(imagenes, 1) AS fotos
-- FROM properties WHERE id_interno IN ('NN-HJP274','NN-HIV657','MX25-EQ10031','NN-EQ1000223','NN-EQ1000170','NN-EQ1000149');
