# Genera data/contexto_municipal_2025.rda y data/precision_2025.rda con la Encuesta
# Intercensal 2025 del INEGI: estimaciones por municipio con su coeficiente de variación.
#
# Uso, desde la raíz del paquete:
#   Rscript data-raw/intercensal2025.R /ruta/a/carpeta_con_eic2025_micro_XX_csv.zip
#
# Los estratos y las UPM de la Intercensal están dentro de cada municipio, así que la
# varianza de cada estimación municipal se calcula sólo con las viviendas del municipio
# (linealización de Taylor para razones, con estratos y conglomerados).
suppressPackageStartupMessages(library(data.table))
D <- commandArgs(TRUE)[1]
n <- function(x) suppressWarnings(as.numeric(x))

leer <- function(e, tabla, cols) {
  z <- file.path(D, sprintf("eic2025_micro_%s_csv.zip", e))
  f <- grep(paste0("^", tabla, ".*\\.csv$"), utils::unzip(z, list = TRUE)$Name, value = TRUE, ignore.case = TRUE)
  fread(cmd = sprintf("unzip -p '%s' '%s'", z, f), select = cols, colClasses = "character", encoding = "Latin-1")
}

# Estima una razón (suma ponderada de y entre suma ponderada de d) por municipio, con su error
# estándar. y y d son columnas de x; x trae cvegeo, estrato, upm y w.
razon <- function(x, y, d, nombre, escala = 100) {
  t <- x[, .(y = get(y), d = get(d), w, cvegeo, estrato, upm)][!is.na(y) & !is.na(d)]
  est <- t[, .(r = sum(w * y) / sum(w * d), D = sum(w * d), n = sum(d > 0), censado = all(w == 1)), by = cvegeo]
  t <- est[t, on = "cvegeo"]
  t[, z := w * (y - r * d) / D]
  u <- t[, .(z = sum(z)), by = .(cvegeo, estrato, upm)]
  v <- u[, .(v = if (.N > 1) .N / (.N - 1) * sum((z - mean(z))^2) else 0), by = .(cvegeo, estrato)][, .(v = sum(v)), by = cvegeo]
  out <- est[v, on = "cvegeo"]
  out[, `:=`(variable = nombre, estimacion = escala * r, ee = ifelse(censado, 0, escala * sqrt(v)))]  # con todos los factores en 1 no hay error de muestreo
  out[, .(cvegeo, variable, estimacion, cv = ifelse(estimacion > 0, 100 * ee / estimacion, NA_real_), n_muestra = n)]
}

