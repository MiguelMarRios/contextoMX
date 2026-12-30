# Probar si un resultado depende del nivel de agregación

Ajusta la misma regresión lineal con municipios y con AGEB urbanas y
compara los coeficientes estandarizados. Si un efecto cambia de signo o
de tamaño al cambiar la unidad, el resultado depende de cómo se dibujó
el territorio (el problema de la unidad de área modificable) y conviene
reportarlo. Sólo usa variables que existen en los dos niveles; ver
`catalogo_variables(nivel = "ageb")`.

## Usage

``` r
comparar_niveles(
  formula,
  estado = c("CDMX", "Edomex"),
  ponderar = TRUE,
  mensajes = TRUE
)
```

## Arguments

- formula:

  Fórmula con variables de los dos catálogos, por ejemplo
  `pct_pob_arboles ~ escolaridad_promedio + densidad`.

- estado:

  Estados con nivel AGEB: Ciudad de México, Estado de México o ambos.

- ponderar:

  Si es `TRUE`, pondera cada unidad por su población.

- mensajes:

  Si es `TRUE`, resume qué tan estable es el resultado.

## Value

Un data frame con un renglón por variable explicativa: `beta_municipio`,
`beta_ageb` (coeficientes estandarizados), `diferencia` y `mismo_signo`.
El atributo `"ajuste"` trae el número de unidades y la R² de cada nivel.

## Examples

``` r
comparar_niveles(pct_pob_arboles ~ escolaridad_promedio + densidad)
#> ✔ Mismo modelo con 141 municipios (R² = 0.71) y 6,360 AGEB (R² = 0.23).
#> ℹ Ningún efecto cambia de signo. Revisa la columna diferencia para ver cuánto
#>   cambia su tamaño.
#> ℹ Una correlación entre áreas no dice nada de las personas: cuidado con la
#>   falacia ecológica.
#>               variable beta_municipio beta_ageb diferencia mismo_signo
#> 1 escolaridad_promedio          0.692     0.430     -0.262        TRUE
#> 2             densidad          0.456     0.229     -0.227        TRUE
```
