/**
 * Las fotos propias (Storage: properties/nocnok/<código>/full/NN.webp) tienen una
 * miniatura de 800 px en .../thumb/NN.webp, de casi la mitad de peso. Las tarjetas
 * se muestran a ~400 px de ancho, así que la miniatura basta incluso en pantallas retina.
 * Cualquier otra URL se devuelve tal cual.
 */
export function cardImage(url: string | undefined): string {
  if (!url) return '';
  return url.includes('/properties/nocnok/') ? url.replace('/full/', '/thumb/') : url;
}
