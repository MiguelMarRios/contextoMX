# Contexto municipal de 2025

Una fila por cada uno de los 2,478 municipios de 2025, con las variables
de `catalogo_variables(anio = 2025)`, estimadas con la Encuesta
Intercensal. Es una encuesta: cada cifra tiene error de muestreo, que
está en
[precision_2025](https://miguelmarrios.github.io/contextoMX/reference/precision_2025.md).

## Usage

``` r
contexto_municipal_2025
```

## Format

Un data frame con `cve_ent`, `nombre_estado`, `cve_mun`, `cvegeo`,
`nombre_municipio` y las variables del catálogo.

## Source

INEGI, Encuesta Intercensal 2025. Se genera con
`data-raw/intercensal2025.R`.

## Details

En siete municipios los microdatos sólo traen población, sexo, edad y
viviendas; lo demás queda en `NA`.
