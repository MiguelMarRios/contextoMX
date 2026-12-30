#' Flujos de trabajo entre municipios
#'
#' Cuántas personas viven en un municipio y trabajan en otro, según el
#' cuestionario ampliado del Censo 2020, ponderado con su factor de
#' expansión. Sólo cuenta a quien dijo en qué municipio trabaja: en el
#' Estado de México, por ejemplo, cerca de un tercio de quienes trabajan en
#' la capital no dijo la alcaldía. Esa parte está en
#' `pct_destino_no_especificado` de [obtener_contexto()]. Filtra por estado o municipio de origen o de destino, en
#' cualquier forma que acepte territorioMX (nombres con o sin acentos,
#' claves, abreviaturas).
#'
#' @param origen,destino Estados (por ejemplo `"Edomex"`) o municipios (por
#'   ejemplo `"Ecatepec"`, o claves como `"15033"`). Con `NULL`, todos.
#' @param minimo Personas mínimas por flujo. Los flujos con pocos casos en la
#'   muestra son imprecisos: por omisión se piden al menos 100 personas.
#' @param mensajes Si es `TRUE`, resume lo que trae la tabla.
#' @return Un data frame con una fila por par origen-destino, ordenado de
#'   mayor a menor: claves y nombres de origen y destino, `personas`
#'   (estimadas), `casos` (personas en la muestra) y
#'   `pct_de_ocupados_origen`.
#' @examples
#' obtener_flujos(origen = "Edomex", destino = "CDMX")
#' obtener_flujos(destino = "Monterrey", minimo = 1000)
#' @export
obtener_flujos <- function(origen = NULL, destino = NULL, minimo = 100, mensajes = TRUE) {
  f <- contextoMX::flujos_trabajo
  f <- f[f$personas >= minimo, ]
  f <- filtrar_lugar(f, origen, "origen")
  f <- filtrar_lugar(f, destino, "destino")
  row.names(f) <- NULL
  if (isTRUE(mensajes)) {
    txt <- paste0(num(nrow(f)), pl(nrow(f), " flujo", " flujos"), " con ", num(round(sum(f$personas))),
                  " personas que trabajan fuera de su municipio.")
    avisar(TRUE, "v" = "{txt}")
    avisar(TRUE, "i" = "Estimaciones de la muestra del Censo 2020: con menos de 30 casos, t\u00f3malas con cuidado.")
    avisar(TRUE, "i" = "No incluye a quien no dijo su municipio de trabajo (variable {.field pct_destino_no_especificado}).")
  }
  f
}

filtrar_lugar <- function(f, lugar, lado) {
  if (is.null(lugar)) return(f)
  claves <- character()
  for (l in as.character(lugar)) {
    e <- suppressMessages(territorioMX::as_cve_ent(l))
    if (!is.na(e)) { claves <- c(claves, paste0("^", e)); next }
    m <- if (grepl("^[0-9]{4,5}$", l)) territorioMX::formatear_cvegeo(l)
         else suppressMessages(suppressWarnings(territorioMX::as_cvegeo(l)))
    if (is.na(m)) cli::cli_abort(c("No reconozco {.val {l}} como estado ni como municipio.",
                                   "i" = "Si el nombre se repite en varios estados, usa la clave de cinco d\u00edgitos."))
    claves <- c(claves, paste0("^", m, "$"))
  }
  f[grepl(paste(claves, collapse = "|"), f[[lado]]), ]
}

