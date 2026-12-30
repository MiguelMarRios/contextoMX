#' Probar si un resultado depende del nivel de agregación
#'
#' Ajusta la misma regresión lineal con municipios y con AGEB urbanas y
#' compara los coeficientes estandarizados. Si un efecto cambia de signo o
#' de tamaño al cambiar la unidad, el resultado depende de cómo se dibujó el
#' territorio (el problema de la unidad de área modificable) y conviene
#' reportarlo. Sólo usa variables que existen en los dos niveles; ver
#' `catalogo_variables(nivel = "ageb")`.
#'
#' @param formula Fórmula con variables de los dos catálogos, por ejemplo
#'   `pct_pob_arboles ~ escolaridad_promedio + densidad`.
#' @param estado Estados con nivel AGEB: Ciudad de México, Estado de México o
#'   ambos.
#' @param ponderar Si es `TRUE`, pondera cada unidad por su población.
#' @param mensajes Si es `TRUE`, resume qué tan estable es el resultado.
#' @return Un data frame con un renglón por variable explicativa:
#'   `beta_municipio`, `beta_ageb` (coeficientes estandarizados),
#'   `diferencia` y `mismo_signo`. El atributo `"ajuste"` trae el número de
#'   unidades y la R² de cada nivel.
#' @examples
#' comparar_niveles(pct_pob_arboles ~ escolaridad_promedio + densidad)
#' @export
comparar_niveles <- function(formula, estado = c("CDMX", "Edomex"), ponderar = TRUE, mensajes = TRUE) {
  vars <- all.vars(formula)
  comunes <- intersect(crear_catalogo("municipio")$variable, crear_catalogo("ageb")$variable)
  fuera <- setdiff(vars, comunes)
  if (length(fuera)) {
    txt <- y_lista(fuera)
    cli::cli_abort(c("Estas variables no existen en los dos niveles: {txt}.", "i" = "Variables comunes: {y_lista(comunes)}."))
  }
  ajustar <- function(nivel) {
    d <- obtener_contexto(estado, variables = unique(c(vars, "poblacion")), nivel = nivel, mensajes = FALSE)
    d <- d[stats::complete.cases(d[, vars]) & d$poblacion > 0, ]
    z <- d
    for (v in vars) z[[v]] <- (d[[v]] - mean(d[[v]])) / stats::sd(d[[v]])
    z$.peso <- if (ponderar) d$poblacion else 1
    m <- stats::lm(formula, data = z, weights = .peso)
    list(b = stats::coef(m)[-1], r2 = summary(m)$r.squared, n = nrow(d))
  }
  mu <- ajustar("municipio"); ag <- ajustar("ageb")
  out <- data.frame(variable = names(mu$b), beta_municipio = round(unname(mu$b), 3), beta_ageb = round(unname(ag$b[names(mu$b)]), 3))
  out$diferencia <- round(out$beta_ageb - out$beta_municipio, 3)
  out$mismo_signo <- sign(out$beta_municipio) == sign(out$beta_ageb)
  attr(out, "ajuste") <- data.frame(nivel = c("municipio", "ageb"), unidades = c(mu$n, ag$n), r2 = round(c(mu$r2, ag$r2), 3))
  if (isTRUE(mensajes)) {
    txt <- paste0("Mismo modelo con ", mu$n, " municipios (R\u00b2 = ", round(mu$r2, 2), ") y ", num(ag$n),
                  " AGEB (R\u00b2 = ", round(ag$r2, 2), ").")
    avisar(TRUE, "v" = "{txt}")
    cambian <- out$variable[!out$mismo_signo]
    if (length(cambian)) {
      txt <- y_lista(cambian)
      avisar(TRUE, "!" = "Cambia de signo al cambiar de nivel: {txt}. El resultado depende de la unidad de an\u00e1lisis.")
    } else avisar(TRUE, "i" = "Ning\u00fan efecto cambia de signo. Revisa la columna {.field diferencia} para ver cu\u00e1nto cambia su tama\u00f1o.")
    avisar(TRUE, "i" = "Una correlaci\u00f3n entre \u00e1reas no dice nada de las personas: cuidado con la falacia ecol\u00f3gica.")
  }
  out
}

utils::globalVariables(".peso")
