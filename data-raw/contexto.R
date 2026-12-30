# Genera data/contexto_municipal.rda, data/municipios_geo.rda y data/flujos_trabajo.rda
# para los 2,469 municipios del país.
#
# Uso, desde la raíz del paquete:
#   Rscript data-raw/contexto.R /ruta/a/nac /ruta/a/imm_2020_municipal.csv
#
# /ruta/a/nac contiene, por entidad XX (01 a 32), los archivos tal como se bajan de inegi.org.mx:
#   iter/iter_XX.zip      Censo 2020, ITER (iter_XX_cpv2020_csv.zip)
#   ca/ca_XX.zip          Censo 2020, cuestionario ampliado (Censo2020_CA_xxx_csv.zip)
#   ceu/ceu_XX.zip        Censo 2020, características del entorno urbano (Censo2020_CEU_xxx_csv.zip)
#   denue/denue_XX*.zip   DENUE (denue_XX_csv.zip o denue_XX_k_csv.zip), noviembre de 2026
#   geo/mgemXX.json       Marco Geoestadístico, diciembre de 2025 (gaia.inegi.org.mx/wscatgeo/v2/geo/mgem/XX)
# más el índice de marginación municipal 2020 de CONAPO.
suppressPackageStartupMessages({library(data.table); library(sf)})
a <- commandArgs(TRUE); D <- a[1]; IMM <- a[2]
ents <- sprintf("%02d", 1:32)
num <- function(x) suppressWarnings(as.numeric(x))
pct <- function(n, d) ifelse(d > 0, 100 * n / d, NA_real_)
dentro <- function(zip, patron, ...) {
  arch <- utils::unzip(zip, list = TRUE)$Name
  f <- grep(patron, arch, value = TRUE, ignore.case = TRUE)
  stopifnot(length(f) >= 1)
  fread(cmd = sprintf("unzip -p '%s' '%s'", zip, f[1]), colClasses = "character", ...)
}
avance <- function(...) message(format(Sys.time(), "%H:%M:%S "), ...)

# 1. Censo 2020, ITER: renglones de total municipal ---------------------------------
avance("ITER")
it <- rbindlist(lapply(ents, function(e) {
  x <- dentro(file.path(D, "iter", sprintf("iter_%s.zip", e)), "conjunto_de_datos_iter.*\\.csv$", encoding = "UTF-8")
  x[LOC == "0000" & MUN != "000"]
}), fill = TRUE)
g <- function(v) num(it[[v]])
pob <- g("POBTOT"); viv <- g("TVIVPARHAB")
p <- data.table(
  cvegeo = paste0(it$ENTIDAD, it$MUN),
  poblacion = pob,
  pct_mujeres = pct(g("POBFEM"), pob),
  pct_60_y_mas = pct(g("P_60YMAS"), pob),
  escolaridad_promedio = g("GRAPROES"),
  pct_sin_servicios_salud = pct(g("PSINDER"), pob),
  pct_discapacidad = pct(g("PCON_DISC"), pob),
  pct_lengua_indigena = pct(g("P3YM_HLI"), g("P_3YMAS")),
  viviendas = viv,
  ocupantes_por_vivienda = g("PROM_OCUP"),
  pct_viv_agua_entubada = pct(g("VPH_AGUADV"), viv),
  pct_viv_drenaje = pct(g("VPH_DRENAJ"), viv),
  pct_viv_internet = pct(g("VPH_INTER"), viv),
  pct_viv_computadora = pct(g("VPH_PC"), viv),
  pct_viv_auto = pct(g("VPH_AUTOM"), viv),
  pct_viv_bicicleta = pct(g("VPH_BICI"), viv)
)
rm(it); gc(verbose = FALSE)

