# Mapa rápido para publicar

Dibuja una variable de contexto en un mapa listo para redes sociales,
con título, explicación de la variable, fuente y tu firma.

## Usage

``` r
mapa_rapido(
  variable,
  estado = NULL,
  titulo = NULL,
  subtitulo = NULL,
  paleta = "calor",
  firma = NULL,
  clases = 5,
  nivel = c("municipio", "ageb"),
  anio = 2020
)
```

## Arguments

- variable:

  Variable de
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).

- estado:

  Estados a mostrar. Con `NULL`, todos los disponibles.

- titulo:

  Título. Por omisión, la descripción de la variable.

- subtitulo:

  Subtítulo. Por omisión, la unidad.

- paleta:

  `"agua"`, `"verde"`, `"calor"` u `"olivo"`, o un vector de colores.

- firma:

  Texto al pie, como tu nombre o tu cuenta.

- clases:

  Número de clases (cuantiles).

- nivel:

  `"municipio"` o `"ageb"` (Ciudad de México y Estado de México).

- anio:

  `2020` o `2025` (Encuesta Intercensal). En 2025, los municipios cuya
  estimación tiene precisión baja se dibujan en gris.

## Value

Un `ggplot`. Guárdalo con
[`guardar_mapa()`](https://miguelmarrios.github.io/contextoMX/reference/guardar_mapa.md).

## Examples

``` r
mapa_rapido("pct_traslado_mas_1h", "Edomex", titulo = "Una hora o m\u00e1s para llegar al trabajo")

mapa_rapido("pct_pob_arboles", "CDMX", paleta = "verde", nivel = "ageb")

mapa_rapido("pct_viv_agua_dentro", "Guerrero", paleta = "agua", anio = 2025)
```
