fuentes <- c(
  censo = "INEGI, Censo de Poblaci\u00f3n y Vivienda 2020, principales resultados por localidad (ITER)",
  ampliado = "INEGI, Censo de Poblaci\u00f3n y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansi\u00f3n",
  entorno = "INEGI, Censo de Poblaci\u00f3n y Vivienda 2020, caracter\u00edsticas del entorno urbano (por manzana)",
  ageb = "INEGI, Censo de Poblaci\u00f3n y Vivienda 2020, resultados por AGEB y manzana urbana",
  denue = "INEGI, Directorio Estad\u00edstico Nacional de Unidades Econ\u00f3micas (DENUE), noviembre de 2026",
  marco = "INEGI, Marco Geoestad\u00edstico, diciembre de 2025",
  intercensal = "INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansi\u00f3n",
  conapo = "CONAPO, \u00cdndice de marginaci\u00f3n por municipio 2020"
)

fuentes_cortas <- c(
  censo = "INEGI, Censo 2020", ampliado = "INEGI, Censo 2020, cuestionario ampliado",
  entorno = "INEGI, Censo 2020, entorno urbano", ageb = "INEGI, Censo 2020 por AGEB",
  denue = "INEGI, DENUE 2026", marco = "INEGI, Marco Geoestad\u00edstico 2025", conapo = "CONAPO, 2020",
  intercensal = "INEGI, Encuesta Intercensal 2025"
)

filas <- function(variable, tema, descripcion, unidad, fuente, anio, calculo, nivel = "municipio")
  data.frame(variable, tema, descripcion, unidad, fuente = unname(fuentes[fuente]), anio, calculo, nivel)