# 2. Marco Geoestadístico: polígonos y superficie ------------------------------------
avance("Polígonos")
geo <- do.call(rbind, lapply(ents, function(e) {
  x <- st_read(file.path(D, "geo", paste0("mgem", e, ".json")), quiet = TRUE)
  x[, "cvegeo"]
}))
geo <- st_make_valid(geo)
geo_m <- st_transform(geo, 6372)
p$superficie_km2 <- (as.numeric(st_area(geo_m)) / 1e6)[match(p$cvegeo, geo$cvegeo)]
p$densidad <- p$poblacion / p$superficie_km2

# 3. DENUE: conteos y tasas por 10 mil habitantes ------------------------------------
avance("DENUE")
cats <- list(escuelas_basicas = "^6111[1-4]", unidades_salud = "^6211|^622", guarderias = "^62441",
             espacios_culturales = "^71211|^712120|^71213|^51921|^7111|^71131", clubes_deportivos = "^71394")
den <- rbindlist(lapply(list.files(file.path(D, "denue"), "\\.zip$", full.names = TRUE), function(z)
  dentro(z, "denue_inegi.*\\.csv$", select = c("CODIGO_ACT", "CVE_ENT", "CVE_MUN"), encoding = "Latin-1")))
setnames(den, toupper(names(den)))
den[, cvegeo := paste0(CVE_ENT, CVE_MUN)]
for (k in names(cats)) {
  n <- den[grepl(cats[[k]], CODIGO_ACT), .N, by = cvegeo]
  v <- n$N[match(p$cvegeo, n$cvegeo)]; v[is.na(v)] <- 0
  p[[k]] <- v
  p[[paste0(k, "_10mil")]] <- 1e4 * v / p$poblacion
}
rm(den); gc(verbose = FALSE)

# 4. Entorno urbano: población en manzanas con cada atributo ---------------------------
# Códigos de los indicadores _C: 1 = en todas las vialidades, 2 = en alguna, 3 = en ninguna,
# 8 = no aplica, 9 = no especificado. Se pondera por la población de la manzana.
avance("Entorno urbano")
eu_cols <- c("ARBOLES_C", "BANQUETA_C", "ALUMPUB_C", "RAMPAS_C", "RECUCALL_C", "TRANSCOL_C", "CICLOVIA_C", "PUESAMBU_C")
eu <- rbindlist(lapply(ents, function(e) {
  x <- dentro(file.path(D, "ceu", sprintf("ceu_%s.zip", e)), "TI_MANZANA_EU.*\\.csv$",
              select = c("ENT", "MUN", "PERSONAS", eu_cols), encoding = "Latin-1")
  x[, w := num(PERSONAS)][is.na(w), w := 0]
  x[, cvegeo := paste0(ENT, MUN)]
  todas <- function(v, w) sum(w * (v == "1")); alguna <- function(v, w) sum(w * (v %in% c("1", "2")))
  base <- function(v, w) sum(w * (v %in% c("1", "2", "3")))
  x[, .(pob_urbana_manzanas = sum(w),
        pct_pob_arboles = pct(todas(ARBOLES_C, w), base(ARBOLES_C, w)),
        pct_pob_banqueta = pct(todas(BANQUETA_C, w), base(BANQUETA_C, w)),
        pct_pob_alumbrado = pct(todas(ALUMPUB_C, w), base(ALUMPUB_C, w)),
        pct_pob_rampas = pct(todas(RAMPAS_C, w), base(RAMPAS_C, w)),
        pct_pob_calle_pavimentada = pct(todas(RECUCALL_C, w), base(RECUCALL_C, w)),
        pct_pob_transporte_colectivo = pct(alguna(TRANSCOL_C, w), base(TRANSCOL_C, w)),
        pct_pob_ciclovia = pct(alguna(CICLOVIA_C, w), base(CICLOVIA_C, w)),
        pct_pob_comercio_ambulante = pct(alguna(PUESAMBU_C, w), base(PUESAMBU_C, w))), by = cvegeo]
}))
p <- merge(p, eu, by = "cvegeo", all.x = TRUE)
p[, pct_pob_urbana := pmin(100, pct(pob_urbana_manzanas, poblacion))][, pob_urbana_manzanas := NULL]

