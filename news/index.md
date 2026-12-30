# Changelog

## contextoMX 0.5.2

- Cambia la licencia de MIT a AGPL-3. Para productos cerrados hay
  licencia comercial con el autor, y los nombres y logos no van
  incluidos: ver COMERCIAL.md.

## contextoMX 0.5.1

- El nombre lleva MX en mayúsculas: ahora es
  [`library(contextoMX)`](https://github.com/MiguelMarRios/contextoMX),
  antes [`library(contextomx)`](https://rdrr.io/r/base/library.html).
  Las funciones son las mismas.
- La ayuda ya nombra a hwiseMX en vez de aguamx.
- Logo nuevo.

## contextoMX 0.5.0

- [`censo_local()`](https://miguelmarrios.github.io/contextoMX/reference/censo_local.md):
  33 variables limpias del Censo 2020 por AGEB o por manzana urbana, de
  cualquier estado o municipio del país. Se descargan la primera vez.
- [`poligonos_locales()`](https://miguelmarrios.github.io/contextoMX/reference/poligonos_locales.md):
  polígonos de AGEB o manzanas del Marco Geoestadístico.
- [`mapa_local()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_local.md):
  mapa por AGEB o manzana de esos datos o de
  `encuestasMX::estimar_local()`; deja en gris lo que no es confiable.

## contextoMX 0.4.0

- [`guardar_para_creador()`](https://miguelmarrios.github.io/contextoMX/reference/guardar_para_creador.md)
  guarda una tabla o un mapa en el formato que abre el creador de mapas.
- Guía nueva:
  [`vignette("contextoMX")`](https://miguelmarrios.github.io/contextoMX/articles/contextoMX.md).
- `citation("contextoMX")` da la versión instalada.

## contextoMX 0.3.0

- Datos de 2025: `contexto_municipal_2025`, con 25 variables de la
  Encuesta Intercensal 2025 para los 2,478 municipios actuales, y
  `precision_2025`, con el coeficiente de variación de cada cifra. Se
  usan con `anio = 2025` en
  [`obtener_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_contexto.md),
  [`completar_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/completar_contexto.md),
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md)
  y
  [`mapa_rapido()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_rapido.md).
- [`comparar_anios()`](https://miguelmarrios.github.io/contextoMX/reference/comparar_anios.md):
  qué cambió en cada municipio entre el Censo 2020 y la Intercensal
  2025, y si el cambio rebasa el error de muestreo.
- Corrección: `superficie_km2`, `densidad` y los polígonos de 2020
  usaban el límite de 2025 en los municipios que cedieron territorio a
  uno nuevo. Mexicali, Ensenada, Culiacán, San Luis Potosí y otros
  aparecían más chicos y más densos de lo que eran, y el mapa tenía
  huecos. Ahora usan el Marco Geoestadístico 2020.
- Corrección: la descripción de `pct_viv_agua_entubada` decía “dentro de
  la vivienda”, pero el dato del Censo incluye la toma en el patio o
  terreno. En 2025 están las dos medidas: `pct_viv_agua_entubada` y
  `pct_viv_agua_dentro`.

## contextoMX 0.2.0

- Todo el país: `contexto_municipal` ahora tiene los 2,469 municipios.
- Nuevo tema `"entorno"`: árboles, banquetas, alumbrado, rampas,
  pavimento, transporte colectivo, ciclovía y comercio ambulante en las
  calles, del levantamiento de entorno urbano del Censo 2020, ponderado
  por población.
- Nuevo nivel AGEB urbana para la Ciudad de México y el Estado de
  México: `contexto_ageb`, `ageb_geo` y el argumento `nivel` de
  [`obtener_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_contexto.md),
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md)
  y
  [`mapa_rapido()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_rapido.md).
- Nuevos `flujos_trabajo`,
  [`obtener_flujos()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_flujos.md)
  y
  [`mapa_flujos()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_flujos.md):
  quién vive en un municipio y trabaja en otro.

## contextoMX 0.1.0

- Primera versión: 38 variables de población, vivienda, territorio,
  servicios, cultura, traslados y marginación para los 141 municipios y
  alcaldías de la Ciudad de México y el Estado de México.
- [`obtener_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_contexto.md),
  [`completar_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/completar_contexto.md)
  y
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).
- [`mapa_rapido()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_rapido.md)
  y
  [`guardar_mapa()`](https://miguelmarrios.github.io/contextoMX/reference/guardar_mapa.md)
  para mapas en tamaño de redes sociales.
