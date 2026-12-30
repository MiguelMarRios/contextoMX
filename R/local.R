carpeta_local <- function() {
  d <- getOption("contextoMX.carpeta", tools::R_user_dir("contextoMX", "cache"))
  dir.create(d, recursive = TRUE, showWarnings = FALSE)
  d
}

bajar <- function(url, archivo, inicio) {
  sirve <- function(f) file.exists(f) && file.size(f) > 50 && startsWith(rawToChar(readBin(f, "raw", nchar(inicio))), inicio)
  if (sirve(archivo)) return(archivo)
  op <- options(timeout = max(600, getOption("timeout"))); on.exit(options(op), add = TRUE)
  parcial <- paste0(archivo, ".parcial")
  ok <- tryCatch(utils::download.file(url, parcial, mode = "wb", quiet = TRUE), error = function(e) 1, warning = function(w) 1)
  if (!identical(as.integer(ok), 0L) || !sirve(parcial)) { unlink(parcial); return(NULL) }
  file.rename(parcial, archivo)
  archivo
}

# Cada variable: numerador y denominador del Censo; sin denominador, el dato tal cual
def_local <- rbind(
  c("pct_viv_internet", "VPH_INTER", "V", "Viviendas con internet"), c("pct_viv_computadora", "VPH_PC", "V", "Viviendas con computadora, laptop o tablet"),
  c("pct_viv_celular", "VPH_CEL", "V", "Viviendas con tel\u00e9fono celular"), c("pct_viv_telefono_fijo", "VPH_TELEF", "V", "Viviendas con l\u00ednea telef\u00f3nica fija"),
  c("pct_viv_television", "VPH_TV", "V", "Viviendas con televisor"), c("pct_viv_tv_paga", "VPH_STVP", "V", "Viviendas con televisi\u00f3n de paga"),
  c("pct_viv_refrigerador", "VPH_REFRI", "V", "Viviendas con refrigerador"), c("pct_viv_lavadora", "VPH_LAVAD", "V", "Viviendas con lavadora"),
  c("pct_viv_microondas", "VPH_HMICRO", "V", "Viviendas con horno de microondas"), c("pct_viv_auto", "VPH_AUTOM", "V", "Viviendas con autom\u00f3vil o camioneta"),
  c("pct_viv_moto", "VPH_MOTO", "V", "Viviendas con motocicleta"), c("pct_viv_bicicleta", "VPH_BICI", "V", "Viviendas con bicicleta como transporte"),
  c("pct_viv_agua_entubada", "VPH_AGUADV", "V", "Viviendas con agua entubada en la vivienda o en el terreno"),
  c("pct_viv_agua_red", "VPH_AEASP", "V", "Viviendas con agua entubada del servicio p\u00fablico"), c("pct_viv_tinaco", "VPH_TINACO", "V", "Viviendas con tinaco"),
  c("pct_viv_cisterna", "VPH_CISTER", "V", "Viviendas con cisterna o aljibe"), c("pct_viv_drenaje", "VPH_DRENAJ", "V", "Viviendas con drenaje"),
  c("pct_viv_piso_tierra", "VPH_PISOTI", "V", "Viviendas con piso de tierra"), c("pct_viv_un_dormitorio", "VPH_1DOR", "V", "Viviendas con un solo dormitorio"),
  c("pct_viv_un_cuarto", "VPH_1CUART", "V", "Viviendas de un solo cuarto"), c("ocupantes_por_vivienda", "PROM_OCUP", "", "Ocupantes por vivienda, en promedio"),
  c("pct_viv_deshabitadas", "VIVPAR_DES", "VIVTOT", "Viviendas particulares deshabitadas"), c("pct_hogares_jefa", "HOGJEF_F", "TOTHOG", "Hogares con jefa"),
  c("pct_mujeres", "POBFEM", "POBTOT", "Mujeres"), c("pct_0_a_14", "POB0_14", "POBTOT", "Personas de 0 a 14 a\u00f1os"),
  c("pct_18_a_24", "P_18A24", "POBTOT", "Personas de 18 a 24 a\u00f1os"), c("pct_60_y_mas", "P_60YMAS", "POBTOT", "Personas de 60 a\u00f1os o m\u00e1s"),
  c("escolaridad_promedio", "GRAPROES", "", "Escolaridad promedio de las personas de 15 a\u00f1os o m\u00e1s"),
  c("pct_sin_servicios_salud", "PSINDER", "POBTOT", "Personas sin afiliaci\u00f3n a servicios de salud"), c("pct_lengua_indigena", "P3YM_HLI", "P_3YMAS", "Personas de 3 a\u00f1os o m\u00e1s que hablan una lengua ind\u00edgena"),
  c("pct_discapacidad", "PCON_DISC", "POBTOT", "Personas con discapacidad"), c("pct_ocupada", "POCUPADA", "P_12YMAS", "Personas ocupadas, entre las de 12 a\u00f1os o m\u00e1s"),
  c("pct_nacida_otra_entidad", "PNACOE", "POBTOT", "Personas nacidas en otra entidad"))
