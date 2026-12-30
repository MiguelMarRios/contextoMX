# Polígonos municipales

Límites de los municipios de `contexto_municipal`, simplificados para
mapas (no para medir áreas: para eso usa `superficie_km2`). Los
municipios que perdieron territorio cuando se crearon otros después del
Censo tienen aquí su límite de 2020. Para la geografía de 2025, con los
2,478 municipios, usa `obtener_contexto(anio = 2025, geometria = TRUE)`.

## Usage

``` r
municipios_geo
```

## Format

Un objeto `sf` en EPSG:4326 con `cvegeo` y la geometría.

## Source

INEGI, Marco Geoestadístico de diciembre de 2025 y, donde cambió el
límite, Marco Geoestadístico 2020. Se genera con `data-raw/geografia.R`.
