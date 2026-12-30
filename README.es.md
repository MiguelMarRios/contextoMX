# contextoMX

[English](https://miguelmarrios.github.io/contextoMX/README.md) \|
Español

[![R-CMD-check](https://github.com/MiguelMarRios/contextoMX/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MiguelMarRios/contextoMX/actions/workflows/R-CMD-check.yaml)

Variables de contexto limpias para municipios de México, en una sola
tabla.

Para describir el entorno de un hogar o de una colonia hay que juntar el
Censo, el DENUE, el Marco Geoestadístico y el CONAPO, cada uno con sus
claves, sus años y sus trampas. `contextoMX` ya lo hizo: cada variable
está calculada al nivel adecuado, documentada con su fuente y su método,
y lista para unirse a tus datos.

Cubre los 2,469 municipios del país, con un nivel más fino, por AGEB
urbana, para la Ciudad de México y el Estado de México, y una tabla de
flujos de trabajo entre municipios.

## Instalación

``` r

# install.packages("pak")
pak::pak("MiguelMarRios/contextoMX")
```

## Así funciona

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

Agrega el contexto a tu encuesta, aunque los nombres vengan mal
escritos:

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

Mira quién va a trabajar a dónde:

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

O baja a nivel AGEB en la zona metropolitana:

``` r

ageb <- obtener_contexto("CDMX", temas = "entorno", nivel = "ageb", mensajes = FALSE)
summary(ageb$pct_pob_arboles)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max.    NA's 
#>   0.000   3.655  28.735  36.472  65.430 100.000     137
```

### Datos de 2025

Con `anio = 2025` usas la Encuesta Intercensal en lugar del Censo. Trae
menos variables, pero son cinco años más recientes y cubren los 2,478
municipios actuales. Como es una encuesta, el paquete te dice qué tan
precisa es cada cifra:

``` r

r <- obtener_contexto("Guerrero", variables = c("pct_viv_agua_dentro", "pct_afrodescendiente"), anio = 2025)
#> ✔ 85 municipios de 1 estado y 2 variables.
#> ! 11 estimaciones tienen precisión baja (coeficiente de variación mayor a 30 %).
#> ℹ Míralas en `precision_2025`.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
```

[`comparar_anios()`](https://miguelmarrios.github.io/contextoMX/reference/comparar_anios.md)
dice qué cambió desde el Censo y si el cambio rebasa el error de
muestreo:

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

### Mapas

Y haz un mapa listo para publicar:

``` r

m <- mapa_rapido("pct_traslado_mas_1h", "Edomex", titulo = "Una hora o más para llegar al trabajo",
                 firma = "Tu nombre")
guardar_mapa(m, "traslados.png", "retrato")   # 1080 x 1350, para Instagram
```

![Mapa de ocupados que tardan más de una hora en llegar al
trabajo](reference/figures/README-traslados.png)

``` r

mapa_flujos(obtener_flujos("Edomex", "CDMX"), n = 40)
mapa_rapido("pct_pob_arboles", "CDMX", paleta = "verde", nivel = "ageb")
mapa_rapido("pct_viv_agua_dentro", "Guerrero", paleta = "agua", anio = 2025)   # en gris, lo poco preciso
```

## Qué trae

| Tema | Variables | Fuente |
|----|----|----|
| Población | escolaridad, edad, discapacidad, lengua indígena, afiliación a salud; en 2025, población afrodescendiente | Censo 2020 e Intercensal 2025 |
| Vivienda | agua entubada, drenaje, internet, computadora, auto, bicicleta; en 2025, piso de tierra | Censo 2020 e Intercensal 2025 |
| Territorio | superficie y densidad | Marco Geoestadístico 2025 |
| Entorno urbano | árboles, banquetas, alumbrado, rampas, pavimento, transporte colectivo, ciclovía y comercio ambulante en la calle | Censo 2020, entorno urbano |
| Servicios | escuelas de educación básica, consultorios y hospitales, guarderías | DENUE 2026 |
| Cultura y deporte | museos, bibliotecas, teatros, clubes deportivos | DENUE 2026 |
| Traslados | trabajar o estudiar en otro municipio, más de una hora, medio de transporte | Censo 2020, cuestionario ampliado, e Intercensal 2025 |
| Marginación | índice y grado | CONAPO 2020 |
| Flujos | personas que viven en un municipio y trabajan en otro (81 mil pares) | Censo 2020, cuestionario ampliado |

[`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md)
dice de dónde sale cada número y cómo se calculó.

## Cualquier AGEB o manzana del país

[`censo_local()`](https://miguelmarrios.github.io/contextoMX/reference/censo_local.md)
descarga el Censo 2020 por AGEB o manzana urbana de cualquier estado o
municipio: 33 variables limpias, listas para el mapa.

``` r

censo <- censo_local("CDMX", "Iztapalapa", nivel = "manzana")
mapa_local(censo, "pct_viv_cisterna", paleta = "agua")
```

## Cuidados

- **Los traslados vienen de la muestra del Censo**, ponderada con su
  factor de expansión. `pct_destino_no_especificado` dice qué parte de
  los ocupados trabaja fuera sin municipio de destino registrado: úsalo
  para juzgar la calidad de cada flujo.
- **El DENUE cuenta establecimientos**, públicos y privados, no su
  tamaño ni su calidad.
- **Las tasas usan la población de 2020** aunque el DENUE sea de 2026.
- **Los flujos sólo cuentan a quien dijo su municipio de trabajo.** En
  el Estado de México, cerca de un tercio de quienes trabajan en la
  capital no dijo la alcaldía.
- **El entorno urbano mide la calle, no el barrio.** `pct_pob_arboles`
  es la población cuyas calles alrededor de la manzana tienen todas
  árboles o palmeras; no mide parques. Los polígonos de áreas verdes del
  Marco Geoestadístico vendrán después.
- **Los municipios creados después de 2020** (nueve, en Baja California,
  Campeche, Guerrero, San Luis Potosí y Sinaloa) sólo tienen datos con
  `anio = 2025`. Cada año usa sus propios límites, y
  [`comparar_anios()`](https://miguelmarrios.github.io/contextoMX/reference/comparar_anios.md)
  deja fuera a los que cambiaron de territorio.
- **La población de 2025 es la de viviendas particulares**: no incluye
  viviendas colectivas, así que no la restes de la del Censo.

## Fuentes

INEGI: Censo de Población y Vivienda 2020 (ITER, resultados por AGEB,
cuestionario ampliado y características del entorno urbano), Encuesta
Intercensal 2025, DENUE (noviembre de 2026) y Marco Geoestadístico (2020
y diciembre de 2025). CONAPO: índice de marginación por municipio 2020.
Claves y nombres con
[territorioMX](https://github.com/MiguelMarRios/territorioMX).

Paquete escrito con ayuda de Claude, un modelo de IA de Anthropic; el
autor revisó el código y los resultados.

## Crédito

Hecho por Miguel Ángel Martínez Ríos ([ORCID
0000-0002-6101-4663](https://orcid.org/0000-0002-6101-4663)).

- **Puedes usarlo, adaptarlo y compartirlo**, también en trabajo pagado,
  con la licencia
  [AGPL-3](https://miguelmarrios.github.io/contextoMX/LICENSE.md):
  conserva el crédito del autor y, si distribuyes una herramienta hecha
  con este código o la ofreces por internet, publica su código con la
  misma licencia.
- **Productos cerrados:** si no quieres publicar tu código, escribe a
  <p42538@correo.uia.mx> para acordar una licencia comercial.
- **Los nombres y los logos** no van incluidos en la licencia: no los
  uses para tu propio producto ni para sugerir respaldo.
- **Los datos** son de las instituciones que los produjeron. Dales
  crédito también.

Si lo usas en un artículo, reporte, mapa, clase o nota, cítalo así:

> Martínez Ríos, M. Á. (2026). *contextoMX: Censo, entorno urbano,
> traslados y mapas por municipio, AGEB y manzana* (versión 0.5.2).
> <https://github.com/MiguelMarRios/contextoMX>

Cita también a la institución que produjo los datos.