def_local <- stats::setNames(as.data.frame(def_local), c("variable", "arriba", "abajo", "descripcion"))
def_local$abajo[def_local$abajo == "V"] <- "TVIVPARHAB"
# El INEGI pone * cuando el conteo es de 1 o 2: se usa su valor medio en las AGEB que s\u00ed cierran
valor_oculto <- 1.3

# Un renglón por AGEB o manzana urbana, a partir del archivo del INEGI
preparar_local <- function(zip, ent) {
  f <- grep("[.]csv$", utils::unzip(zip, list = TRUE)$Name, value = TRUE, ignore.case = TRUE)[1]
  tmp <- tempfile(); dir.create(tmp); on.exit(unlink(tmp, recursive = TRUE)); csv <- utils::unzip(zip, f, exdir = tmp, junkpaths = TRUE)
  cab <- gsub("[^A-Z0-9_]", "", strsplit(readLines(csv, 1, warn = FALSE), ",")[[1]])
  cab <- sub("^.*ENTIDAD$", "ENTIDAD", cab)
  uso <- unique(c("ENTIDAD", "MUN", "LOC", "AGEB", "MZA", "POBTOT", "TVIVPARHAB", def_local$arriba, setdiff(def_local$abajo, "")))
  faltan <- setdiff(uso, cab)
  if (length(faltan)) { txt <- y_lista(faltan); cli::cli_abort("El archivo del INEGI cambi\u00f3: no trae {txt}.") }
  d <- if (requireNamespace("data.table", quietly = TRUE)) as.data.frame(data.table::fread(csv, skip = 1, header = FALSE, colClasses = "character", select = match(uso, cab), encoding = "Latin-1"))
       else utils::read.csv(csv, skip = 1, header = FALSE, colClasses = ifelse(cab %in% uso, "character", "NULL"))
  names(d) <- if (requireNamespace("data.table", quietly = TRUE)) uso else cab[cab %in% uso]
  cero <- function(x, n) gsub(" ", "0", formatC(trimws(x), width = n))
  d$AGEB <- cero(d$AGEB, 4); d$MZA <- cero(d$MZA, 3); d <- d[d$AGEB != "0000", ]
  mza <- d$MZA != "000"
  n <- function(v) { x <- d[[v]]; o <- suppressWarnings(as.numeric(x)); o[x == "*"] <- valor_oculto; o }
  viv <- n("TVIVPARHAB"); viv[d$TVIVPARHAB == "*"] <- NA
  o <- data.frame(cvegeo = paste0(cero(d$ENTIDAD, 2), cero(d$MUN, 3), cero(d$LOC, 4), d$AGEB, ifelse(mza, d$MZA, "")))
  o$cve_ent <- substr(o$cvegeo, 1, 2); o$cvegeo_mun <- substr(o$cvegeo, 1, 5); o$cvegeo_ageb <- substr(o$cvegeo, 1, 13)
  o$poblacion <- n("POBTOT"); o$viviendas <- viv
  for (i in seq_len(nrow(def_local))) {
    a <- n(def_local$arriba[i]); b <- def_local$abajo[i]
    if (nzchar(b)) { b <- if (b == "TVIVPARHAB") viv else n(b); a <- ifelse(!is.na(b) & b > 0, pmin(100 * a / b, 100), NA) }
    # Con 1 o 2 viviendas el INEGI oculta casi todo: la manzana se queda sin dato
    o[[def_local$variable[i]]] <- ifelse(is.na(viv), NA, a)
  }
  list(ageb = o[!mza, setdiff(names(o), "cvegeo_ageb")], manzana = o[mza, ])
}