partes <- lapply(sprintf("%02d", 1:32), function(e) {
  message(e)
  p <- leer(e, "personas", c("CVE_ENT", "CVE_MUN", "ESTRATO", "UPM", "FACTOR", "SEXO", "EDAD", "DHSERSAL1", "DIS_VER", "DIS_OIR",
                             "DIS_CAMINAR", "DIS_RECORDAR", "DIS_BANARSE", "DIS_HABLAR", "HLENGUA", "AFRODES", "ESCOACUM",
                             "ENT_PAIS_TRAB", "MUN_TRAB", "TIE_TRASLADO_TRAB", "MED_TRASLADO_TRAB1"))
  p[, `:=`(cvegeo = paste0(CVE_ENT, CVE_MUN), estrato = ESTRATO, upm = UPM, w = n(FACTOR), edad = n(EDAD))]
  p[edad >= 999, edad := NA]
  p[, uno := 1]
  p[, mujer := as.numeric(n(SEXO) == 3)]
  p[, mayor60 := as.numeric(edad >= 60)]
  p[, sin_salud := ifelse(is.na(n(DHSERSAL1)), NA, as.numeric(n(DHSERSAL1) == 9))]
  dis <- p[, lapply(.SD, n), .SDcols = c("DIS_VER", "DIS_OIR", "DIS_CAMINAR", "DIS_RECORDAR", "DIS_BANARSE", "DIS_HABLAR")]
  p[, discapacidad := ifelse(rowSums(!is.na(dis)) == 0, NA, as.numeric(rowSums(dis == 3 | dis == 4, na.rm = TRUE) > 0))]
  p[, de3 := as.numeric(!is.na(edad) & edad >= 3)]
  p[, lengua := ifelse(de3 == 1 & n(HLENGUA) %in% c(1, 3), as.numeric(n(HLENGUA) == 1), NA)]
  p[, afro := ifelse(n(AFRODES) == 9, NA, as.numeric(n(AFRODES) %in% c(1, 2)))]
  p[, de15 := as.numeric(!is.na(edad) & edad >= 15)]
  p[, esc := ifelse(de15 == 1 & n(ESCOACUM) < 99, n(ESCOACUM), NA)]
  p[, esc_d := ifelse(is.na(esc), NA, 1)]
  # Traslados de quienes trabajan (ENT_PAIS_TRAB no vacío)
  tr <- nzchar(p$ENT_PAIS_TRAB)
  ent_d <- ifelse(nchar(p$ENT_PAIS_TRAB) == 3 & substr(p$ENT_PAIS_TRAB, 1, 1) == "0", substr(p$ENT_PAIS_TRAB, 2, 3), NA)
  p[, trabaja := ifelse(tr, 1, NA)]
  p[, otro_mun := ifelse(tr, as.numeric((!is.na(ent_d) & ent_d != CVE_ENT) | (!is.na(ent_d) & ent_d == CVE_ENT & MUN_TRAB != CVE_MUN & MUN_TRAB != "999")), NA)]
  tiempo <- n(p$TIE_TRASLADO_TRAB); medio <- n(p$MED_TRASLADO_TRAB1)
  p[, t_d := ifelse(tiempo %in% 1:5, 1, NA)][, mas1h := ifelse(tiempo %in% 1:5, as.numeric(tiempo %in% 4:5), NA)]
  p[, m_d := ifelse(medio %in% 1:12, 1, NA)]
  p[, tpub := ifelse(medio %in% 1:12, as.numeric(medio %in% 3:6), NA)]
  p[, pie := ifelse(medio %in% 1:12, as.numeric(medio %in% 1:2), NA)]
  p[, auto := ifelse(medio %in% 1:12, as.numeric(medio %in% 10:11), NA)]

  v <- leer(e, "viviendas", c("CVE_ENT", "CVE_MUN", "ESTRATO", "UPM", "FACTOR", "CLAVIVP", "AGUA_ENTUBADA", "DRENAJE", "INTERNET",
                              "COMPUTADORA", "AUTOPROP", "PISOS", "TINACO", "CISTERNA", "NUMPERS"))
  v <- v[nzchar(AGUA_ENTUBADA)]  # viviendas particulares habitadas con cuestionario
  v[, `:=`(cvegeo = paste0(CVE_ENT, CVE_MUN), estrato = ESTRATO, upm = UPM, w = n(FACTOR), uno = 1)]
  ok <- function(x, malos = 9) ifelse(n(x) %in% malos | !nzchar(x), NA, 1)
  v[, agua_d := ok(AGUA_ENTUBADA)][, agua := ifelse(is.na(agua_d), NA, as.numeric(n(AGUA_ENTUBADA) %in% 1:2))]
  v[, dentro := ifelse(is.na(agua_d), NA, as.numeric(n(AGUA_ENTUBADA) == 1))]
  v[, sin_agua := ifelse(is.na(agua_d), NA, as.numeric(n(AGUA_ENTUBADA) == 3))]
  v[, dren_d := ok(DRENAJE)][, dren := ifelse(is.na(dren_d), NA, as.numeric(n(DRENAJE) %in% 1:4))]
  v[, int_d := ok(INTERNET)][, int := ifelse(is.na(int_d), NA, as.numeric(n(INTERNET) == 7))]
  v[, pc_d := ok(COMPUTADORA)][, pc := ifelse(is.na(pc_d), NA, as.numeric(n(COMPUTADORA) == 1))]
  v[, auto_d := ok(AUTOPROP)][, autov := ifelse(is.na(auto_d), NA, as.numeric(n(AUTOPROP) == 7))]
  v[, piso_d := ok(PISOS)][, tierra := ifelse(is.na(piso_d), NA, as.numeric(n(PISOS) == 1))]
  v[, ocup := n(NUMPERS)]

  rbind(
    razon(p, "mujer", "uno", "pct_mujeres"),
    razon(p, "mayor60", "uno", "pct_60_y_mas"),
    razon(p, "esc", "esc_d", "escolaridad_promedio", 1),
    razon(p, "sin_salud", "uno", "pct_sin_servicios_salud"),
    razon(p, "discapacidad", "uno", "pct_discapacidad"),
    razon(p, "lengua", "de3", "pct_lengua_indigena"),
    razon(p, "afro", "uno", "pct_afrodescendiente"),
    razon(p, "otro_mun", "trabaja", "pct_trabaja_otro_municipio"),
    razon(p, "mas1h", "t_d", "pct_traslado_mas_1h"),
    razon(p, "tpub", "m_d", "pct_transporte_publico"),
    razon(p, "pie", "m_d", "pct_a_pie_o_bici"),
    razon(p, "auto", "m_d", "pct_auto_o_moto"),
    razon(v, "agua", "agua_d", "pct_viv_agua_entubada"),
    razon(v, "dentro", "agua_d", "pct_viv_agua_dentro"),
    razon(v, "sin_agua", "agua_d", "pct_viv_sin_agua_entubada"),
    razon(v, "dren", "dren_d", "pct_viv_drenaje"),
    razon(v, "int", "int_d", "pct_viv_internet"),
    razon(v, "pc", "pc_d", "pct_viv_computadora"),
    razon(v, "autov", "auto_d", "pct_viv_auto"),
    razon(v, "tierra", "piso_d", "pct_viv_piso_tierra"),
    razon(v, "ocup", "uno", "ocupantes_por_vivienda", 1),
    p[, .(variable = "poblacion", estimacion = sum(w), cv = NA_real_, n_muestra = .N), by = cvegeo],
    v[, .(variable = "viviendas", estimacion = sum(w), cv = NA_real_, n_muestra = .N), by = cvegeo],
    fill = TRUE
  )
})
largo <- rbindlist(partes)
m <- territorioMX::municipios
nuevos <- territorioMX::cambios_municipales