# 5. Censo ampliado: traslados ponderados y flujos entre municipios -----------------------
# TIE_TRASLADO_TRAB: 1 hasta 15 min, 2 16-30, 3 31 min a 1 h, 4 más de 1 h y hasta 2, 5 más de 2 h.
# MED_TRASLADO_TRAB1: 01 a pie, 02 bici, 03-06 transporte público masivo y colectivo, 10 moto, 11 auto.
# ENT_PAIS_TRAB: entidad (3 dígitos, 997 y 999 otro país o no especificado); MUN_TRAB 999 = no especificado.
avance("Censo ampliado")
ent3 <- function(x) ifelse(nchar(x) == 3 & substr(x, 1, 1) == "0", substr(x, 2, 3), NA_character_)
cols <- c("ENT", "MUN", "FACTOR", "ENT_PAIS_TRAB", "MUN_TRAB", "TIE_TRASLADO_TRAB", "MED_TRASLADO_TRAB1",
          "ENT_PAIS_ASI", "MUN_ASI")
res <- lapply(ents, function(e) {
  avance("  ampliado ", e)
  tr <- dentro(file.path(D, "ca", sprintf("ca_%s.zip", e)), "Personas.*\\.csv$", select = cols)
  tr[, `:=`(w = num(FACTOR), cvegeo = paste0(ENT, MUN))]
  t <- tr[!is.na(ENT_PAIS_TRAB) & nzchar(ENT_PAIS_TRAB)]
  t[, ent_dest := ent3(ENT_PAIS_TRAB)]
  t[, destino := ifelse(!is.na(ent_dest) & MUN_TRAB != "999" & nzchar(MUN_TRAB), paste0(ent_dest, MUN_TRAB), NA_character_)]
  t[, otro_mun := is.na(destino) & !is.na(ent_dest) & ent_dest != ENT | !is.na(destino) & destino != cvegeo]
  t[, otra_ent := !is.na(ent_dest) & ent_dest != ENT]
  t[, tiempo := num(TIE_TRASLADO_TRAB)][, medio := num(MED_TRASLADO_TRAB1)]
  a1 <- t[, .(
    ocupados_censo = sum(w),
    pct_trabaja_otro_municipio = pct(sum(w * otro_mun), sum(w)),
    pct_trabaja_otra_entidad = pct(sum(w * otra_ent), sum(w)),
    pct_traslado_mas_1h = pct(sum(w * (tiempo %in% 4:5)), sum(w * (tiempo %in% 1:5))),
    pct_transporte_publico = pct(sum(w * (medio %in% 3:6)), sum(w * (medio %in% 1:12))),
    pct_a_pie_o_bici = pct(sum(w * (medio %in% 1:2)), sum(w * (medio %in% 1:12))),
    pct_auto_o_moto = pct(sum(w * (medio %in% 10:11)), sum(w * (medio %in% 1:12))),
    pct_destino_no_especificado = pct(sum(w * is.na(destino)), sum(w))
  ), by = cvegeo]
  s <- tr[!is.na(ENT_PAIS_ASI) & nzchar(ENT_PAIS_ASI)]
  s[, ent_dest := ent3(ENT_PAIS_ASI)]
  a2 <- s[, .(pct_estudia_otro_municipio = pct(sum(w * !(!is.na(ent_dest) & ent_dest == ENT & MUN_ASI == MUN)), sum(w))), by = cvegeo]
  fl <- t[!is.na(destino), .(personas = sum(w), casos = .N), by = .(origen = cvegeo, destino)]
  list(m = merge(a1, a2, by = "cvegeo", all = TRUE), f = fl)
})
p <- merge(p, rbindlist(lapply(res, `[[`, "m")), by = "cvegeo", all.x = TRUE)
fl <- rbindlist(lapply(res, `[[`, "f"))
rm(res); gc(verbose = FALSE)

