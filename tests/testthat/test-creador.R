test_that("guardar_para_creador escribe CSV con las claves completas", {
  d <- data.frame(cvegeo = c(1001, 9015), cve_ent = c(1, 9), x = c(2.5, NA))
  expect_message(f <- guardar_para_creador(d, file.path(tempdir(), "mi.csv")), "2 filas")
  expect_match(f, "mi[.]csv$")
  r <- utils::read.csv(f, colClasses = "character")
  expect_equal(r$cvegeo, c("01001", "09015")); expect_equal(r$cve_ent, c("01", "09")); expect_equal(r$x, c("2.5", ""))
})

test_that("guardar_para_creador escribe GeoJSON en grados y reemplaza el archivo", {
  skip_if_not_installed("sf")
  x <- obtener_contexto("Colima", variables = "densidad", geometria = TRUE, mensajes = FALSE)
  f <- tempfile()
  for (i in 1:2) r <- guardar_para_creador(sf::st_transform(x, 6372), f, mensajes = FALSE)
  s <- sf::st_read(r, quiet = TRUE)
  expect_equal(nrow(s), nrow(x)); expect_equal(sort(s$cvegeo), sort(x$cvegeo)); expect_equal(sf::st_crs(s)$epsg, 4326L)
  expect_error(guardar_para_creador(sf::st_set_crs(x, NA), f), "coordenadas")
})

test_that("guardar_para_creador se detiene con entradas malas", {
  expect_error(guardar_para_creador(1:3, "a"), "data frame")
  expect_error(guardar_para_creador(data.frame(a = integer()), "a"), "filas")
  expect_error(guardar_para_creador(data.frame(a = I(list(1, 2))), "a"), "listas")
})
