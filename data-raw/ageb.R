# Genera data/contexto_ageb.rda y data/ageb_geo.rda: AGEB urbanas de la Ciudad de México
# y del Estado de México.
#
# Uso, desde la raíz del paquete:
#   Rscript data-raw/ageb.R /ruta/a/nac
#
# Insumos en /ruta/a/nac:
#   ageb/resageburb_XX.zip   Censo 2020, resultados por AGEB y manzana urbana (resageburb_XXcsv20.zip)
#   ageb/agebu_XXMMM.json    Marco Geoestadístico, diciembre de 2025 (gaia.inegi.org.mx/wscatgeo/v2/geo/agebu/XX/MMM)
#   ceu/ceu_XX.zip           Censo 2020, características del entorno urbano
#   denue/denue_XX*.zip      DENUE, noviembre de 2026
suppressPackageStartupMessages({library(data.table); library(sf)})
D <- commandArgs(TRUE)[1]
ents <- c("09", "15")
num <- function(x) suppressWarnings(as.numeric(x))
pct <- function(n, d) ifelse(!is.na(d) & d > 0, 100 * n / d, NA_real_)
dentro <- function(zip, patron, ...) {
  f <- grep(patron, utils::unzip(zip, list = TRUE)$Name, value = TRUE, ignore.case = TRUE)[1]
  fread(cmd = sprintf("unzip -p '%s' '%s'", zip, f), colClasses = "character", ...)
}

# Censo por AGEB: renglones "Total AGEB urbana" (MZA 000, AGEB distinta de 0000)
r <- rbindlist(lapply(ents, function(e) {
  x <- dentro(file.path(D, "ageb", sprintf("resageburb_%s.zip", e)), "\\.csv$", encoding = "UTF-8")
  setnames(x, 1, "ENTIDAD")
  x[MZA == "000" & AGEB != "0000"]
}), fill = TRUE)
g <- function(v) num(r[[v]])
pob <- g("POBTOT"); viv <- g("TVIVPARHAB")
a <- data.table(
  cvegeo = paste0(r$ENTIDAD, r$MUN, r$LOC, r$AGEB),
  cve_ent = r$ENTIDAD, cve_mun = r$MUN,
  poblacion = pob,
  pct_0_a_14 = pct(g("POB0_14"), pob),
  pct_60_y_mas = pct(g("P_60YMAS"), pob),
  escolaridad_promedio = g("GRAPROES"),
  pct_sin_servicios_salud = pct(g("PSINDER"), pob),
  pct_viv_agua_entubada = pct(g("VPH_AGUADV"), viv),
  pct_viv_internet = pct(g("VPH_INTER"), viv),
  pct_viv_auto = pct(g("VPH_AUTOM"), viv),
  viviendas = viv
)

# Entorno urbano por AGEB, ponderado por población de la manzana
eu <- rbindlist(lapply(ents, function(e) {
  x <- dentro(file.path(D, "ceu", sprintf("ceu_%s.zip", e)), "TI_MANZANA_EU.*\\.csv$",
              select = c("ENT", "MUN", "LOC", "AGEB", "PERSONAS", "ARBOLES_C", "BANQUETA_C", "ALUMPUB_C", "TRANSCOL_C"),
              encoding = "Latin-1")
  x[, w := num(PERSONAS)][is.na(w), w := 0]
  b <- function(v, w) sum(w * (v %in% c("1", "2", "3")))
  x[, .(pct_pob_arboles = pct(sum(w * (ARBOLES_C == "1")), b(ARBOLES_C, w)),
        pct_pob_banqueta = pct(sum(w * (BANQUETA_C == "1")), b(BANQUETA_C, w)),
        pct_pob_alumbrado = pct(sum(w * (ALUMPUB_C == "1")), b(ALUMPUB_C, w)),
        pct_pob_transporte_colectivo = pct(sum(w * (TRANSCOL_C %in% c("1", "2"))), b(TRANSCOL_C, w))),
    by = .(cvegeo = paste0(ENT, MUN, LOC, AGEB))]
}))
a <- merge(a, eu, by = "cvegeo", all.x = TRUE)

# DENUE por AGEB
cats <- list(escuelas_basicas = "^6111[1-4]", unidades_salud = "^6211|^622",
             espacios_culturales = "^71211|^712120|^71213|^51921|^7111|^71131", comercio_alimentos = "^4611")
den <- rbindlist(lapply(list.files(file.path(D, "denue"), "^denue_(09|15).*\\.zip$", full.names = TRUE), function(z)
  dentro(z, "denue_inegi.*\\.csv$", select = c("CODIGO_ACT", "CVE_ENT", "CVE_MUN", "CVE_LOC", "CVE_AGEB"), encoding = "Latin-1")))
den[, cvegeo := paste0(CVE_ENT, CVE_MUN, CVE_LOC, CVE_AGEB)]
for (k in names(cats)) {
  n <- den[grepl(cats[[k]], CODIGO_ACT), .N, by = cvegeo]
  v <- n$N[match(a$cvegeo, n$cvegeo)]; v[is.na(v)] <- 0
  a[[k]] <- v
}

# Polígonos
geo <- do.call(rbind, lapply(list.files(file.path(D, "ageb"), "^agebu_(09|15)\\d{3}\\.json$", full.names = TRUE), function(f) {
  x <- tryCatch(st_read(f, quiet = TRUE), error = function(e) NULL)
  if (is.null(x) || !nrow(x)) return(NULL)
  x[, "cvegeo"]
}))
geo <- st_make_valid(geo)
geo_m <- st_transform(geo, 6372)
a$superficie_km2 <- (as.numeric(st_area(geo_m)) / 1e6)[match(a$cvegeo, geo$cvegeo)]
a$densidad <- ifelse(a$superficie_km2 > 0, a$poblacion / a$superficie_km2, NA_real_)

m <- territorioMX::municipios
a <- as.data.frame(a)
a$cvegeo_mun <- paste0(a$cve_ent, a$cve_mun)
a$nombre_estado <- m$nombre_estado[match(a$cvegeo_mun, m$cvegeo)]
a$nombre_municipio <- m$nombre_municipio[match(a$cvegeo_mun, m$cvegeo)]
id <- c("cvegeo", "cve_ent", "nombre_estado", "cve_mun", "cvegeo_mun", "nombre_municipio")
a <- a[order(a$cvegeo), c(id, setdiff(names(a), id))]
for (v in setdiff(names(a)[vapply(a, is.numeric, TRUE)], c("poblacion", "viviendas", names(cats)))) a[[v]] <- round(a[[v]], 2)
rownames(a) <- NULL
contexto_ageb <- a
stopifnot(!anyDuplicated(contexto_ageb$cvegeo), !anyNA(contexto_ageb$nombre_municipio))

ageb_geo <- st_simplify(geo_m[geo$cvegeo %in% a$cvegeo, ], dTolerance = 15, preserveTopology = TRUE)
ageb_geo <- st_transform(st_make_valid(ageb_geo), 4326)
ageb_geo <- ageb_geo[order(ageb_geo$cvegeo), ]
rownames(ageb_geo) <- NULL

save(contexto_ageb, file = "data/contexto_ageb.rda", compress = "xz")
save(ageb_geo, file = "data/ageb_geo.rda", compress = "xz")
message(nrow(contexto_ageb), " AGEB; ", nrow(ageb_geo), " polígonos; sin polígono: ",
        sum(!contexto_ageb$cvegeo %in% ageb_geo$cvegeo))
