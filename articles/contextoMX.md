# De una tabla a un mapa

Tienes una tabla con municipios y quieres saber cómo es cada lugar, si
ha cambiado y verlo en un mapa. Éste es el camino completo.

``` r

library(contextoMX)
```

## 1. Elegir la variable

``` r

v <- catalogo_variables("vivienda", anio = 2025)
v[, c("variable", "descripcion", "unidad")]
#>                     variable
#> 1                  viviendas
#> 2     ocupantes_por_vivienda
#> 3      pct_viv_agua_entubada
#> 4            pct_viv_drenaje
#> 5           pct_viv_internet
#> 6        pct_viv_computadora
#> 7               pct_viv_auto
#> 8        pct_viv_agua_dentro
#> 9  pct_viv_sin_agua_entubada
#> 10       pct_viv_piso_tierra
#>                                                   descripcion         unidad
#> 1                            Viviendas particulares habitadas      viviendas
#> 2                                      Ocupantes por vivienda       personas
#> 3  Viviendas con agua entubada en la vivienda o en el terreno % de viviendas
#> 4                                       Viviendas con drenaje % de viviendas
#> 5                                      Viviendas con internet % de viviendas
#> 6                 Viviendas con computadora, laptop o tableta % de viviendas
#> 7                         Viviendas con automóvil o camioneta % de viviendas
#> 8           Viviendas con agua entubada dentro de la vivienda % de viviendas
#> 9                                 Viviendas sin agua entubada % de viviendas
#> 10                               Viviendas con piso de tierra % de viviendas
```

El catálogo dice también el método y la fuente de cada una. Conviene
leerlos: “agua entubada” y “agua entubada dentro de la vivienda” no
miden lo mismo.

## 2. Pegarla a tus datos

``` r

encuesta <- data.frame(municipio = c("Toluca", "LERMA", "San Mateo Atenco", "Almoloya del Rio"),
                       entidad = "Edomex", casos = c(80, 35, 28, 15))
completar_contexto(encuesta, variables = "pct_viv_agua_dentro", anio = 2025)
#> ℹ Usando la columna municipio y el estado de entidad.
#> ℹ Revisando 4 municipios distintos.
#> ✔ Se corrigieron 2: “LERMA → Lerma” y “Almoloya del Rio → Almoloya del Río”
#> ✔ Columnas agregadas: cve_ent, nombre_estado, cve_mun, cvegeo,
#>   nombre_municipio.
#> ✔ Agregué 1 variable de contexto.
#>   cve_ent nombre_estado cve_mun cvegeo nombre_municipio        municipio
#> 1      15        México     106  15106           Toluca           Toluca
#> 2      15        México     051  15051            Lerma            LERMA
#> 3      15        México     076  15076 San Mateo Atenco San Mateo Atenco
#> 4      15        México     006  15006 Almoloya del Río Almoloya del Rio
#>   entidad casos pct_viv_agua_dentro
#> 1  Edomex    80               83.04
#> 2  Edomex    35               82.06
#> 3  Edomex    28               82.06
#> 4  Edomex    15               73.11
```

## 3. Preguntar si cambió

El Censo no publicó el agua *dentro de la vivienda* de la misma forma,
así que aquí se compara la entubada, que sí se mide igual en los dos
años; si pides una que no, la función se detiene. Además, la cifra de
2020 es un censo y la de 2025, una encuesta. Una diferencia chica puede
ser sólo error de muestreo; `significativo` lo dice.

``` r

x <- comparar_anios("pct_viv_agua_entubada", "Edomex", mensajes = FALSE)
table(x$significativo)
#> 
#> FALSE  TRUE 
#>    40    85
head(x[x$significativo %in% TRUE, c("nombre_municipio", "y2020", "y2025", "cambio")], 4)
#>          nombre_municipio y2020 y2025 cambio
#> 1               Zacualpan 81.70 94.49  12.79
#> 2 San Felipe del Progreso 79.83 91.47  11.64
#> 3                Tezoyuca 69.82 78.36   8.54
#> 4                Luvianos 84.81 93.10   8.29
```

## 4. Hacer el mapa

``` r

mapa_rapido("pct_viv_agua_dentro", "Edomex", paleta = "agua", anio = 2025)
```

![](contextoMX_files/figure-html/unnamed-chunk-6-1.png)

Con
[`guardar_mapa()`](https://miguelmarrios.github.io/contextoMX/reference/guardar_mapa.md)
sale en el tamaño de cada red social. Si quieres moverle con el ratón
(tipografía, mapa de calles, clústeres, cuadrícula), guárdalo para el
creador de mapas y ábrelo ahí:

``` r

f <- guardar_para_creador(x, file.path(tempdir(), "cambio_agua"))
#> ✔ Guardé 125 filas en /tmp/RtmpgrZQMd/cambio_agua.csv: se une por municipio.
#> ℹ Ábrelo en el creador de mapas con Abrir archivo, o arrástralo al mapa.
```

## Qué cuidar

- Una relación entre municipios no es una relación entre personas.
  [`comparar_niveles()`](https://miguelmarrios.github.io/contextoMX/reference/comparar_niveles.md)
  ajusta el mismo modelo en municipios y en AGEB para ver si el
  resultado depende de la escala.
- En 2025, los municipios con coeficiente de variación mayor a 30 %
  salen en gris en los mapas. No los rellenes.
