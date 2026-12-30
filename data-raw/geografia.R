# Genera data/municipios_geo.rda (límites de 2020) y R/sysdata.rda (los límites de 2025 que
# son distintos), y corrige la superficie y la densidad de contexto_municipal y
# contexto_municipal_2025.
#
# Uso, desde la raíz del paquete, después de contexto.R e intercensal2025.R:
#   Rscript data-raw/geografia.R /ruta/a/nac
# con, dentro de nac:
#   geo/mgemXX.json     Marco Geoestadístico, diciembre de 2025 (gaia.inegi.org.mx/wscatgeo/v2/geo/mgem/XX)
#   mg2020/shp/XXmun.*  Marco Geoestadístico 2020 (producto 889463807469 del INEGI) de los
#                       cinco estados donde hay municipios nuevos: 02, 04, 12, 24 y 25
suppressPackageStartupMessages(library(sf))
D <- commandArgs(TRUE)[1]
leer <- function(f) {
  x <- st_read(f, quiet = TRUE); names(x) <- tolower(names(x)); st_geometry(x) <- "geometry"
  st_make_valid(st_transform(x[, "cvegeo"], 6372))
}
km2 <- function(x) stats::setNames(as.numeric(st_area(x)) / 1e6, x$cvegeo)
simple <- function(x) st_transform(st_make_valid(st_simplify(x, dTolerance = 300, preserveTopology = TRUE)), 4326)

g25 <- do.call(rbind, lapply(sprintf("%02d", 1:32), function(e) leer(file.path(D, "geo", paste0("mgem", e, ".json")))))
g20 <- do.call(rbind, lapply(c("02", "04", "12", "24", "25"), function(e) leer(file.path(D, "mg2020/shp", paste0(e, "mun.shp")))))
a25 <- km2(g25); a20 <- km2(g20)
comunes <- intersect(names(a25), names(a20))
# Municipios cuyo límite cambió más de 0.5 % de su superficie, y los nuevos
cambiaron <- comunes[abs(a25[comunes] - a20[comunes]) / a20[comunes] > 0.005]
nuevos <- setdiff(names(a25)[substr(names(a25), 1, 2) %in% substr(names(a20), 1, 2)], names(a20))
stopifnot(length(nuevos) == 9)

municipios_geo <- rbind(simple(g25[!g25$cvegeo %in% c(cambiaron, nuevos), ]), simple(g20[g20$cvegeo %in% cambiaron, ]))
municipios_geo <- municipios_geo[order(municipios_geo$cvegeo), ]; rownames(municipios_geo) <- NULL
geo_2025 <- simple(g25[g25$cvegeo %in% c(cambiaron, nuevos), ]); rownames(geo_2025) <- NULL
stopifnot(nrow(municipios_geo) == 2469)

load("data/contexto_municipal.rda"); load("data/contexto_municipal_2025.rda")
s <- a25; s[cambiaron] <- a20[cambiaron]
contexto_municipal$superficie_km2 <- round(unname(s[contexto_municipal$cvegeo]), 2)
contexto_municipal$densidad <- round(contexto_municipal$poblacion / unname(s[contexto_municipal$cvegeo]), 1)
contexto_municipal_2025$superficie_km2 <- round(unname(a25[contexto_municipal_2025$cvegeo]), 2)
contexto_municipal_2025$densidad <- round(contexto_municipal_2025$poblacion / unname(a25[contexto_municipal_2025$cvegeo]), 1)
stopifnot(!anyNA(contexto_municipal$densidad), !anyNA(contexto_municipal_2025$densidad))

save(contexto_municipal, file = "data/contexto_municipal.rda", compress = "xz")
save(contexto_municipal_2025, file = "data/contexto_municipal_2025.rda", compress = "xz")
save(municipios_geo, file = "data/municipios_geo.rda", compress = "xz")
save(geo_2025, file = "R/sysdata.rda", compress = "xz")
message("Cambiaron de límite: ", paste(cambiaron, collapse = ", "), ". Nuevos: ", paste(nuevos, collapse = ", "))
