paletas <- list(
  agua = c("#EAF3F6", "#B7D7E3", "#6FAFC6", "#2E7FA0", "#11506B"),
  verde = c("#F1F4E6", "#CFDDA9", "#9DBB6B", "#5F8F3A", "#2F5A1E"),
  calor = c("#FBEFD9", "#F5C98B", "#E8904E", "#C4502C", "#7D2318"),
  olivo = c("#F3F0E4", "#D9D3B5", "#A9AE7C", "#6E7A47", "#3B4527")
)

formatos <- list(cuadrado = c(1080, 1080), retrato = c(1080, 1350), historia = c(1080, 1920), horizontal = c(1600, 900))

#' Mapa rápido para publicar
#'
#' Dibuja una variable de contexto en un mapa listo para redes sociales, con
#' título, explicación de la variable, fuente y tu firma.
#'
#' @param variable Variable de [catalogo_variables()].
#' @param estado Estados a mostrar. Con `NULL`, todos los disponibles.
#' @param titulo Título. Por omisión, la descripción de la variable.
#' @param subtitulo Subtítulo. Por omisión, la unidad.
#' @param paleta `"agua"`, `"verde"`, `"calor"` u `"olivo"`, o un vector de
#'   colores.
#' @param firma Texto al pie, como tu nombre o tu cuenta.
#' @param clases Número de clases (cuantiles).
#' @param nivel `"municipio"` o `"ageb"` (Ciudad de México y Estado de México).
#' @param anio `2020` o `2025` (Encuesta Intercensal). En 2025, los municipios
#'   cuya estimación tiene precisión baja se dibujan en gris.
#' @return Un `ggplot`. Guárdalo con [guardar_mapa()].
#' @examplesIf requireNamespace("ggplot2", quietly = TRUE) && requireNamespace("sf", quietly = TRUE)
#' mapa_rapido("pct_traslado_mas_1h", "Edomex", titulo = "Una hora o m\u00e1s para llegar al trabajo")
#' mapa_rapido("pct_pob_arboles", "CDMX", paleta = "verde", nivel = "ageb")
#' mapa_rapido("pct_viv_agua_dentro", "Guerrero", paleta = "agua", anio = 2025)
#' @export
mapa_rapido <- function(variable, estado = NULL, titulo = NULL, subtitulo = NULL, paleta = "calor",
                        firma = NULL, clases = 5, nivel = c("municipio", "ageb"), anio = 2020) {
  nivel <- match.arg(nivel)
  anio <- revisar_anio(anio, nivel)
  necesita("ggplot2", "sf")
  cat <- crear_catalogo(nivel, anio)
  if (length(variable) != 1 || !variable %in% cat$variable)
    cli::cli_abort(c("{.arg variable} debe ser una de {.code catalogo_variables(nivel = \"{nivel}\", anio = {anio})}."))
  info <- cat[cat$variable == variable, ]
  d <- obtener_contexto(estado, variables = variable, geometria = TRUE, nivel = nivel, anio = anio, mensajes = FALSE)
  gris <- "Sin dato"
  if (anio == 2025) {
    pr <- contextoMX::precision_2025; pr <- pr[pr$variable == variable & !is.na(pr$cv) & pr$cv > 30, ]
    baja <- d$cvegeo %in% pr$cvegeo
    if (any(baja)) { d[[variable]][baja] <- NA; gris <- "Sin dato o poco precisa" }
  }
  v <- d[[variable]]
  pal <- if (is.character(paleta) && length(paleta) == 1) paletas[[paleta]] else paleta
  if (is.null(pal)) cli::cli_abort("{.arg paleta} debe ser {.val agua}, {.val verde}, {.val calor}, {.val olivo} o un vector de colores.")
  if (is.numeric(v)) {
    br <- unique(stats::quantile(v, seq(0, 1, length.out = clases + 1), na.rm = TRUE))
    f <- function(x) formatC(x, format = "f", digits = if (max(abs(br)) >= 100) 0 else 1, big.mark = ",")
    lab <- paste(f(br[-length(br)]), "a", f(br[-1]))
    d$.c <- cut(v, br, lab, include.lowest = TRUE)
    pal <- grDevices::colorRampPalette(pal)(length(lab))
  } else {
    d$.c <- factor(v, intersect(c("Muy bajo", "Bajo", "Medio", "Alto", "Muy alto"), unique(v)))
    pal <- grDevices::colorRampPalette(pal)(nlevels(d$.c))
  }
  corta <- fuentes_cortas[[names(fuentes)[match(info$fuente, fuentes)]]]
  pie <- envolver(paste0("Fuente: ", corta, ".", if (!is.null(firma)) paste0("  ", firma)), 95)
  ggplot2::ggplot(d) +
    ggplot2::geom_sf(ggplot2::aes(fill = .data$.c), colour = if (nrow(d) > 600) NA else "white", linewidth = .15) +
    ggplot2::scale_fill_manual(values = pal, na.value = "#D0D0D0", na.translate = anyNA(d$.c), labels = function(x) ifelse(is.na(x), gris, x),
                               name = info$unidad, drop = FALSE) +
    ggplot2::labs(title = envolver(if (is.null(titulo)) info$descripcion else titulo, 34),
                  subtitle = envolver(if (is.null(subtitulo)) paste0(info$descripcion, " (", info$unidad, "), ", info$anio) else subtitulo, 70),
                  caption = pie) +
    ggplot2::coord_sf(datum = NA) +
    ggplot2::theme_void(base_size = 13) +
    ggplot2::theme(plot.background = ggplot2::element_rect(fill = "#FBFAF6", colour = NA),
                   plot.title = ggplot2::element_text(face = "bold", size = 20, margin = ggplot2::margin(b = 4)),
                   plot.subtitle = ggplot2::element_text(size = 12, colour = "#4A4A4A", margin = ggplot2::margin(b = 10)),
                   plot.caption = ggplot2::element_text(size = 9, colour = "#5A5A5A", hjust = 0, lineheight = 1.1),
                   plot.title.position = "plot", plot.caption.position = "plot",
                   legend.position = "bottom", legend.title = ggplot2::element_text(size = 10),
                   plot.margin = ggplot2::margin(24, 24, 18, 24)) +
    ggplot2::guides(fill = ggplot2::guide_legend(nrow = 1, title.position = "top"))
}

