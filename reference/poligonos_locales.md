# Polígonos de AGEB o manzanas urbanas

Los descarga del Marco Geoestadístico del INEGI, municipio por
municipio, y los guarda en tu computadora.

## Usage

``` r
poligonos_locales(
  estado = NULL,
  municipio = NULL,
  nivel = c("ageb", "manzana"),
  mensajes = TRUE
)
```

## Arguments

- estado, municipio, nivel:

  Como en
  [`censo_local()`](https://miguelmarrios.github.io/contextoMX/reference/censo_local.md).
  Para manzanas conviene pedir sólo los municipios que necesitas.

- mensajes:

  Si es `TRUE`, avisa cuando descarga.

## Value

Un objeto `sf` con `cvegeo` y el polígono.

## Examples

``` r
if (FALSE) { # interactive()
poligonos_locales("CDMX", "Iztapalapa", "manzana")
}
```
