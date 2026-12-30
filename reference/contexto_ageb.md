# Contexto por AGEB urbana

Una fila por AGEB urbana de la Ciudad de México y del Estado de México,
con las variables de `catalogo_variables(nivel = "ageb")`.

## Usage

``` r
contexto_ageb
```

## Format

Un data frame con `cvegeo` (13 caracteres: entidad, municipio, localidad
y AGEB), `cve_ent`, `nombre_estado`, `cve_mun`, `cvegeo_mun`,
`nombre_municipio` y las variables del catálogo AGEB.

## Source

INEGI, Censo 2020 (resultados por AGEB y entorno urbano) y DENUE de
noviembre de 2026. Se genera con `data-raw/ageb.R`.