# 6. CONAPO 2020 ---------------------------------------------------------------------------
im <- read.csv(IMM, colClasses = "character", fileEncoding = "UTF-8")
im$CVE_MUN <- formatC(as.integer(im$CVE_MUN), width = 5, flag = "0")
p$indice_marginacion <- num(im$IM_2020[match(p$cvegeo, im$CVE_MUN)])
p$grado_marginacion <- im$GM_2020[match(p$cvegeo, im$CVE_MUN)]

# 7. Ensamblar -------------------------------------------------------------------------------
avance("Ensamblar")
m <- territorioMX::municipios
p <- as.data.frame(p)
p <- cbind(m[match(p$cvegeo, m$cvegeo), c("cve_ent", "nombre_estado", "cve_mun")], p,
           nombre_municipio = m$nombre_municipio[match(p$cvegeo, m$cvegeo)])
id <- c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio")
p <- p[order(p$cvegeo), c(id, setdiff(names(p), id))]
enteros <- c("poblacion", "viviendas", names(cats), "ocupados_censo")
for (v in setdiff(names(p)[vapply(p, is.numeric, TRUE)], enteros)) p[[v]] <- round(p[[v]], 2)
p$ocupados_censo <- round(p$ocupados_censo)
rownames(p) <- NULL
contexto_municipal <- p
stopifnot(nrow(contexto_municipal) == 2469, !anyNA(contexto_municipal$poblacion),
          !anyNA(contexto_municipal$nombre_municipio), sum(contexto_municipal$poblacion) == 126014024)

nm <- setNames(m$nombre_municipio, m$cvegeo); ne <- setNames(m$nombre_estado, m$cvegeo)
flujos_trabajo <- fl[origen != destino & destino %in% m$cvegeo & origen %in% m$cvegeo]
flujos_trabajo[, personas := round(personas)]
flujos_trabajo <- flujos_trabajo[personas > 0][order(-personas)]
tot <- fl[, .(ocupados = sum(personas)), by = origen]
flujos_trabajo[, pct_de_ocupados_origen := round(100 * personas / tot$ocupados[match(origen, tot$origen)], 2)]
flujos_trabajo[, `:=`(nombre_origen = nm[origen], estado_origen = ne[origen],
                      nombre_destino = nm[destino], estado_destino = ne[destino])]
setcolorder(flujos_trabajo, c("origen", "nombre_origen", "estado_origen", "destino", "nombre_destino", "estado_destino",
                              "personas", "casos", "pct_de_ocupados_origen"))
flujos_trabajo <- as.data.frame(flujos_trabajo)

# El Marco 2025 incluye municipios creados después del Censo 2020: se dejan fuera
# porque no tienen datos de 2020.
nuevos <- setdiff(geo$cvegeo, p$cvegeo)
if (length(nuevos)) avance("Municipios del Marco 2025 sin datos del Censo 2020: ", paste(nuevos, collapse = ", "))
municipios_geo <- st_simplify(geo_m[geo$cvegeo %in% p$cvegeo, ], dTolerance = 300, preserveTopology = TRUE)
municipios_geo <- st_transform(st_make_valid(municipios_geo), 4326)
municipios_geo <- municipios_geo[order(municipios_geo$cvegeo), ]
rownames(municipios_geo) <- NULL
stopifnot(nrow(municipios_geo) == 2469, setequal(municipios_geo$cvegeo, p$cvegeo))

save(contexto_municipal, file = "data/contexto_municipal.rda", compress = "xz")
save(municipios_geo, file = "data/municipios_geo.rda", compress = "xz")
save(flujos_trabajo, file = "data/flujos_trabajo.rda", compress = "xz")
avance("Listo: ", nrow(contexto_municipal), " municipios, ", nrow(flujos_trabajo), " flujos")