leer_local <- function(ent) {
  rds <- file.path(carpeta_local(), sprintf("censo_local_%s_v2.rds", ent))
  if (file.exists(rds)) return(readRDS(rds))
  nombre <- sprintf("resageburb_%scsv20.zip", ent)
  cli::cli_inform(c("i" = "Descargando el Censo por AGEB y manzana de {territorioMX::as_nombre_estado(ent)} (s\u00f3lo la primera vez)..."))
  url <- paste0("https://www.inegi.org.mx/contenidos/programas/ccpv/iter/zip/resageburb20/", nombre)
  zip <- bajar(url, file.path(carpeta_local(), nombre), "PK")
  if (is.null(zip)) cli::cli_abort(c("No pude descargar {.url {url}}.", "i" = "Rev\u00edsa tu conexi\u00f3n o b\u00e1jalo a mano y gu\u00e1rdalo en {.path {carpeta_local()}}."))
  r <- preparar_local(zip, ent); saveRDS(r, rds); r
}

estados_y_municipios <- function(estado, municipio) {
  mun <- NULL
  if (!is.null(municipio)) {
    m <- as.character(municipio); clave <- grepl("^[0-9]{4,5}$", m)
    mun <- ifelse(clave, territorioMX::formatear_cvegeo(m, mensajes = FALSE), NA)
    if (any(!clave)) mun[!clave] <- vapply(m[!clave], function(q) { r <- if (is.null(estado)) territorioMX::as_cvegeo(q) else stats::na.omit(vapply(estado, function(e) territorioMX::as_cvegeo(q, e), "")); if (length(r)) as.character(r[1]) else NA_character_ }, "")
    if (anyNA(mun)) { txt <- y_lista(m[is.na(mun)]); cli::cli_abort(c("No reconozco estos municipios: {txt}.", "i" = "Da tambi\u00e9n {.arg estado}, o la clave de 5 d\u00edgitos.")) }
  }
  ent <- if (!is.null(mun)) unique(substr(mun, 1, 2)) else if (is.null(estado)) sprintf("%02d", 1:32) else territorioMX::as_cve_ent(estado)
  if (anyNA(ent)) { txt <- y_lista(estado[is.na(ent)]); cli::cli_abort("No reconozco estos estados: {txt}.") }
  list(ent = ent, mun = mun)
}

#' Censo 2020 por AGEB o por manzana urbana, de cualquier estado
#'
#' Descarga los resultados por AGEB y manzana urbana del Censo 2020 y los deja
#' limpios: 33 variables en porcentajes o promedios, con nombres claros. Cubre
#' las localidades urbanas de todo el país (64,313 AGEB). Los archivos se
#' guardan en tu computadora la primera vez; cambia la carpeta con
#' `options(contextoMX.carpeta = "ruta")`.
#'
#' El INEGI oculta con un asterisco los conteos de 1 o 2. En las manzanas se
#' usa 1.3, su valor medio; las que tienen 1 o 2 viviendas se quedan sin dato.
#' Por eso el porcentaje de una manzana con pocas viviendas es aproximado.
#'
#' @param estado Uno o varios estados. Con `NULL`, todo el país.
#' @param municipio Opcional: nombres o claves de municipios.
#' @param nivel `"ageb"` o `"manzana"`.
#' @param mensajes Si es `TRUE`, resume qué trae la tabla.
#' @return Un data frame con una fila por AGEB (`cvegeo` de 13 caracteres) o
#'   manzana (16) y las columnas `poblacion`, `viviendas` y las variables. El
#'   atributo `"variables"` las describe.
#' @seealso [poligonos_locales()], [mapa_local()] y
#'   `encuestasMX::estimar_local()`.
#' @examplesIf interactive()
#' a <- censo_local("CDMX")
#' attr(a, "variables")
#' censo_local(municipio = "Almoloya del R\u00edo", estado = "Edomex", nivel = "manzana")
#' @export
censo_local <- function(estado = NULL, municipio = NULL, nivel = c("ageb", "manzana"), mensajes = TRUE) {
  nivel <- match.arg(nivel); q <- estados_y_municipios(estado, municipio)
  d <- do.call(rbind, lapply(q$ent, function(e) leer_local(e)[[nivel]]))
  if (!is.null(q$mun)) d <- d[d$cvegeo_mun %in% q$mun, ]
  if (!nrow(d)) cli::cli_abort("Ese municipio no tiene localidades urbanas en el Censo 2020: no hay AGEB ni manzanas publicadas.")
  row.names(d) <- NULL
  attr(d, "variables") <- def_local[, c("variable", "descripcion")]
  if (isTRUE(mensajes)) {
    sin <- sum(is.na(d$viviendas)); que <- if (nivel == "ageb") " AGEB urbanas" else " manzanas urbanas"
    txt <- paste0("Censo 2020: ", num(nrow(d)), que, " con ", num(sum(d$poblacion, na.rm = TRUE)), " habitantes.")
    avisar(TRUE, "v" = "{txt}")
    if (sin) { txt <- paste0(num(sin), " tienen 1 o 2 viviendas y se quedan sin dato, por confidencialidad del INEGI."); avisar(TRUE, "i" = "{txt}") }
  }
  d
}

