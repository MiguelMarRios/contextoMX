test_that("los datos de 2025 reproducen las cifras del INEGI", {
  x <- contexto_municipal_2025
  expect_equal(nrow(x), 2478)
  expect_equal(sum(x$poblacion), 130393389)
  expect_equal(sum(x$poblacion[x$cve_ent == "06"]), 758987)
  nac <- function(v, w = "viviendas") round(weighted.mean(x[[v]], x[[w]], na.rm = TRUE), 1)
  expect_equal(nac("pct_viv_agua_dentro"), 82.4, tolerance = 0.002)
  expect_equal(nac("pct_viv_internet"), 75.7, tolerance = 0.002)
  expect_equal(nac("pct_viv_computadora"), 39.3, tolerance = 0.003)
  expect_equal(nac("pct_viv_auto"), 49.9, tolerance = 0.003)
  expect_equal(nac("pct_discapacidad", "poblacion"), 4.9, tolerance = 0.01)
})

test_that("el catálogo de 2025 describe todas las columnas y la precisión las cubre", {
  c <- catalogo_variables(anio = 2025)
  id <- c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio")
  expect_setequal(c$variable, setdiff(names(contexto_municipal_2025), id))
  expect_true(all(c$anio == 2025)); expect_false(anyNA(c$fuente)); expect_false(anyDuplicated(c$variable) > 0)
  expect_setequal(unique(precision_2025$variable), setdiff(c$variable, c("poblacion", "viviendas", "superficie_km2", "densidad")))
  expect_true(all(precision_2025$cv >= 0, na.rm = TRUE))
  expect_error(catalogo_variables(anio = 2025, nivel = "ageb"), "AGEB")
  expect_error(catalogo_variables(anio = 2015), "2020 o 2025")
})

test_that("obtener_contexto y completar_contexto usan el año pedido", {
  r <- obtener_contexto("Sinaloa", variables = "pct_viv_agua_dentro", anio = 2025, mensajes = FALSE)
  expect_equal(nrow(r), 20)
  expect_true("Juan Jos\u00e9 R\u00edos" %in% r$nombre_municipio)
  expect_message(obtener_contexto("Oaxaca", variables = "pct_afrodescendiente", anio = 2025), "precisi\u00f3n baja")
  expect_error(obtener_contexto(variables = "pct_pob_arboles", anio = 2025), "No conozco")
  e <- data.frame(municipio = "Toluca", estado = "Edomex")
  r <- completar_contexto(e, variables = "pct_viv_internet", anio = 2025, mensajes = FALSE)
  expect_equal(r$pct_viv_internet, contexto_municipal_2025$pct_viv_internet[contexto_municipal_2025$cvegeo == "15106"])
})

test_that("cada año usa sus límites y no quedan huecos", {
  skip_if_not_installed("sf")
  a <- obtener_contexto("Sinaloa", variables = "poblacion", geometria = TRUE, mensajes = FALSE)
  b <- obtener_contexto("Sinaloa", variables = "poblacion", geometria = TRUE, anio = 2025, mensajes = FALSE)
  expect_equal(c(nrow(a), nrow(b)), c(18, 20))
  sup <- function(x) sum(as.numeric(sf::st_area(x))) / 1e6
  expect_equal(sup(a), sup(b), tolerance = 0.002)
  expect_equal(sum(contexto_municipal$superficie_km2), sum(contexto_municipal_2025$superficie_km2), tolerance = 0.002)
  mx <- function(d) d$superficie_km2[d$cvegeo == "02002"]
  expect_gt(mx(contexto_municipal), 1.3 * mx(contexto_municipal_2025))
})

test_that("comparar_anios separa los cambios del error de muestreo", {
  r <- comparar_anios("pct_viv_internet", mensajes = FALSE)
  expect_equal(nrow(r) + 7, 2478 - length(unique(unlist(territorioMX::cambios_municipales[, c("cvegeo_nuevo", "cvegeo_origen")]))))
  expect_gt(mean(r$significativo & r$cambio > 0, na.rm = TRUE), 0.9)
  expect_true(all(r$li <= r$cambio & r$cambio <= r$ls, na.rm = TRUE))
  i <- r[r$cvegeo == "09007", ]; p <- precision_2025$cv[precision_2025$cvegeo == "09007" & precision_2025$variable == "pct_viv_internet"]
  expect_equal(i$ls - i$cambio, qnorm(.95) * i$y2025 * p / 100, tolerance = 0.02)
  expect_error(comparar_anios("poblacion"), "miden igual")
  expect_message(comparar_anios("pct_viv_auto", "Sinaloa"), "cambiaron")
})

test_that("mapa_rapido dibuja 2025 y marca lo poco preciso", {
  skip_if_not_installed("ggplot2"); skip_if_not_installed("sf")
  m <- mapa_rapido("pct_afrodescendiente", "Guerrero", anio = 2025)
  expect_s3_class(m, "ggplot")
  expect_true(anyNA(m$data$.c))
  expect_match(m$labels$caption, "Intercensal 2025")
})