utils::globalVariables(".data")

envolver <- function(x, ancho) paste(strwrap(x, ancho), collapse = "\n")

#' Guardar un mapa en tamaño para redes
#'
#' @param mapa Un mapa de [mapa_rapido()] u otro `ggplot`.
#' @param archivo Ruta del PNG.
#' @param formato `"cuadrado"` (1080 x 1080, Instagram), `"retrato"` (1080 x
#'   1350), `"historia"` (1080 x 1920) u `"horizontal"` (1600 x 900, X y
#'   presentaciones).
#' @return La ruta del archivo, de forma invisible.
#' @examplesIf requireNamespace("ggplot2", quietly = TRUE) && requireNamespace("sf", quietly = TRUE)
#' f <- tempfile(fileext = ".png")
#' guardar_mapa(mapa_rapido("densidad", estado = "CDMX"), f, "cuadrado")
#' @export
guardar_mapa <- function(mapa, archivo, formato = c("cuadrado", "retrato", "historia", "horizontal")) {
  necesita("ggplot2")
  formato <- match.arg(formato)
  px <- formatos[[formato]]
  ggplot2::ggsave(archivo, mapa, width = px[1] / 150, height = px[2] / 150, dpi = 150, bg = "#FBFAF6")
  cli::cli_inform(c("v" = "Guard\u00e9 {.file {archivo}} ({px[1]} \u00d7 {px[2]} px)."))
  invisible(archivo)
}