#' Polígonos de AGEB o manzanas urbanas
#'
#' Los descarga del Marco Geoestadístico del INEGI, municipio por municipio, y
#' los guarda en tu computadora.
#'
#' @param estado,municipio,nivel Como en [censo_local()]. Para manzanas
#'   conviene pedir sólo los municipios que necesitas.
#' @param mensajes Si es `TRUE`, avisa cuando descarga.
#' @return Un objeto `sf` con `cvegeo` y el polígono.
#' @examplesIf interactive()
#' poligonos_locales("CDMX", "Iztapalapa", "manzana")
#' @export
poligonos_locales <- function(estado = NULL, municipio = NULL, nivel = c("ageb", "manzana"), mensajes = TRUE) {
  nivel <- match.arg(nivel); necesita("sf"); q <- estados_y_municipios(estado, municipio)
  muns <- if (is.null(q$mun)) sort(contextoMX::contexto_municipal$cvegeo[contextoMX::contexto_municipal$cve_ent %in% q$ent]) else q$mun
  capa <- if (nivel == "ageb") "agebu" else "mza"
  ruta <- file.path(carpeta_local(), sprintf("%s_%s.json", capa, muns)); falta <- !file.exists(ruta)
  if (any(falta) && isTRUE(mensajes)) { txt <- paste0("Descargando pol\u00edgonos de ", num(sum(falta)), pl(sum(falta), " municipio", " municipios"), " (s\u00f3lo la primera vez)..."); avisar(TRUE, "i" = "{txt}") }
  for (i in which(falta)) if (is.null(bajar(sprintf("https://gaia.inegi.org.mx/wscatgeo/v2/geo/%s/%s/%s", capa, substr(muns[i], 1, 2), substr(muns[i], 3, 5)), ruta[i], "{"))) ruta[i] <- NA
  sin <- is.na(ruta)
  L <- lapply(ruta[!sin], function(f) { g <- tryCatch(sf::st_read(f, quiet = TRUE), error = function(e) NULL); if (is.null(g) || !nrow(g) || !"cvegeo" %in% names(g)) return(NULL)
    if (nivel == "manzana" && "ambito" %in% names(g)) g <- g[g$ambito == "Urbana", ]; sf::st_sf(cvegeo = as.character(g$cvegeo), geometry = sf::st_geometry(g)) })
  L <- L[!vapply(L, is.null, TRUE)]
  if (any(sin) && isTRUE(mensajes)) { txt <- paste0(sum(sin), pl(sum(sin), " municipio no respondi\u00f3", " municipios no respondieron"), ": sin localidades urbanas, o sin conexi\u00f3n con el INEGI."); avisar(TRUE, "!" = "{txt}") }
  if (!length(L)) cli::cli_abort("No encontr\u00e9 pol\u00edgonos para ese lugar.")
  g <- do.call(rbind, L); g[!duplicated(g$cvegeo), ]
}

