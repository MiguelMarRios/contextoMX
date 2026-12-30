#' Contexto municipal
#'
#' Una fila por municipio o alcaldía de los 2,469 del Censo 2020, con todas
#' las variables de [catalogo_variables()].
#'
#' @format Un data frame de 2,469 filas con `cve_ent`, `nombre_estado`,
#'   `cve_mun`, `cvegeo`, `nombre_municipio` y las variables del catálogo.
#' @source Ver la columna `fuente` de [catalogo_variables()]. Se genera con
#'   `data-raw/contexto.R`.
#' @examples
#' head(contexto_municipal[, 1:8])
"contexto_municipal"

#' Polígonos municipales
#'
#' Límites de los municipios de `contexto_municipal`, simplificados para
#' mapas (no para medir áreas: para eso usa `superficie_km2`). Los municipios
#' que perdieron territorio cuando se crearon otros después del Censo tienen
#' aquí su límite de 2020. Para la geografía de 2025, con los 2,478
#' municipios, usa `obtener_contexto(anio = 2025, geometria = TRUE)`.
#'
#' @format Un objeto `sf` en EPSG:4326 con `cvegeo` y la geometría.
#' @source INEGI, Marco Geoestadístico de diciembre de 2025 y, donde cambió
#'   el límite, Marco Geoestadístico 2020. Se genera con `data-raw/geografia.R`.
"municipios_geo"

#' Flujos de trabajo entre municipios
#'
#' Personas que viven en un municipio y trabajan en otro, estimadas con el
#' cuestionario ampliado del Censo 2020. Úsala con [obtener_flujos()].
#'
#' @format Un data frame con una fila por par origen-destino:
#' \describe{
#'   \item{origen, nombre_origen, estado_origen}{Municipio donde viven.}
#'   \item{destino, nombre_destino, estado_destino}{Municipio donde trabajan.}
#'   \item{personas}{Personas estimadas (suma del factor de expansión).}
#'   \item{casos}{Personas en la muestra; con menos de 30 la estimación es frágil.}
#'   \item{pct_de_ocupados_origen}{Porcentaje de los ocupados del origen con lugar de trabajo declarado.}
#' }
#' Quedan fuera quienes trabajan en su propio municipio, en otro país o sin
#' municipio especificado (ver `pct_destino_no_especificado`).
#' @source INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado.
#'   Se genera con `data-raw/contexto.R`.
"flujos_trabajo"

#' Contexto por AGEB urbana
#'
#' Una fila por AGEB urbana de la Ciudad de México y del Estado de México,
#' con las variables de `catalogo_variables(nivel = "ageb")`.
#'
#' @format Un data frame con `cvegeo` (13 caracteres: entidad, municipio,
#'   localidad y AGEB), `cve_ent`, `nombre_estado`, `cve_mun`, `cvegeo_mun`,
#'   `nombre_municipio` y las variables del catálogo AGEB.
#' @source INEGI, Censo 2020 (resultados por AGEB y entorno urbano) y DENUE
#'   de noviembre de 2026. Se genera con `data-raw/ageb.R`.
"contexto_ageb"

#' Polígonos de AGEB urbanas
#'
#' Límites de las AGEB urbanas de `contexto_ageb`, simplificados para mapas.
#' Unas pocas AGEB de 2020 cambiaron en el Marco 2025 y no tienen polígono.
#'
#' @format Un objeto `sf` en EPSG:4326 con `cvegeo` y la geometría.
#' @source INEGI, Marco Geoestadístico, diciembre de 2025.
"ageb_geo"

#' Contexto municipal de 2025
#'
#' Una fila por cada uno de los 2,478 municipios de 2025, con las variables
#' de `catalogo_variables(anio = 2025)`, estimadas con la Encuesta
#' Intercensal. Es una encuesta: cada cifra tiene error de muestreo, que está
#' en [precision_2025].
#'
#' En siete municipios los microdatos sólo traen población, sexo, edad y
#' viviendas; lo demás queda en `NA`.
#'
#' @format Un data frame con `cve_ent`, `nombre_estado`, `cve_mun`, `cvegeo`,
#'   `nombre_municipio` y las variables del catálogo.
#' @source INEGI, Encuesta Intercensal 2025. Se genera con
#'   `data-raw/intercensal2025.R`.
"contexto_municipal_2025"

#' Precisión de las cifras municipales de 2025
#'
#' El coeficiente de variación de cada estimación de
#' [contexto_municipal_2025], calculado con los estratos y las unidades
#' primarias de muestreo de cada municipio.
#'
#' El INEGI considera alta una precisión con coeficiente menor a 15 %,
#' moderada entre 15 y 30, y baja de 30 en adelante. Los porcentajes muy
#' pequeños suelen tener coeficientes altos aunque su error en puntos sea
#' chico.
#'
#' @format Un data frame con `cvegeo`, `variable`, `cv` (en %; 0 si el
#'   municipio se censó completo, `NA` si la estimación es cero) y `n_muestra`
#'   (personas o viviendas en la muestra).
#' @source Ver [contexto_municipal_2025].
#' @examples
#' subset(precision_2025, cvegeo == "20067" & cv > 15)
"precision_2025"
