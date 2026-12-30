zip_falso <- function(dir) {
  uso <- unique(c("ENTIDAD", "MUN", "LOC", "AGEB", "MZA", "POBTOT", "TVIVPARHAB", contextoMX:::def_local$arriba, setdiff(contextoMX:::def_local$abajo, "")))
  fila <- function(ageb, mza, viv, x = "10") { f <- stats::setNames(rep(x, length(uso)), uso); f[c("ENTIDAD", "MUN", "LOC", "AGEB", "MZA", "POBTOT", "TVIVPARHAB")] <- c("09", "002", "0001", ageb, mza, "100", viv); f }
  d <- rbind(fila("0000", "000", "40"), fila("0010", "000", "40"), fila("0010", "001", "20", "*"), fila("0010", "002", "*", "*"), fila("001A", "000", "50"))
  csv <- file.path(dir, "RESAGEBURB_09CSV20.csv"); con <- file(csv, "w"); writeLines(paste0("\ufeff", paste(uso, collapse = ",")), con, useBytes = TRUE); writeLines(apply(d, 1, paste, collapse = ","), con); close(con)
  zip <- file.path(dir, "resageburb_09csv20.zip"); v <- setwd(dir); on.exit(setwd(v)); utils::zip(zip, basename(csv), flags = "-q", zip = Sys.which("zip")); zip
}

test_that("lee AGEB y manzanas y respeta lo que el INEGI oculta", {
  skip_if(!nzchar(Sys.which("zip")))
  dir <- withr::local_tempdir(); zip_falso(dir); withr::local_options(contextoMX.carpeta = dir)
  suppressMessages(a <- censo_local("CDMX"))
  expect_equal(a$cvegeo, c("0900200010010", "090020001001A"))
  expect_equal(a$pct_viv_internet, c(25, 20))
  suppressMessages(m <- censo_local("CDMX", "Azcapotzalco", "manzana"))
  expect_equal(m$cvegeo, c("0900200010010001", "0900200010010002"))
  expect_equal(m$pct_viv_internet, c(6.5, NA))
  expect_equal(nrow(attr(m, "variables")), 33)
  expect_error(suppressMessages(censo_local("CDMX", "Tlalpan")), "localidades urbanas")
  expect_error(censo_local("Narnia"), "No reconozco")
  expect_error(censo_local("CDMX", "Xoxoxo"), "No reconozco")
})

test_that("el mapa deja en gris lo que no conviene publicar", {
  skip_if_not_installed("sf"); skip_if_not_installed("ggplot2")
  dir <- withr::local_tempdir(); withr::local_options(contextoMX.carpeta = dir)
  g <- contextoMX::ageb_geo[startsWith(contextoMX::ageb_geo$cvegeo, "09002"), ][1:6, "cvegeo"]
  suppressWarnings(sf::st_write(sf::st_transform(g, 4326), file.path(dir, "x.geojson"), quiet = TRUE)); file.rename(file.path(dir, "x.geojson"), file.path(dir, "agebu_09002.json"))
  d <- data.frame(cvegeo = g$cvegeo, estimacion = 1:6 * 10, uso = c("no publicar", rep("publicable", 5)))
  m <- mapa_local(d, titulo = "Prueba")
  expect_s3_class(m, "ggplot"); expect_equal(sum(is.na(m$data$valor)), 1)
  expect_equal(sum(is.na(mapa_local(d, ocultar = FALSE)$data$valor)), 0)
  expect_error(mapa_local(transform(d, uso = "no publicar")), "confiable")
  expect_error(mapa_local(data.frame(cvegeo = "09002", estimacion = 1)), "13 caracteres")
})
