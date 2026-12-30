# Censo 2020 por AGEB o por manzana urbana, de cualquier estado

Descarga los resultados por AGEB y manzana urbana del Censo 2020 y los
deja limpios: 33 variables en porcentajes o promedios, con nombres
claros. Cubre las localidades urbanas de todo el país (64,313 AGEB). Los
archivos se guardan en tu computadora la primera vez; cambia la carpeta
con `options(contextoMX.carpeta = "ruta")`.

## Usage

``` r
censo_local(
  estado = NULL,
  municipio = NULL,
  nivel = c("ageb", "manzana"),
  mensajes = TRUE
)
```

## Arguments

- estado:

  Uno o varios estados. Con `NULL`, todo el país.

- municipio:

  Opcional: nombres o claves de municipios.

- nivel:

  `"ageb"` o `"manzana"`.

- mensajes:

  Si es `TRUE`, resume qué trae la tabla.

## Value

Un data frame con una fila por AGEB (`cvegeo` de 13 caracteres) o
manzana (16) y las columnas `poblacion`, `viviendas` y las variables. El
atributo `"variables"` las describe.

## Details

El INEGI oculta con un asterisco los conteos de 1 o 2. En las manzanas
se usa 1.3, su valor medio; las que tienen 1 o 2 viviendas se quedan sin
dato. Por eso el porcentaje de una manzana con pocas viviendas es
aproximado.

## See also

[`poligonos_locales()`](https://miguelmarrios.github.io/contextoMX/reference/poligonos_locales.md),
[`mapa_local()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_local.md)
y `encuestasMX::estimar_local()`.

## Examples

``` r
if (FALSE) { # interactive()
a <- censo_local("CDMX")
attr(a, "variables")
censo_local(municipio = "Almoloya del R\u00edo", estado = "Edomex", nivel = "manzana")
}
```
