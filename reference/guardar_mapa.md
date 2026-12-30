# Guardar un mapa en tamaño para redes

Guardar un mapa en tamaño para redes

## Usage

``` r
guardar_mapa(
  mapa,
  archivo,
  formato = c("cuadrado", "retrato", "historia", "horizontal")
)
```

## Arguments

- mapa:

  Un mapa de
  [`mapa_rapido()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_rapido.md)
  u otro `ggplot`.

- archivo:

  Ruta del PNG.

- formato:

  `"cuadrado"` (1080 x 1080, Instagram), `"retrato"` (1080 x 1350),
  `"historia"` (1080 x 1920) u `"horizontal"` (1600 x 900, X y
  presentaciones).

## Value

La ruta del archivo, de forma invisible.

## Examples

``` r
f <- tempfile(fileext = ".png")
guardar_mapa(mapa_rapido("densidad", estado = "CDMX"), f, "cuadrado")
#> ✔ Guardé /tmp/RtmpHw0U0Y/file1d1f2eb20412.png (1080 × 1080 px).
```
