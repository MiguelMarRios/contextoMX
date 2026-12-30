#' Guardar datos para el creador de mapas
#'
#' Escribe tus datos en el formato que abre el creador de mapas: GeoJSON si
#' tienen geometría (`sf`) y CSV si son una tabla. Con la clave del municipio
#' (`cvegeo`) o del estado (`cve_ent`), el creador une la tabla al mapa sin que
#' tengas que hacer nada más; con coordenadas, dibuja los puntos.
#'
#' Sirve con las salidas de [obtener_contexto()], [completar_contexto()] y
#' [comparar_anios()], y con las estimaciones por estado o municipio de
#' `hwiseMX::estimar_agua()`, `encuestasMX::estimar()` y
#' `encuestasMX::estimar_areas()`.
#'
#' @param datos Un data frame o un objeto `sf`.
#' @param archivo Ruta del archivo. La extensión puede omitirse.
#' @param mensajes Si es `TRUE`, dice qué guardó y cómo abrirlo.
#' @return La ruta del archivo, de forma invisible.
#' @examples
#' x <- obtener_contexto("Oaxaca", variables = "pct_viv_internet", mensajes = FALSE)
#' f <- guardar_para_creador(x, tempfile("internet_oaxaca"))
#' readLines(f, 3)
#' @export
guardar_para_creador <- function(datos, archivo, mensajes = TRUE) {
  if (!is.data.frame(datos)) cli::cli_abort("{.arg datos} debe ser un data frame o un objeto {.cls sf}.")
  if (!nrow(datos)) cli::cli_abort("{.arg datos} no tiene filas.")
  es_sf <- inherits(datos, "sf")
  archivo <- paste0(sub("[.](csv|geojson|json)$", "", archivo, ignore.case = TRUE), if (es_sf) ".geojson" else ".csv")
  plano <- if (es_sf) sf::st_drop_geometry(datos) else as.data.frame(datos)
  listas <- vapply(plano, is.list, TRUE)
  if (any(listas)) { txt <- y_lista(names(plano)[listas]); cli::cli_abort("Estas columnas son listas y no caben en una tabla: {txt}.") }
  # Las claves num\u00e9ricas pierden el cero de los estados 01 a 09
  if ("cvegeo" %in% names(plano) && nivel_clave(plano$cvegeo) == "municipio") plano$cvegeo <- territorioMX::formatear_cvegeo(plano$cvegeo)
  if ("cve_ent" %in% names(plano)) { k <- territorioMX::as_cve_ent(plano$cve_ent); plano$cve_ent <- ifelse(is.na(k), as.character(plano$cve_ent), k) }
  if (es_sf) {
    necesita("sf")
    if (is.na(sf::st_crs(datos))) cli::cli_abort("{.arg datos} no tiene sistema de coordenadas. As\u00edgnalo con {.code sf::st_crs()}.")
    s <- sf::st_transform(sf::st_sf(plano, geometry = sf::st_geometry(datos)), 4326)
    sf::st_write(s, archivo, driver = "GeoJSON", delete_dsn = file.exists(archivo), quiet = TRUE, layer_options = "RFC7946=YES")
    como <- "con su geometr\u00eda"
  } else {
    utils::write.csv(plano, archivo, row.names = FALSE, na = "", fileEncoding = "UTF-8")
    como <- if ("cvegeo" %in% names(plano)) "se une por municipio" else if ("cve_ent" %in% names(plano)) "se une por estado" else "el creador te preguntar\u00e1 qu\u00e9 columnas usar"
  }
  if (isTRUE(mensajes)) cli::cli_inform(c("v" = "Guard\u00e9 {nrow(plano)} filas en {.file {archivo}}: {como}.",
                                          "i" = "\u00c1brelo en el creador de mapas con Abrir archivo, o arr\u00e1stralo al mapa."))
  invisible(archivo)
}

nivel_clave <- function(x) if (all(nchar(stats::na.omit(as.character(x))) <= 5)) "municipio" else "ageb"
