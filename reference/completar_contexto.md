# Agregar contexto a tus datos

Une las variables de contexto municipal a cualquier tabla que traiga
municipio, estado o clave, aunque vengan mal escritos: primero los
limpia con
[`territorioMX::completar_territorio()`](https://rdrr.io/pkg/territorioMX/man/completar_territorio.html).
Sirve para encuestas de hogares como la ENSANUT o la ENIGH, que
identifican el municipio.

## Usage

``` r
completar_contexto(
  datos,
  municipio = NULL,
  estado = NULL,
  clave = NULL,
  temas = NULL,
  variables = NULL,
  anio = 2020,
  mensajes = TRUE
)
```

## Arguments

- datos:

  Un data frame.

- municipio, estado, clave:

  Columnas con el municipio, el estado o la clave de cinco dígitos. Son
  opcionales: se buscan por nombre.

- temas:

  Temas de
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).
  Con `NULL`, todos.

- variables:

  Variables concretas. Con `NULL`, todas las de los temas.

- anio:

  `2020` (Censo y otras fuentes) o `2025` (Encuesta Intercensal: menos
  variables, pero cinco años más recientes y con los 2,478 municipios
  actuales). Las cifras de 2025 son estimaciones de una muestra; su
  precisión está en
  [precision_2025](https://miguelmarrios.github.io/contextoMX/reference/precision_2025.md).

- mensajes:

  Si es `TRUE`, explica qué trae la tabla.

## Value

`datos` con las claves del INEGI al principio y las variables de
contexto al final. Las filas sin municipio reconocido quedan con `NA`.

## Examples

``` r
encuesta <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN"), entidad = "CDMX",
                       hogares = c(120, 85))
completar_contexto(encuesta, temas = "traslados")
#> ℹ Usando la columna alcaldia y el estado de entidad.
#> ℹ Revisando 2 municipios distintos.
#> ✔ Se corrigió 1: “COYOACAN → Coyoacán”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio.
#> ✔ Agregué 9 variables de contexto.
#>   cve_ent    nombre_estado cve_mun cvegeo nombre_municipio   alcaldia entidad
#> 1      09 Ciudad de México     007  09007       Iztapalapa Iztapalapa    CDMX
#> 2      09 Ciudad de México     003  09003         Coyoacán   COYOACAN    CDMX
#>   hogares ocupados_censo pct_trabaja_otro_municipio pct_trabaja_otra_entidad
#> 1     120         818583                      39.37                     5.07
#> 2      85         291632                      39.70                     2.98
#>   pct_traslado_mas_1h pct_transporte_publico pct_a_pie_o_bici pct_auto_o_moto
#> 1               29.21                  43.44            35.80           16.58
#> 2               18.10                  34.40            28.13           32.75
#>   pct_destino_no_especificado pct_estudia_otro_municipio
#> 1                        1.99                      24.30
#> 2                        2.19                      26.32
```
