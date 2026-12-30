tabla_nivel <- function(nivel, anio = 2020) {
  if (nivel == "ageb") contextoMX::contexto_ageb
  else if (anio == 2025) contextoMX::contexto_municipal_2025
  else contextoMX::contexto_municipal
}

# Polígonos del nivel y del año: los de 2025 son los de 2020 con los límites que cambiaron
poligonos <- function(nivel, anio = 2020) {
  if (nivel == "ageb") return(contextoMX::ageb_geo)
  g <- contextoMX::municipios_geo
  if (anio == 2025) { g <- rbind(g[!g$cvegeo %in% geo_2025$cvegeo, ], geo_2025); g <- g[order(g$cvegeo), ] }
  g
}

estados_cubiertos <- function(nivel = "municipio") unique(tabla_nivel(nivel)$cve_ent)

elegir_columnas <- function(temas, variables, nivel = "municipio", anio = 2020) {
  cat <- catalogo_variables(temas, nivel, anio)
  if (!is.null(variables)) {
    malas <- setdiff(variables, crear_catalogo(nivel, anio)$variable)
    if (length(malas)) {
      txt <- y_lista(malas)
      cli::cli_abort(c("No conozco estas variables en el nivel {nivel} de {anio}: {txt}.", "i" = "Consulta {.code catalogo_variables(nivel = \"{nivel}\", anio = {anio})}."))
    }
    cat <- cat[cat$variable %in% variables, ]
  }
  cat
}

claves_estado <- function(estado, nivel) {
  e <- territorioMX::as_cve_ent(estado)
  if (anyNA(e)) { txt <- y_lista(estado[is.na(e)]); cli::cli_abort("No reconozco estos estados: {txt}.") }
  fuera <- setdiff(e, estados_cubiertos(nivel))
  if (length(fuera)) {
    txt <- y_lista(territorioMX::as_nombre_estado(fuera))
    cli::cli_abort(c("El nivel AGEB todav\u00eda no tiene datos de {txt}.",
                     "i" = "Por ahora cubre la Ciudad de M\u00e9xico y el Estado de M\u00e9xico. A nivel municipal est\u00e1 todo el pa\u00eds."))
  }
  e
}