#' Mapa de flujos de trabajo
#'
#' Dibuja como arcos los flujos más grandes entre municipios, sobre los
#' límites municipales, con grosor y color según el número de personas.
#'
#' @param flujos Una tabla de [obtener_flujos()].
#' @param n Cuántos flujos dibujar, de los más grandes.
#' @param estado Estados que se dibujan de fondo. Por omisión, los que
#'   tocan los flujos.
#' @param titulo,subtitulo Textos. Hay unos por omisión.
#' @param firma Texto al pie, como tu nombre o tu cuenta.
#' @return Un `ggplot`. Guárdalo con [guardar_mapa()].
#' @examplesIf requireNamespace("ggplot2", quietly = TRUE) && requireNamespace("sf", quietly = TRUE)
#' f <- obtener_flujos(origen = "Edomex", destino = "CDMX", mensajes = FALSE)
#' mapa_flujos(f, n = 40)
#' @export
mapa_flujos <- function(flujos, n = 50, estado = NULL, titulo = NULL, subtitulo = NULL, firma = NULL) {
  necesita("ggplot2", "sf")
  if (!all(c("origen", "destino", "personas") %in% names(flujos)))
    cli::cli_abort("{.arg flujos} debe venir de {.fn obtener_flujos}.")
  if (!nrow(flujos)) cli::cli_abort("No hay flujos que dibujar.")
  flujos <- flujos[order(-flujos$personas), ][seq_len(min(n, nrow(flujos))), ]
  g <- contextoMX::municipios_geo
  ents <- if (is.null(estado)) unique(substr(c(flujos$origen, flujos$destino), 1, 2)) else territorioMX::as_cve_ent(estado)
  fondo <- g[substr(g$cvegeo, 1, 2) %in% ents, ]
  pts <- suppressWarnings(sf::st_coordinates(sf::st_point_on_surface(sf::st_transform(g, 6372))))
  rownames(pts) <- g$cvegeo
  o <- pts[flujos$origen, , drop = FALSE]; d <- pts[flujos$destino, , drop = FALSE]
  curvas <- lapply(seq_len(nrow(flujos)), function(i) {
    p0 <- o[i, ]; p1 <- d[i, ]; mid <- (p0 + p1) / 2
    perp <- c(-(p1[2] - p0[2]), p1[1] - p0[1]) * 0.18
    t <- seq(0, 1, length.out = 30)
    sf::st_linestring(cbind((1 - t)^2 * p0[1] + 2 * (1 - t) * t * (mid[1] + perp[1]) + t^2 * p1[1],
                            (1 - t)^2 * p0[2] + 2 * (1 - t) * t * (mid[2] + perp[2]) + t^2 * p1[2]))
  })
  arcos <- sf::st_sf(personas = flujos$personas, geometry = sf::st_sfc(curvas, crs = 6372))
  arcos <- arcos[order(arcos$personas), ]
  destinos <- sf::st_sf(personas = tapply(flujos$personas, flujos$destino, sum),
                        geometry = sf::st_sfc(lapply(unique(sort(flujos$destino)), function(k) sf::st_point(pts[k, ])), crs = 6372))
  tot <- num(round(sum(flujos$personas)))
  # Encuadre: los extremos de los flujos con un margen, para que no se pierdan en un estado grande
  xy <- rbind(o, d); rx <- range(xy[, 1]); ry <- range(xy[, 2])
  pad <- max(diff(rx), diff(ry), 2e4) * .25
  lim_x <- rx + c(-pad, pad); lim_y <- ry + c(-pad, pad)
  pie <- envolver(paste0("Fuente: INEGI, Censo 2020, cuestionario ampliado (estimaciones ponderadas). Los puntos son los destinos.",
                if (!is.null(firma)) paste0("  ", firma)), 95)
  ggplot2::ggplot() +
    ggplot2::geom_sf(data = fondo, fill = "#ECE8DC", colour = "white", linewidth = .15) +
    ggplot2::geom_sf(data = arcos, ggplot2::aes(linewidth = .data$personas, colour = .data$personas), alpha = .8, lineend = "round") +
    ggplot2::geom_sf(data = destinos, ggplot2::aes(size = .data$personas), shape = 21, fill = "#7D2318", colour = "white", stroke = .4) +
    ggplot2::scale_linewidth(range = c(.2, 2.6), guide = "none") +
    ggplot2::scale_size(range = c(1.2, 5), guide = "none") +
    ggplot2::scale_colour_gradientn(colours = paletas$calor[-1], name = "Personas",
                                    labels = function(x) formatC(x, format = "d", big.mark = ",")) +
    ggplot2::coord_sf(crs = 6372, datum = NA, xlim = lim_x, ylim = lim_y, expand = FALSE) +
    ggplot2::labs(title = if (is.null(titulo)) "Qui\u00e9n va a trabajar a d\u00f3nde" else titulo,
                  subtitle = if (is.null(subtitulo)) paste0("Los ", nrow(flujos), " flujos m\u00e1s grandes entre municipios: ", tot, " personas") else subtitulo,
                  caption = pie) +
    ggplot2::theme_void(base_size = 13) +
    ggplot2::theme(plot.background = ggplot2::element_rect(fill = "#FBFAF6", colour = NA),
                   plot.title = ggplot2::element_text(face = "bold", size = 20, margin = ggplot2::margin(b = 4)),
                   plot.subtitle = ggplot2::element_text(size = 12, colour = "#4A4A4A", margin = ggplot2::margin(b = 10)),
                   plot.caption = ggplot2::element_text(size = 9, colour = "#5A5A5A", hjust = 0),
                   plot.title.position = "plot", plot.caption.position = "plot",
                   legend.position = "bottom", legend.key.width = ggplot2::unit(2.2, "cm"),
                   plot.margin = ggplot2::margin(24, 24, 18, 24))
}