catalogo_municipal <- function() {
  por10 <- "Establecimientos por cada 10 mil habitantes (poblaci\u00f3n 2020)."
  eu <- "Poblaci\u00f3n que vive en manzanas urbanas donde el INEGI registr\u00f3 el atributo en todas las vialidades que la rodean, entre la poblaci\u00f3n de manzanas con dato."
  eu_alg <- "Poblaci\u00f3n que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la poblaci\u00f3n de manzanas con dato."
  rbind(
    filas("poblacion", "poblacion", "Poblaci\u00f3n total", "personas", "censo", 2020, "Total municipal del Censo."),
    filas("pct_mujeres", "poblacion", "Mujeres", "% de la poblaci\u00f3n", "censo", 2020, "Mujeres entre poblaci\u00f3n total."),
    filas("pct_60_y_mas", "poblacion", "Personas de 60 a\u00f1os o m\u00e1s", "% de la poblaci\u00f3n", "censo", 2020, "Personas de 60 y m\u00e1s entre poblaci\u00f3n total."),
    filas("escolaridad_promedio", "poblacion", "Escolaridad promedio de las personas de 15 a\u00f1os o m\u00e1s", "a\u00f1os", "censo", 2020, "Grado promedio publicado por el INEGI."),
    filas("pct_sin_servicios_salud", "poblacion", "Personas sin afiliaci\u00f3n a servicios de salud", "% de la poblaci\u00f3n", "censo", 2020, "Sin afiliaci\u00f3n entre poblaci\u00f3n total."),
    filas("pct_discapacidad", "poblacion", "Personas con discapacidad", "% de la poblaci\u00f3n", "censo", 2020, "Con discapacidad entre poblaci\u00f3n total."),
    filas("pct_lengua_indigena", "poblacion", "Personas de 3 a\u00f1os o m\u00e1s que hablan una lengua ind\u00edgena", "% de la poblaci\u00f3n de 3 a\u00f1os o m\u00e1s", "censo", 2020, "Hablantes entre poblaci\u00f3n de 3 a\u00f1os o m\u00e1s."),
    filas("viviendas", "vivienda", "Viviendas particulares habitadas", "viviendas", "censo", 2020, "Total municipal del Censo."),
    filas("ocupantes_por_vivienda", "vivienda", "Ocupantes por vivienda", "personas", "censo", 2020, "Promedio publicado por el INEGI."),
    filas("pct_viv_agua_entubada", "vivienda", "Viviendas con agua entubada en la vivienda o en el terreno", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas. Incluye las que s\u00f3lo tienen toma en el patio o terreno."),
    filas("pct_viv_drenaje", "vivienda", "Viviendas con drenaje", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas."),
    filas("pct_viv_internet", "vivienda", "Viviendas con internet", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas."),
    filas("pct_viv_computadora", "vivienda", "Viviendas con computadora, laptop o tableta", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas."),
    filas("pct_viv_auto", "vivienda", "Viviendas con autom\u00f3vil o camioneta", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas."),
    filas("pct_viv_bicicleta", "vivienda", "Viviendas con bicicleta", "% de viviendas", "censo", 2020, "Entre viviendas particulares habitadas."),
    filas("superficie_km2", "territorio", "Superficie", "km\u00b2", "marco", 2025, "\u00c1rea del pol\u00edgono en proyecci\u00f3n c\u00f3nica conforme de Lambert (EPSG:6372)."),
    filas("densidad", "territorio", "Densidad de poblaci\u00f3n", "habitantes por km\u00b2", "censo", 2020, "Poblaci\u00f3n 2020 entre superficie del Marco Geoestad\u00edstico 2025."),
    filas("pct_pob_urbana", "entorno", "Poblaci\u00f3n que vive en manzanas urbanas", "% de la poblaci\u00f3n", "entorno", 2020, "Poblaci\u00f3n de las manzanas del levantamiento de entorno urbano entre poblaci\u00f3n total."),
    filas("pct_pob_arboles", "entorno", "Poblaci\u00f3n con \u00e1rboles o palmeras en todas las calles de su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu),
    filas("pct_pob_banqueta", "entorno", "Poblaci\u00f3n con banqueta en todas las calles de su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu),
    filas("pct_pob_alumbrado", "entorno", "Poblaci\u00f3n con alumbrado p\u00fablico en todas las calles de su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu),
    filas("pct_pob_rampas", "entorno", "Poblaci\u00f3n con rampa para silla de ruedas en todas las calles de su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu),
    filas("pct_pob_calle_pavimentada", "entorno", "Poblaci\u00f3n con todas las calles de su manzana pavimentadas o recubiertas", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu),
    filas("pct_pob_transporte_colectivo", "entorno", "Poblaci\u00f3n con parada o paso de transporte colectivo junto a su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu_alg),
    filas("pct_pob_ciclovia", "entorno", "Poblaci\u00f3n con ciclov\u00eda junto a su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu_alg),
    filas("pct_pob_comercio_ambulante", "entorno", "Poblaci\u00f3n con puestos ambulantes junto a su manzana", "% de la poblaci\u00f3n urbana", "entorno", 2020, eu_alg),
    filas("escuelas_basicas", "servicios", "Escuelas de preescolar, primaria y secundaria", "establecimientos", "denue", 2026, "SCIAN 61111 a 61114, p\u00fablicas y privadas."),
    filas("escuelas_basicas_10mil", "servicios", "Escuelas de educaci\u00f3n b\u00e1sica por 10 mil habitantes", "por 10 mil hab.", "denue", 2026, por10),
    filas("unidades_salud", "servicios", "Consultorios y hospitales", "establecimientos", "denue", 2026, "SCIAN 6211 y 622, p\u00fablicos y privados."),
    filas("unidades_salud_10mil", "servicios", "Consultorios y hospitales por 10 mil habitantes", "por 10 mil hab.", "denue", 2026, por10),
    filas("guarderias", "servicios", "Guarder\u00edas", "establecimientos", "denue", 2026, "SCIAN 62441, p\u00fablicas y privadas."),
    filas("guarderias_10mil", "servicios", "Guarder\u00edas por 10 mil habitantes", "por 10 mil hab.", "denue", 2026, por10),
    filas("espacios_culturales", "cultura", "Museos, sitios hist\u00f3ricos, bibliotecas, jardines bot\u00e1nicos y compa\u00f1\u00edas o recintos de espect\u00e1culos", "establecimientos", "denue", 2026, "SCIAN 71211, 712120, 71213, 51921, 7111 y 71131."),
    filas("espacios_culturales_10mil", "cultura", "Espacios culturales por 10 mil habitantes", "por 10 mil hab.", "denue", 2026, por10),
    filas("clubes_deportivos", "cultura", "Clubes y centros deportivos", "establecimientos", "denue", 2026, "SCIAN 71394, p\u00fablicos y privados."),
    filas("clubes_deportivos_10mil", "cultura", "Clubes deportivos por 10 mil habitantes", "por 10 mil hab.", "denue", 2026, por10),
    filas("ocupados_censo", "traslados", "Personas ocupadas que declararon d\u00f3nde trabajan", "personas (estimadas)", "ampliado", 2020, "Suma del factor de expansi\u00f3n."),
    filas("pct_trabaja_otro_municipio", "traslados", "Ocupados que trabajan en otro municipio o alcald\u00eda", "% de ocupados", "ampliado", 2020, "Municipio de trabajo distinto al de residencia, dentro o fuera del estado."),
    filas("pct_trabaja_otra_entidad", "traslados", "Ocupados que trabajan en otro estado", "% de ocupados", "ampliado", 2020, "Entidad de trabajo distinta a la de residencia."),
    filas("pct_traslado_mas_1h", "traslados", "Ocupados que tardan m\u00e1s de una hora en llegar a su trabajo", "% de quienes se trasladan", "ampliado", 2020, "Respuestas \u201cm\u00e1s de 1 hora\u201d y \u201cm\u00e1s de 2 horas\u201d entre quienes dieron un tiempo."),
    filas("pct_transporte_publico", "traslados", "Ocupados que van al trabajo en transporte p\u00fablico", "% de quienes se trasladan", "ampliado", 2020, "Primer medio: metro o tren, troleb\u00fas, metrob\u00fas, o autob\u00fas, combi o microb\u00fas."),
    filas("pct_a_pie_o_bici", "traslados", "Ocupados que van al trabajo a pie o en bicicleta", "% de quienes se trasladan", "ampliado", 2020, "Primer medio declarado."),
    filas("pct_auto_o_moto", "traslados", "Ocupados que van al trabajo en auto o motocicleta", "% de quienes se trasladan", "ampliado", 2020, "Primer medio declarado."),
    filas("pct_destino_no_especificado", "traslados", "Ocupados sin municipio de trabajo especificado", "% de ocupados", "ampliado", 2020, "Sin entidad o con municipio 999. Sirve para juzgar la calidad de los flujos."),
    filas("pct_estudia_otro_municipio", "traslados", "Estudiantes que estudian en otro municipio o alcald\u00eda", "% de estudiantes", "ampliado", 2020, "Municipio de la escuela distinto al de residencia."),
    filas("indice_marginacion", "marginacion", "\u00cdndice de marginaci\u00f3n", "\u00edndice (mayor = menos marginaci\u00f3n)", "conapo", 2020, "Publicado por el CONAPO."),
    filas("grado_marginacion", "marginacion", "Grado de marginaci\u00f3n", "categor\u00eda", "conapo", 2020, "Publicado por el CONAPO.")
  )
}

catalogo_ageb <- function() {
  m <- catalogo_municipal()
  comunes <- c("poblacion", "pct_60_y_mas", "escolaridad_promedio", "pct_sin_servicios_salud", "pct_viv_agua_entubada",
               "pct_viv_internet", "pct_viv_auto", "viviendas", "pct_pob_arboles", "pct_pob_banqueta", "pct_pob_alumbrado",
               "pct_pob_transporte_colectivo", "escuelas_basicas", "unidades_salud", "espacios_culturales",
               "superficie_km2", "densidad")
  a <- m[match(comunes, m$variable), ]
  a$fuente[a$fuente == fuentes[["censo"]]] <- fuentes[["ageb"]]
  a$calculo <- sub("Total municipal del Censo.", "Total de la AGEB urbana en el Censo.", a$calculo, fixed = TRUE)
  a <- rbind(a,
    filas("pct_0_a_14", "poblacion", "Ni\u00f1as, ni\u00f1os y adolescentes de 0 a 14 a\u00f1os", "% de la poblaci\u00f3n", "ageb", 2020, "Poblaci\u00f3n de 0 a 14 a\u00f1os entre poblaci\u00f3n total."),
    filas("comercio_alimentos", "servicios", "Tiendas de abarrotes y alimentos", "establecimientos", "denue", 2026, "SCIAN 4611, comercio al por menor de abarrotes, alimentos, bebidas y hielo."))
  a$nivel <- "ageb"
  a
}

catalogo_2025 <- function() {
  m <- catalogo_municipal()
  a <- m[match(c("poblacion", "pct_mujeres", "pct_60_y_mas", "escolaridad_promedio", "pct_sin_servicios_salud", "pct_discapacidad",
                 "pct_lengua_indigena", "viviendas", "ocupantes_por_vivienda", "pct_viv_agua_entubada", "pct_viv_drenaje",
                 "pct_viv_internet", "pct_viv_computadora", "pct_viv_auto", "pct_trabaja_otro_municipio", "pct_traslado_mas_1h",
                 "pct_transporte_publico", "pct_a_pie_o_bici", "pct_auto_o_moto", "superficie_km2", "densidad"), m$variable), ]
  eic <- a$variable != "superficie_km2"
  a$fuente[eic] <- fuentes[["intercensal"]]; a$anio <- 2025
  a$descripcion[a$variable == "poblacion"] <- "Poblaci\u00f3n en viviendas particulares habitadas"
  a$calculo[a$variable == "poblacion"] <- "Suma del factor de expansi\u00f3n. No incluye viviendas colectivas, as\u00ed que no es comparable con el total del Censo."
  a$calculo[a$variable == "viviendas"] <- "Suma del factor de expansi\u00f3n."
  a$calculo[a$variable == "escolaridad_promedio"] <- "Promedio de a\u00f1os aprobados de las personas de 15 a\u00f1os o m\u00e1s."
  a$calculo[a$variable == "ocupantes_por_vivienda"] <- "Promedio de residentes por vivienda."
  a$calculo[a$variable == "densidad"] <- "Poblaci\u00f3n en viviendas particulares 2025 entre superficie del Marco Geoestad\u00edstico 2025."
  a <- rbind(a,
    filas("pct_afrodescendiente", "poblacion", "Personas que se consideran afromexicanas o afrodescendientes", "% de la poblaci\u00f3n", "intercensal", 2025, "Entre quienes respondieron."),
    filas("pct_viv_agua_dentro", "vivienda", "Viviendas con agua entubada dentro de la vivienda", "% de viviendas", "intercensal", 2025, "Entre viviendas particulares habitadas. No cuenta la toma en el patio o terreno."),
    filas("pct_viv_sin_agua_entubada", "vivienda", "Viviendas sin agua entubada", "% de viviendas", "intercensal", 2025, "Ni en la vivienda ni en el terreno."),
    filas("pct_viv_piso_tierra", "vivienda", "Viviendas con piso de tierra", "% de viviendas", "intercensal", 2025, "Entre viviendas particulares habitadas."))
  a[order(match(a$tema, unique(m$tema))), ]
}

crear_catalogo <- function(nivel = "municipio", anio = 2020) {
  if (nivel == "ageb") catalogo_ageb() else if (anio == 2025) catalogo_2025() else catalogo_municipal()
}

revisar_anio <- function(anio, nivel = "municipio") {
  anio <- suppressWarnings(as.numeric(anio))
  if (length(anio) != 1 || !anio %in% c(2020, 2025))
    cli::cli_abort(c("{.arg anio} debe ser 2020 o 2025.", "i" = "2020 usa el Censo; 2025, la Encuesta Intercensal."))
  if (anio == 2025 && nivel == "ageb")
    cli::cli_abort(c("La Encuesta Intercensal 2025 no tiene resultados por AGEB.", "i" = "Usa {.code nivel = \"municipio\"} o {.code anio = 2020}."))
  anio
}

#' Variables disponibles
#'
#' Qué trae el paquete: cada variable con su tema, su descripción, su unidad,
#' su fuente, su año y cómo se calculó. Úsalo para citar bien cada dato.
#'
#' @param tema Opcional: uno o varios de `"poblacion"`, `"vivienda"`,
#'   `"territorio"`, `"entorno"`, `"servicios"`, `"cultura"`, `"traslados"` y
#'   `"marginacion"`.
#' @param nivel `"municipio"` (todo el país) o `"ageb"` (AGEB urbanas de la
#'   Ciudad de México y del Estado de México).
#' @param anio `2020` (Censo y otras fuentes, el catálogo completo) o `2025`
#'   (Encuesta Intercensal, sólo municipios).
#' @return Un data frame con una fila por variable.
#' @examples
#' catalogo_variables()
#' catalogo_variables("entorno")
#' catalogo_variables(nivel = "ageb")
#' catalogo_variables("vivienda", anio = 2025)
#' @export
catalogo_variables <- function(tema = NULL, nivel = c("municipio", "ageb"), anio = 2020) {
  nivel <- match.arg(nivel)
  anio <- revisar_anio(anio, nivel)
  c <- crear_catalogo(nivel, anio)
  if (!is.null(tema)) {
    malos <- setdiff(tema, unique(c$tema))
    if (length(malos)) {
      txt <- y_lista(malos); ok <- y_lista(unique(c$tema))
      cli::cli_abort(c("No hay temas llamados {txt} en el nivel {nivel} de {anio}.", "i" = "Los temas son: {ok}."))
    }
    c <- c[c$tema %in% tema, ]
  }
  row.names(c) <- NULL
  c
}