#' Mapa por AGEB o por manzana
#'
#' Dibuja cualquier tabla con clave de AGEB o manzana: la de [censo_local()] o
#' la de `encuestasMX::estimar_local()`. En esta última, las áreas marcadas
#' como `"no publicar"` van en gris.
#'
#' @param datos Tabla con `cvegeo` de 13 (AGEB) o 16 caracteres (manzana).
#' @param variable Columna que se dibuja.
#' @param titulo,subtitulo,fuente,unidad Textos.
#' @param paleta,clases Como en [mapa_rapido()].
#' @param ocultar Si es `TRUE`, deja en gris lo que `estimar_local()` marca
#'   como `"no publicar"`.
#' @return Un `ggplot`.
#' @examplesIf interactive()
#' a <- censo_local("CDMX", "Iztapalapa", "manzana")
#' mapa_local(a, "pct_viv_cisterna", titulo = "Viviendas con cisterna", paleta = "agua")
#' @export
mapa_local <- function(datos, variable = "estimacion", titulo = NULL, subtitulo = NULL, fuente = NULL, unidad = NULL,
                       paleta = "calor", clases = 5, ocultar = TRUE) {
  necesita("ggplot2", "sf")
  if (!"cvegeo" %in% names(datos) || !all(nchar(datos$cvegeo) %in% c(13, 16))) cli::cli_abort("{.arg datos} debe tener {.field cvegeo} de 13 caracteres (AGEB) o de 16 (manzana).")
  if (!variable %in% names(datos)) cli::cli_abort("No encontr\u00e9 la columna {.field {variable}}.")
  nivel <- if (nchar(datos$cvegeo[1]) == 13) "ageb" else "manzana"
  g <- poligonos_locales(municipio = unique(substr(datos$cvegeo, 1, 5)), nivel = nivel)
  d <- as.data.frame(datos); if (inherits(datos, "sf")) d <- sf::st_drop_geometry(datos)
  gris <- "Sin dato"
  if (ocultar && "uso" %in% names(d)) { no <- d$uso %in% "no publicar"; if (any(no)) { d[[variable]][no] <- NA; gris <- "Sin dato o poco confiable" } }
  if (all(is.na(d[[variable]]))) cli::cli_abort(c("Ninguna \u00e1rea tiene una estimaci\u00f3n confiable para dibujar.", "i" = "Con {.code ocultar = FALSE} se dibujan todas, para explorar."))
  g$valor <- d[[variable]][match(g$cvegeo, d$cvegeo)]
  br <- unique(stats::quantile(g$valor, seq(0, 1, length.out = clases + 1), na.rm = TRUE))
  f <- function(x) formatC(x, format = "f", digits = if (max(abs(br)) >= 100 && max(abs(br)) > 100) 0 else 1, big.mark = ",")
  lab <- if (length(br) > 1) paste(f(br[-length(br)]), "a", f(br[-1])) else f(br)
  g$.c <- if (length(br) > 1) cut(g$valor, br, lab, include.lowest = TRUE) else factor(ifelse(is.na(g$valor), NA, lab))
  pal <- if (is.character(paleta) && length(paleta) == 1) paletas[[paleta]] else paleta
  v <- attr(datos, "variables"); des <- if (!is.null(v)) v$descripcion[match(variable, v$variable)]
  if (is.null(unidad)) unidad <- if (startsWith(variable, "pct_") || variable == "estimacion" && isTRUE(attr(datos, "porcentaje"))) "%" else NULL
  if (is.null(fuente) && !is.null(v)) fuente <- "INEGI, Censo 2020"
  ggplot2::ggplot(g) + ggplot2::geom_sf(ggplot2::aes(fill = .data$.c), colour = "white", linewidth = if (nrow(g) > 1500) .03 else .1) +
    ggplot2::scale_fill_manual(values = grDevices::colorRampPalette(pal)(length(lab)), na.value = "#D9D6CC", na.translate = anyNA(g$.c), labels = function(x) ifelse(is.na(x), gris, x), name = unidad, drop = FALSE) +
    ggplot2::labs(title = if (!is.null(titulo) || length(des)) envolver(if (is.null(titulo)) des else titulo, 34), subtitle = if (!is.null(subtitulo)) envolver(subtitulo, 70), caption = if (!is.null(fuente)) envolver(paste0("Fuente: ", fuente, "."), 95)) +
    ggplot2::coord_sf(datum = NA, crs = 6372) + ggplot2::theme_void(base_size = 13) +
    ggplot2::theme(plot.background = ggplot2::element_rect(fill = "#FBFAF6", colour = NA), plot.title = ggplot2::element_text(face = "bold", size = 20, margin = ggplot2::margin(b = 4)),
                   plot.subtitle = ggplot2::element_text(size = 12, colour = "#4A4A4A", margin = ggplot2::margin(b = 10)), plot.caption = ggplot2::element_text(size = 9, colour = "#5A5A5A", hjust = 0, lineheight = 1.1),
                   plot.title.position = "plot", plot.caption.position = "plot", legend.position = "bottom", legend.title = ggplot2::element_text(size = 10), plot.margin = ggplot2::margin(24, 24, 18, 24)) +
    ggplot2::guides(fill = ggplot2::guide_legend(nrow = if (length(lab) > 4) 2 else 1, title.position = "top"))
}
