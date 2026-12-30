
<!-- README.md is generated from README.Rmd. Edit that file. -->

# contextoMX <a href="https://github.com/MiguelMarRios/contextoMX"><img src="man/figures/logo.png" align="right" height="139" alt="contextoMX" /></a>

English \| [Español](README.es.md)

<!-- badges: start -->

[![R-CMD-check](https://github.com/MiguelMarRios/contextoMX/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MiguelMarRios/contextoMX/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

Clean context variables for Mexican municipalities, in a single table.

Describing the surroundings of a household or a neighborhood means
combining the census, the business directory (DENUE), the official
boundaries and the marginalization index, each with its own codes, years
and traps. `contextoMX` has done that: every variable is computed at the
right level, documented with its source and method, and ready to join to
your data.

It covers all 2,469 municipalities in the country, a finer level (urban
census tracts, or AGEBs) for Mexico City and the State of Mexico, and a
table of commuting flows between municipalities.

Function names, messages and documentation are in Spanish.

## Installation

``` r
# install.packages("pak")
pak::pak("MiguelMarRios/contextoMX")
```

## How it works

``` r
library(contextoMX)

catalogo_variables("traslados")[, c("variable", "descripcion", "unidad")]
#>                      variable                                                descripcion
#> 1              ocupados_censo            Personas ocupadas que declararon dónde trabajan
#> 2  pct_trabaja_otro_municipio         Ocupados que trabajan en otro municipio o alcaldía
#> 3    pct_trabaja_otra_entidad                       Ocupados que trabajan en otro estado
#> 4         pct_traslado_mas_1h Ocupados que tardan más de una hora en llegar a su trabajo
#> 5      pct_transporte_publico          Ocupados que van al trabajo en transporte público
#> 6            pct_a_pie_o_bici           Ocupados que van al trabajo a pie o en bicicleta
#> 7             pct_auto_o_moto          Ocupados que van al trabajo en auto o motocicleta
#> 8 pct_destino_no_especificado             Ocupados sin municipio de trabajo especificado
#> 9  pct_estudia_otro_municipio      Estudiantes que estudian en otro municipio o alcaldía
#>                      unidad
#> 1      personas (estimadas)
#> 2             % de ocupados
#> 3             % de ocupados
#> 4 % de quienes se trasladan
#> 5 % de quienes se trasladan
#> 6 % de quienes se trasladan
#> 7 % de quienes se trasladan
#> 8             % de ocupados
#> 9          % de estudiantes
```

Add context to your survey, even if the names are misspelled:

``` r
encuesta <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN", "Toluca", "zapopan"),
                       entidad = c("CDMX", "CDMX", "Edomex", "Jal."),
                       hogares = c(120, 85, 60, 40))

completar_contexto(encuesta, variables = c("densidad", "pct_traslado_mas_1h", "pct_pob_arboles"))
#> ℹ Usando la columna alcaldia y el estado de entidad.
#> ℹ Revisando 4 municipios distintos.
#> ✔ Se corrigieron 2: “COYOACAN → Coyoacán” y “zapopan → Zapopan”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo, nombre_municipio.
#> ✔ Agregué 3 variables de contexto.
#>   cve_ent    nombre_estado cve_mun cvegeo nombre_municipio   alcaldia entidad hogares
#> 1      09 Ciudad de México     007  09007       Iztapalapa Iztapalapa    CDMX     120
#> 2      09 Ciudad de México     003  09003         Coyoacán   COYOACAN    CDMX      85
#> 3      15           México     106  15106           Toluca     Toluca  Edomex      60
#> 4      14          Jalisco     120  14120          Zapopan    zapopan    Jal.      40
#>   densidad pct_pob_arboles pct_traslado_mas_1h
#> 1  16311.4           22.80               29.21
#> 2  11458.8           36.58               18.10
#> 3   2145.3            4.24               11.46
#> 4   1285.4           37.27               11.10
```

See who commuts where:

``` r
obtener_flujos(origen = "Edomex", destino = "CDMX")[1:5, c("nombre_origen", "nombre_destino", "personas", "casos")]
#> ✔ 413 flujos con 848,882 personas que trabajan fuera de su municipio.
#> ℹ Estimaciones de la muestra del Censo 2020: con menos de 30 casos, tómalas con cuidado.
#> ℹ No incluye a quien no dijo su municipio de trabajo (variable
#>   pct_destino_no_especificado).
#>         nombre_origen    nombre_destino personas casos
#> 1 Ecatepec de Morelos        Cuauhtémoc    40014   525
#> 2 Ecatepec de Morelos Gustavo A. Madero    37192   497
#> 3      Nezahualcóyotl        Cuauhtémoc    30108   508
#> 4 Naucalpan de Juárez    Miguel Hidalgo    26158   515
#> 5      Nezahualcóyotl        Iztapalapa    20270   347
```

Or go down to census tracts in the metropolitan area:

``` r
ageb <- obtener_contexto("CDMX", temas = "entorno", nivel = "ageb", mensajes = FALSE)
summary(ageb$pct_pob_arboles)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max.    NA's 
#>   0.000   3.655  28.735  36.472  65.430 100.000     137
```

### 2025 data

With `anio = 2025` you use the Intercensal Survey instead of the census.
It has fewer variables, but they are five years newer and cover the
2,478 current municipalities. Because it is a survey, the package tells
you how precise each figure is:

``` r
r <- obtener_contexto("Guerrero", variables = c("pct_viv_agua_dentro", "pct_afrodescendiente"), anio = 2025)
#> ✔ 85 municipios de 1 estado y 2 variables.
#> ! 11 estimaciones tienen precisión baja (coeficiente de variación mayor a 30 %).
#> ℹ Míralas en `precision_2025`.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
```

`comparar_anios()` shows what changed since the census and whether the
change exceeds sampling error:

``` r
x <- comparar_anios("pct_viv_internet", "Chiapas")
#> ✔ De 123 municipios, 123 suben, 0 bajan y en 0 el cambio cabe en el error de muestreo
#>   (confianza de 90 %).
head(x[, c("nombre_municipio", "y2020", "y2025", "cambio", "significativo")], 4)
#>    nombre_municipio y2020 y2025 cambio significativo
#> 1 Bejucal de Ocampo 10.47 79.38  68.91          TRUE
#> 2          Siltepec  6.24 67.01  60.77          TRUE
#> 3          Tenejapa  1.16 59.78  58.62          TRUE
#> 4    Francisco León  5.63 64.14  58.51          TRUE
```

### Maps

Make a map that is ready to publish:

``` r
m <- mapa_rapido("pct_traslado_mas_1h", "Edomex", titulo = "Una hora o más para llegar al trabajo",
                 firma = "Tu nombre")
guardar_mapa(m, "traslados.png", "retrato")   # 1080 x 1350, para Instagram
```

<img src="man/figures/README-traslados.png" width="420" alt="Map of workers who take more than one hour to get to work">

``` r
mapa_flujos(obtener_flujos("Edomex", "CDMX"), n = 40)
mapa_rapido("pct_pob_arboles", "CDMX", paleta = "verde", nivel = "ageb")
mapa_rapido("pct_viv_agua_dentro", "Guerrero", paleta = "agua", anio = 2025)   # en gris, lo poco preciso
```

## What it contains

| Topic | Variables | Source |
|----|----|----|
| Population | schooling, age, disability, indigenous language, health coverage; in 2025, Afro-descendant population | 2020 Census and 2025 Intercensal Survey |
| Housing | piped water, drainage, internet, computer, car, bicycle; in 2025, dirt floors | 2020 Census and 2025 Intercensal Survey |
| Territory | area and density | 2025 Geostatistical Framework |
| Urban environment | trees, sidewalks, lighting, ramps, paving, public transport, bike lanes and street vending on the street | 2020 Census, urban environment |
| Services | basic schools, clinics and hospitals, childcare centers | DENUE 2026 |
| Culture and sports | museums, libraries, theaters, sports clubs | DENUE 2026 |
| Commuting | working or studying in another municipality, trips over one hour, mode of transport | 2020 Census long form and 2025 Intercensal Survey |
| Marginalization | index and level | CONAPO 2020 |
| Flows | people who live in one municipality and work in another (81 thousand pairs) | 2020 Census long form |

`catalogo_variables()` says where each number comes from and how it was
computed.

## Any census tract or block in the country

`censo_local()` downloads the 2020 Census by urban census tract (AGEB)
or block, for any state or municipality: 33 clean variables, ready to
map.

``` r
censo <- censo_local("CDMX", "Iztapalapa", nivel = "manzana")
mapa_local(censo, "pct_viv_cisterna", paleta = "agua")
```

## Limitations

- **Commuting data come from the census sample**, weighted.
  `pct_destino_no_especificado` tells you what share of workers commute
  with no destination recorded: use it to judge each flow.
- **DENUE counts establishments**, public and private, not their size or
  quality.
- **Rates use the 2020 population** even though DENUE is from 2026.
- **Flows only count people who named the municipality where they
  work.** In the State of Mexico, about a third of those who work in the
  capital did not name the borough.
- **The urban environment variables describe the street, not the
  neighborhood.** `pct_pob_arboles` is the population whose block has
  trees or palms on every surrounding street; it does not measure parks.
- **Municipalities created after 2020** (nine) only have data with
  `anio = 2025`. Each year uses its own boundaries, and
  `comparar_anios()` leaves out those whose territory changed.
- **The 2025 population covers private dwellings only**, so do not
  subtract it from the census total.

## Sources

INEGI: 2020 Population and Housing Census (locality results, census
tract results, long form and urban environment), 2025 Intercensal
Survey, DENUE (November 2026) and Geostatistical Framework (2020 and
December 2025). CONAPO: 2020 marginalization index by municipality.
Codes and names from
[territorioMX](https://github.com/MiguelMarRios/territorioMX).

Package written with help from Claude, an AI model by Anthropic; the
author reviewed the code and the results.

## Credit

Created by Miguel Ángel Martínez Ríos ([ORCID 0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Free to use, adapt and share**, also in paid work, under the [AGPL-3](LICENSE.md): keep the author's credit, and if you distribute a tool built on this code, or offer it online, publish its source code under the same licence.
- **Closed products:** if you do not want to publish your code, write to p42538@correo.uia.mx for a commercial licence.
- **Names and logos** are not covered by the licence: do not use them for your own product or to suggest endorsement.
- **Data** belong to the institutions that produced them. Credit them too.

If you use it in an article, report, map, class or news story, cite it as:

> Martínez Ríos, M. Á. (2026). *contextoMX: Censo, entorno urbano, traslados y mapas por municipio, AGEB y manzana* (version 0.5.2). https://github.com/MiguelMarRios/contextoMX

Cite the institution that produced the data too.
