test_that("el catálogo describe todas las columnas, en los dos niveles", {
  c <- catalogo_variables()
  expect_setequal(c$variable, setdiff(names(contexto_municipal), c("cve_ent", "nombre_estado", "cve_mun", "cvegeo", "nombre_municipio")))
  a <- catalogo_variables(nivel = "ageb")
  expect_setequal(a$variable, setdiff(names(contexto_ageb), c("cvegeo", "cve_ent", "nombre_estado", "cve_mun", "cvegeo_mun", "nombre_municipio")))
  expect_false(anyNA(c$fuente)); expect_false(anyNA(a$fuente))
  expect_true(all(catalogo_variables("entorno")$tema == "entorno"))
  expect_error(catalogo_variables("deportes"), "No hay temas")
  expect_error(catalogo_variables("marginacion", nivel = "ageb"), "No hay temas")
})

test_that("los datos municipales son coherentes con el Censo", {
  x <- contexto_municipal
  expect_equal(nrow(x), 2469)
  expect_equal(sum(x$poblacion), 126014024)
  expect_equal(x$poblacion[x$cvegeo == "15058"], 1077208)
  expect_equal(sum(x$poblacion[x$cve_ent == "09"]), 9209944)
  expect_equal(length(unique(x$cve_ent)), 32)
  pct <- grep("^pct_", names(x), value = TRUE)
  for (v in pct) expect_true(all(x[[v]] >= 0 & x[[v]] <= 100, na.rm = TRUE), info = v)
  expect_true(all(territorioMX::es_cvegeo(x$cvegeo)))
  expect_setequal(municipios_geo$cvegeo, x$cvegeo)
  # A más marginación, índice más bajo
  expect_lt(stats::median(x$indice_marginacion[x$grado_marginacion == "Muy alto"]),
            stats::median(x$indice_marginacion[x$grado_marginacion == "Muy bajo"]))
})

test_that("los datos por AGEB suman lo que deben", {
  a <- contexto_ageb
  expect_true(all(a$cve_ent %in% c("09", "15")))
  expect_true(all(nchar(a$cvegeo) == 13))
  expect_false(anyDuplicated(a$cvegeo) > 0)
  expect_true(all(a$cvegeo_mun %in% contexto_municipal$cvegeo))
  # La población urbana por AGEB no rebasa la municipal
  s <- tapply(a$poblacion, a$cvegeo_mun, sum)
  expect_true(all(s <= contexto_municipal$poblacion[match(names(s), contexto_municipal$cvegeo)]))
  expect_gt(mean(a$cvegeo %in% ageb_geo$cvegeo), .97)
})

test_that("obtener_contexto filtra por estado, tema, variable y nivel", {
  r <- obtener_contexto("CDMX", temas = "traslados", mensajes = FALSE)
  expect_equal(nrow(r), 16)
  expect_true(all(catalogo_variables("traslados")$variable %in% names(r)))
  expect_message(obtener_contexto("Edomex", variables = "densidad"), "125 municipios")
  expect_equal(nrow(obtener_contexto("Jalisco", variables = "densidad", mensajes = FALSE)), 125)
  expect_error(obtener_contexto("Narnia"), "No reconozco")
  expect_error(obtener_contexto(variables = "nada"), "No conozco")
  r <- obtener_contexto("CDMX", temas = "entorno", nivel = "ageb", mensajes = FALSE)
  expect_true(all(r$cve_ent == "09"))
  expect_error(obtener_contexto("Jalisco", nivel = "ageb"), "AGEB")
  expect_error(obtener_contexto(variables = "indice_marginacion", nivel = "ageb"), "No conozco")
  skip_if_not_installed("sf")
  expect_s3_class(obtener_contexto("CDMX", variables = "densidad", geometria = TRUE, mensajes = FALSE), "sf")
  expect_s3_class(obtener_contexto("CDMX", variables = "densidad", geometria = TRUE, nivel = "ageb", mensajes = FALSE), "sf")
})