#' Obtener el contexto de uno o varios estados
#'
#' Devuelve la tabla de contexto, por municipio o por AGEB urbana, filtrada
#' por estado, tema o variable, y si quieres con los polígonos para hacer
#' mapas.
#'
#' @param estado Uno o varios estados, en cualquier forma que acepte
#'   [territorioMX::limpiar_estados()]. Con `NULL`, todos los disponibles.
#' @param temas Temas de [catalogo_variables()]. Con `NULL`, todos.
#' @param variables Variables concretas. Con `NULL`, todas las de los temas.
#' @param geometria Si es `TRUE`, devuelve un objeto `sf` con los polígonos.
#' @param nivel `"municipio"` (los 2,469 del país) o `"ageb"` (AGEB urbanas
#'   de la Ciudad de México y del Estado de México).
#' @param anio `2020` (Censo y otras fuentes) o `2025` (Encuesta Intercensal:
#'   menos variables, pero cinco años más recientes y con los 2,478
#'   municipios actuales). Las cifras de 2025 son estimaciones de una muestra;
#'   su precisión está en [precision_2025].
#' @param mensajes Si es `TRUE`, explica qué trae la tabla.
#' @return Un data frame (o `sf`) con una fila por municipio o AGEB.
#' @examples
#' obtener_contexto("CDMX", temas = "traslados")
#' obtener_contexto("Jalisco", variables = c("densidad", "pct_pob_arboles"))
#' obtener_contexto("CDMX", temas = "entorno", nivel = "ageb")
#' obtener_contexto("Oaxaca", temas = "vivienda", anio = 2025)
#' @export
obtener_contexto <- function(estado = NULL, temas = NULL, variables = NULL, geometria = FALSE,
                             nivel = c("municipio", "ageb"), anio = 2020, mensajes = TRUE) {
  nivel <- match.arg(nivel)
  anio <- revisar_anio(anio, nivel)
  d <- tabla_nivel(nivel, anio)
  if (!is.null(estado)) d <- d[d$cve_ent %in% claves_estado(estado, nivel), ]
  cat <- elegir_columnas(temas, variables, nivel, anio)
  id <- if (nivel == "ageb") c("cvegeo", "cve_ent", "nombre_estado", "cve_mun", "cvegeo_mun", "nombre_municipio")
        else c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio")
  d <- d[, c(id, cat$variable)]
  row.names(d) <- NULL
  if (isTRUE(mensajes)) {
    ne <- length(unique(d$cve_ent))
    unidad <- if (nivel == "ageb") pl(nrow(d), " AGEB urbana", " AGEB urbanas") else pl(nrow(d), " municipio", " municipios")
    txt <- paste0(num(nrow(d)), unidad, " de ", ne, pl(ne, " estado", " estados"),
                  " y ", nrow(cat), pl(nrow(cat), " variable", " variables"), ".")
    avisar(TRUE, "v" = "{txt}")
    if (anio == 2025) {
      pr <- contextoMX::precision_2025
      pr <- pr[pr$cvegeo %in% d$cvegeo & pr$variable %in% cat$variable, ]
      baja <- sum(pr$cv > 30, na.rm = TRUE)
      if (baja) {
        txt <- paste0(num(baja), pl(baja, " estimaci\u00f3n tiene", " estimaciones tienen"), " precisi\u00f3n baja (coeficiente de variaci\u00f3n mayor a 30 %).")
        avisar(TRUE, "!" = "{txt}", "i" = "M\u00edralas en {.code precision_2025}.")
      }
    }
    avisar(TRUE, "i" = "Fuentes y m\u00e9todo de cada variable en {.fn catalogo_variables}.")
  }
  if (isTRUE(geometria)) {
    necesita("sf")
    g <- poligonos(nivel, anio)
    sin <- sum(!d$cvegeo %in% g$cvegeo)
    if (sin > 0 && isTRUE(mensajes)) {
      txt <- paste0(sin, pl(sin, " AGEB de 2020 no tiene", " AGEB de 2020 no tienen"), " pol\u00edgono en el Marco Geoestad\u00edstico 2025 y no se dibujan.")
      avisar(TRUE, "!" = "{txt}")
    }
    d <- merge(g, d, by = "cvegeo", sort = FALSE)
    d <- d[order(d$cvegeo), ]
  }
  d
}

pl <- function(n, uno, varios) if (n == 1) uno else varios

#' Agregar contexto a tus datos
#'
#' Une las variables de contexto municipal a cualquier tabla que traiga
#' municipio, estado o clave, aunque vengan mal escritos: primero los limpia
#' con [territorioMX::completar_territorio()]. Sirve para encuestas de
#' hogares como la ENSANUT o la ENIGH, que identifican el municipio.
#'
#' @param datos Un data frame.
#' @param municipio,estado,clave Columnas con el municipio, el estado o la
#'   clave de cinco dígitos. Son opcionales: se buscan por nombre.
#' @inheritParams obtener_contexto
#' @return `datos` con las claves del INEGI al principio y las variables de
#'   contexto al final. Las filas sin municipio reconocido quedan con `NA`.
#' @examples
#' encuesta <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN"), entidad = "CDMX",
#'                        hogares = c(120, 85))
#' completar_contexto(encuesta, temas = "traslados")
#' @export
completar_contexto <- function(datos, municipio = NULL, estado = NULL, clave = NULL, temas = NULL,
                               variables = NULL, anio = 2020, mensajes = TRUE) {
  anio <- revisar_anio(anio)
  d <- territorioMX::completar_territorio(datos, municipio, estado, clave, mensajes = mensajes)
  if (!"cvegeo" %in% names(d)) cli::cli_abort("Para unir el contexto necesito municipios, no s\u00f3lo estados.")
  cat <- elegir_columnas(temas, variables, anio = anio)
  ctx <- tabla_nivel("municipio", anio)
  repetidas <- intersect(cat$variable, names(d))
  if (length(repetidas)) {
    txt <- y_lista(repetidas)
    cli::cli_abort("Tus datos ya tienen columnas con estos nombres: {txt}. C\u00e1mbiales el nombre o elige otras variables.")
  }
  i <- match(d$cvegeo, ctx$cvegeo)
  for (v in cat$variable) d[[v]] <- ctx[[v]][i]
  txt <- paste0("Agregu\u00e9 ", nrow(cat), pl(nrow(cat), " variable", " variables"), " de contexto.")
  avisar(mensajes, "v" = "{txt}")
  d
}
