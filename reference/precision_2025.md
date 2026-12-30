# Precisión de las cifras municipales de 2025

El coeficiente de variación de cada estimación de
[contexto_municipal_2025](https://miguelmarrios.github.io/contextoMX/reference/contexto_municipal_2025.md),
calculado con los estratos y las unidades primarias de muestreo de cada
municipio.

## Usage

``` r
precision_2025
```

## Format

Un data frame con `cvegeo`, `variable`, `cv` (en %; 0 si el municipio se
censó completo, `NA` si la estimación es cero) y `n_muestra` (personas o
viviendas en la muestra).

## Source

Ver
[contexto_municipal_2025](https://miguelmarrios.github.io/contextoMX/reference/contexto_municipal_2025.md).

## Details

El INEGI considera alta una precisión con coeficiente menor a 15 %,
moderada entre 15 y 30, y baja de 30 en adelante. Los porcentajes muy
pequeños suelen tener coeficientes altos aunque su error en puntos sea
chico.

## Examples

``` r
subset(precision_2025, cvegeo == "20067" & cv > 15)
#>       cvegeo                  variable    cv n_muestra
#> 22626  20067      pct_afrodescendiente 16.08     21432
#> 22642  20067 pct_viv_sin_agua_entubada 16.91      6484
```
