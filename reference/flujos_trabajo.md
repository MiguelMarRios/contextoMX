# Flujos de trabajo entre municipios

Personas que viven en un municipio y trabajan en otro, estimadas con el
cuestionario ampliado del Censo 2020. Úsala con
[`obtener_flujos()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_flujos.md).

## Usage

``` r
flujos_trabajo
```

## Format

Un data frame con una fila por par origen-destino:

- origen, nombre_origen, estado_origen:

  Municipio donde viven.

- destino, nombre_destino, estado_destino:

  Municipio donde trabajan.

- personas:

  Personas estimadas (suma del factor de expansión).

- casos:

  Personas en la muestra; con menos de 30 la estimación es frágil.

- pct_de_ocupados_origen:

  Porcentaje de los ocupados del origen con lugar de trabajo declarado.

Quedan fuera quienes trabajan en su propio municipio, en otro país o sin
municipio especificado (ver `pct_destino_no_especificado`).

## Source

INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado. Se
genera con `data-raw/contexto.R`.