ancho <- dcast(largo, cvegeo ~ variable, value.var = "estimacion")
vars <- c("poblacion", "pct_mujeres", "pct_60_y_mas", "escolaridad_promedio", "pct_sin_servicios_salud", "pct_discapacidad",
          "pct_lengua_indigena", "pct_afrodescendiente", "viviendas", "ocupantes_por_vivienda", "pct_viv_agua_entubada",
          "pct_viv_agua_dentro", "pct_viv_sin_agua_entubada", "pct_viv_drenaje", "pct_viv_internet", "pct_viv_computadora", "pct_viv_auto",
          "pct_viv_piso_tierra", "pct_trabaja_otro_municipio", "pct_traslado_mas_1h", "pct_transporte_publico",
          "pct_a_pie_o_bici", "pct_auto_o_moto")
ancho <- as.data.frame(ancho)[, c("cvegeo", vars)]
nombres <- c(stats::setNames(m$nombre_municipio, m$cvegeo), stats::setNames(nuevos$nombre_nuevo, nuevos$cvegeo_nuevo))
ancho$cve_ent <- substr(ancho$cvegeo, 1, 2); ancho$cve_mun <- substr(ancho$cvegeo, 3, 5)
ancho$nombre_estado <- territorioMX::as_nombre_estado(ancho$cve_ent)
ancho$nombre_municipio <- unname(nombres[ancho$cvegeo])
id <- c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio")
ancho <- ancho[order(ancho$cvegeo), c(id, vars)]
for (v in setdiff(vars, c("poblacion", "viviendas"))) ancho[[v]] <- round(ancho[[v]], 2)
ancho$poblacion <- round(ancho$poblacion); ancho$viviendas <- round(ancho$viviendas)
rownames(ancho) <- NULL
contexto_municipal_2025 <- ancho
precision_2025 <- as.data.frame(largo[variable %in% vars & !variable %in% c("poblacion", "viviendas"),
                                      .(cvegeo, variable, cv = round(cv, 2), n_muestra)])
precision_2025 <- precision_2025[order(precision_2025$cvegeo, precision_2025$variable), ]
rownames(precision_2025) <- NULL
stopifnot(!anyNA(contexto_municipal_2025$nombre_municipio), !anyDuplicated(contexto_municipal_2025$cvegeo))
save(contexto_municipal_2025, file = "data/contexto_municipal_2025.rda", compress = "xz")
save(precision_2025, file = "data/precision_2025.rda", compress = "xz")
message(nrow(contexto_municipal_2025), " municipios; poblaci\u00f3n en viviendas particulares: ",
        format(sum(contexto_municipal_2025$poblacion), big.mark = ","))
