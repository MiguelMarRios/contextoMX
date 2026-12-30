# Guardar datos para el creador de mapas

Escribe tus datos en el formato que abre el creador de mapas: GeoJSON si
tienen geometría (`sf`) y CSV si son una tabla. Con la clave del
municipio (`cvegeo`) o del estado (`cve_ent`), el creador une la tabla
al mapa sin que tengas que hacer nada más; con coordenadas, dibuja los
puntos.

## Usage

``` r
guardar_para_creador(datos, archivo, mensajes = TRUE)
```

## Arguments

- datos:

  Un data frame o un objeto `sf`.

- archivo:

  Ruta del archivo. La extensión puede omitirse.

- mensajes:

  Si es `TRUE`, dice qué guardó y cómo abrirlo.

## Value

La ruta del archivo, de forma invisible.

## Details

Sirve con las salidas de
[`obtener_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_contexto.md),
[`completar_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/completar_contexto.md)
y
[`comparar_anios()`](https://miguelmarrios.github.io/contextoMX/reference/comparar_anios.md),
y con las estimaciones por estado o municipio de
`hwiseMX::estimar_agua()`, `encuestasMX::estimar()` y
`encuestasMX::estimar_areas()`.

## Examples

``` r
x <- obtener_contexto("Oaxaca", variables = "pct_viv_internet", mensajes = FALSE)
f <- guardar_para_creador(x, tempfile("internet_oaxaca"))
#> ✔ Guardé 570 filas en /tmp/RtmpHw0U0Y/internet_oaxaca1d1f26d61b07.csv: se une
#>   por municipio.
#> ℹ Ábrelo en el creador de mapas con Abrir archivo, o arrástralo al mapa.
readLines(f, 3)
#> [1] "\"cve_ent\",\"nombre_estado\",\"cve_mun\",\"cvegeo\",\"nombre_municipio\",\"pct_viv_internet\""
#> [2] "\"20\",\"Oaxaca\",\"001\",\"20001\",\"Abejones\",7.87"                                         
#> [3] "\"20\",\"Oaxaca\",\"002\",\"20002\",\"Acatlán de Pérez Figueroa\",28.44"                       
```
