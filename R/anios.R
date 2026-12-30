comparables_2025 <- c("pct_mujeres", "pct_60_y_mas", "escolaridad_promedio", "pct_sin_servicios_salud", "pct_discapacidad",
                      "pct_lengua_indigena", "ocupantes_por_vivienda", "pct_viv_agua_entubada", "pct_viv_drenaje",
                      "pct_viv_internet", "pct_viv_computadora", "pct_viv_auto")

#' Qué cambió entre 2020 y 2025
#'
#' Compara el Censo 2020 con la Encuesta Intercensal 2025, municipio por
#' municipio, y dice si el cambio rebasa el error de muestreo de la encuesta.
#' Sólo usa variables definidas igual en las dos fuentes.
#'
#' Los municipios que cambiaron de territorio (los nueve nuevos y los que
#' les cedieron superficie) no se comparan: su diferencia mezclaría el
#' cambio de la población con el del límite.
#'
#' @param variable Una de las variables comparables: `"pct_mujeres"`,
#'   `"pct_60_y_mas"`, `"escolaridad_promedio"`, `"pct_sin_servicios_salud"`,
#'   `"pct_discapacidad"`, `"pct_lengua_indigena"`,
#'   `"ocupantes_por_vivienda"`, `"pct_viv_agua_entubada"`,
#'   `"pct_viv_drenaje"`, `"pct_viv_internet"`, `"pct_viv_computadora"` o
#'   `"pct_viv_auto"`.
#' @param estado Opcional: uno o varios estados.
#' @param confianza Nivel de confianza, 0.90 como en el INEGI.
#' @param mensajes Si es `TRUE`, resume cuántos municipios cambiaron.
#' @return Un data frame con `y2020`, `y2025`, `cambio`, sus límites `li` y
#'   `ls`, y `significativo`, ordenado del mayor aumento a la mayor
#'   disminución. El Censo se toma como un valor sin error de muestreo.
#' @examples
#' comparar_anios("pct_viv_internet", "Chiapas")
#' @export
comparar_anios <- function(variable, estado = NULL, confianza = 0.90, mensajes = TRUE) {
  if (length(variable) != 1 || !variable %in% comparables_2025) {
    txt <- y_lista(comparables_2025)
    cli::cli_abort(c("{.arg variable} debe ser una de las que se miden igual en 2020 y 2025.", "i" = "Son: {txt}."))
  }
  if (!is.numeric(confianza) || confianza <= 0 || confianza >= 1) cli::cli_abort("{.arg confianza} debe estar entre 0 y 1.")
  a <- contextoMX::contexto_municipal; b <- contextoMX::contexto_municipal_2025
  if (!is.null(estado)) b <- b[b$cve_ent %in% claves_estado(estado, "municipio"), ]
  cm <- territorioMX::cambios_municipales
  movidos <- b$cvegeo %in% c(cm$cvegeo_nuevo, cm$cvegeo_origen)
  b <- b[!movidos & !is.na(b[[variable]]), ]
  pr <- contextoMX::precision_2025; pr <- pr[pr$variable == variable, ]
  y0 <- a[[variable]][match(b$cvegeo, a$cvegeo)]; y1 <- b[[variable]]
  cv <- pr$cv[match(b$cvegeo, pr$cvegeo)]
  ee <- y1 * cv / 100
  z <- stats::qnorm(1 - (1 - confianza) / 2)
  r <- data.frame(b[, c("cve_ent", "nombre_estado", "cvegeo", "nombre_municipio")], y2020 = y0, y2025 = y1,
                  cambio = round(y1 - y0, 2), li = round(y1 - y0 - z * ee, 2), ls = round(y1 - y0 + z * ee, 2))
  r$significativo <- r$li > 0 | r$ls < 0
  r <- r[order(-r$cambio), ]
  row.names(r) <- NULL
  if (isTRUE(mensajes)) {
    sube <- sum(r$significativo & r$cambio > 0, na.rm = TRUE); baja <- sum(r$significativo & r$cambio < 0, na.rm = TRUE)
    txt <- paste0("De ", num(nrow(r)), pl(nrow(r), " municipio", " municipios"), ", ", num(sube), pl(sube, " sube", " suben"), ", ",
                  num(baja), pl(baja, " baja", " bajan"), " y en ", num(nrow(r) - sube - baja), " el cambio cabe en el error de muestreo (confianza de ",
                  round(100 * confianza), " %).")
    avisar(TRUE, "v" = "{txt}")
    if (any(movidos)) {
      txt <- paste0("Dej\u00e9 fuera ", sum(movidos), pl(sum(movidos), " municipio que cambi\u00f3", " municipios que cambiaron"), " de territorio despu\u00e9s de 2020.")
      avisar(TRUE, "i" = "{txt}")
    }
  }
  r
}