test_that("completar_contexto une por municipio en todo el país", {
  e <- data.frame(alcaldia = c("Iztapalapa", "COYOACAN", "Toluca", "Guadalajara"),
                  entidad = c("CDMX", "CDMX", "Edomex", "Jalisco"), h = 1:4)
  r <- completar_contexto(e, variables = c("poblacion", "pct_traslado_mas_1h"), mensajes = FALSE)
  expect_equal(r$cvegeo, c("09007", "09003", "15106", "14039"))
  expect_equal(r$poblacion, contexto_municipal$poblacion[match(r$cvegeo, contexto_municipal$cvegeo)])
  expect_error(completar_contexto(data.frame(estado = "CDMX")), "municipios")
  expect_error(completar_contexto(data.frame(municipio = "Toluca", estado = "Edomex", poblacion = 1), variables = "poblacion"), "ya tienen")
})

test_that("los flujos se filtran por estado o municipio", {
  f <- obtener_flujos(origen = "Edomex", destino = "CDMX", mensajes = FALSE)
  expect_true(all(substr(f$origen, 1, 2) == "15" & substr(f$destino, 1, 2) == "09"))
  expect_true(all(f$personas >= 100))
  expect_false(is.unsorted(rev(f$personas)))
  # Unos 870 mil mexiquenses trabajan en una alcaldía identificada de la capital
  expect_gt(sum(obtener_flujos("Edomex", "CDMX", minimo = 0, mensajes = FALSE)$personas), 8e5)
  g <- obtener_flujos(origen = "Nezahualcoyotl", mensajes = FALSE)
  expect_true(all(g$origen == "15058"))
  expect_true(all(obtener_flujos(destino = "19039", minimo = 0, mensajes = FALSE)$destino == "19039"))
  expect_message(obtener_flujos(destino = "CDMX"), "personas")
  expect_error(obtener_flujos(origen = "Narnia"), "No reconozco")
  expect_true(all(flujos_trabajo$origen != flujos_trabajo$destino))
  expect_true(all(flujos_trabajo$pct_de_ocupados_origen <= 100))
})

test_that("los mapas se dibujan y guardan", {
  skip_if_not_installed("ggplot2"); skip_if_not_installed("sf")
  m <- mapa_rapido("pct_traslado_mas_1h", "Edomex", firma = "@prueba")
  expect_s3_class(m, "ggplot")
  expect_s3_class(mapa_rapido("grado_marginacion", "Oaxaca", paleta = "olivo"), "ggplot")
  expect_s3_class(mapa_rapido("pct_pob_arboles", "CDMX", paleta = "verde", nivel = "ageb"), "ggplot")
  f <- tempfile(fileext = ".png")
  expect_message(guardar_mapa(m, f, "retrato"), "1080")
  expect_true(file.exists(f))
  expect_error(mapa_rapido("nada"), "variable")
  expect_error(mapa_rapido("densidad", paleta = "arcoiris"), "paleta")
  fl <- obtener_flujos(origen = "Edomex", destino = "CDMX", mensajes = FALSE)
  expect_s3_class(mapa_flujos(fl, n = 20), "ggplot")
  expect_error(mapa_flujos(data.frame(a = 1)), "obtener_flujos")
})

test_that("comparar_niveles ajusta el mismo modelo en municipios y AGEB", {
  r <- comparar_niveles(pct_pob_arboles ~ escolaridad_promedio + densidad, mensajes = FALSE)
  expect_equal(r$variable, c("escolaridad_promedio", "densidad"))
  a <- attr(r, "ajuste")
  expect_equal(a$unidades[1], 141)
  expect_gt(a$unidades[2], 6000)
  expect_type(r$mismo_signo, "logical")
  expect_message(comparar_niveles(pct_pob_arboles ~ escolaridad_promedio), "AGEB")
  expect_error(comparar_niveles(pct_pob_arboles ~ indice_marginacion), "dos niveles")
})
