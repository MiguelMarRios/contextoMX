# Contexto municipal

Una fila por municipio o alcaldía de los 2,469 del Censo 2020, con todas
las variables de
[`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).

## Usage

``` r
contexto_municipal
```

## Format

Un data frame de 2,469 filas con `cve_ent`, `nombre_estado`, `cve_mun`,
`cvegeo`, `nombre_municipio` y las variables del catálogo.

## Source

Ver la columna `fuente` de
[`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).
Se genera con `data-raw/contexto.R`.

## Examples

``` r
head(contexto_municipal[, 1:8])
#>   cve_ent  nombre_estado cve_mun cvegeo    nombre_municipio poblacion
#> 1      01 Aguascalientes     001  01001      Aguascalientes    948990
#> 2      01 Aguascalientes     002  01002            Asientos     51536
#> 3      01 Aguascalientes     003  01003            Calvillo     58250
#> 4      01 Aguascalientes     004  01004               Cosío     17000
#> 5      01 Aguascalientes     005  01005         Jesús María    129929
#> 6      01 Aguascalientes     006  01006 Pabellón de Arteaga     47646
#>   pct_mujeres pct_60_y_mas
#> 1       51.31        10.85
#> 2       50.98         9.11
#> 3       50.96        13.44
#> 4       51.22         9.49
#> 5       50.57         7.55
#> 6       50.94         9.40
```
