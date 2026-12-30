# Mapa de flujos de trabajo

Dibuja como arcos los flujos más grandes entre municipios, sobre los
límites municipales, con grosor y color según el número de personas.

## Usage

``` r
mapa_flujos(
  flujos,
  n = 50,
  estado = NULL,
  titulo = NULL,
  subtitulo = NULL,
  firma = NULL
)
```

## Arguments

- flujos:

  Una tabla de
  [`obtener_flujos()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_flujos.md).

- n:

  Cuántos flujos dibujar, de los más grandes.

- estado:

  Estados que se dibujan de fondo. Por omisión, los que tocan los
  flujos.

- titulo, subtitulo:

  Textos. Hay unos por omisión.

- firma:

  Texto al pie, como tu nombre o tu cuenta.

## Value

Un `ggplot`. Guárdalo con
[`guardar_mapa()`](https://miguelmarrios.github.io/contextoMX/reference/guardar_mapa.md).

## Examples

``` r
f <- obtener_flujos(origen = "Edomex", destino = "CDMX", mensajes = FALSE)
mapa_flujos(f, n = 40)
```
