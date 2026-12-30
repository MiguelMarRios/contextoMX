# Mapa por AGEB o por manzana

Dibuja cualquier tabla con clave de AGEB o manzana: la de
[`censo_local()`](https://miguelmarrios.github.io/contextoMX/reference/censo_local.md)
o la de `encuestasMX::estimar_local()`. En esta última, las áreas
marcadas como `"no publicar"` van en gris.

## Usage

``` r
mapa_local(
  datos,
  variable = "estimacion",
  titulo = NULL,
  subtitulo = NULL,
  fuente = NULL,
  unidad = NULL,
  paleta = "calor",
  clases = 5,
  ocultar = TRUE
)
```

## Arguments

- datos:

  Tabla con `cvegeo` de 13 (AGEB) o 16 caracteres (manzana).

- variable:

  Columna que se dibuja.

- titulo, subtitulo, fuente, unidad:

  Textos.

- paleta, clases:

  Como en
  [`mapa_rapido()`](https://miguelmarrios.github.io/contextoMX/reference/mapa_rapido.md).

- ocultar:

  Si es `TRUE`, deja en gris lo que `estimar_local()` marca como
  `"no publicar"`.

## Value

Un `ggplot`.

## Examples

``` r
if (FALSE) { # interactive()
a <- censo_local("CDMX", "Iztapalapa", "manzana")
mapa_local(a, "pct_viv_cisterna", titulo = "Viviendas con cisterna", paleta = "agua")
}
```
