# Variables disponibles

Qué trae el paquete: cada variable con su tema, su descripción, su
unidad, su fuente, su año y cómo se calculó. Úsalo para citar bien cada
dato.

## Usage

``` r
catalogo_variables(tema = NULL, nivel = c("municipio", "ageb"), anio = 2020)
```

## Arguments

- tema:

  Opcional: uno o varios de `"poblacion"`, `"vivienda"`, `"territorio"`,
  `"entorno"`, `"servicios"`, `"cultura"`, `"traslados"` y
  `"marginacion"`.

- nivel:

  `"municipio"` (todo el país) o `"ageb"` (AGEB urbanas de la Ciudad de
  México y del Estado de México).

- anio:

  `2020` (Censo y otras fuentes, el catálogo completo) o `2025`
  (Encuesta Intercensal, sólo municipios).

## Value

Un data frame con una fila por variable.

## Examples

``` r
catalogo_variables()
#>                        variable        tema
#> 1                     poblacion   poblacion
#> 2                   pct_mujeres   poblacion
#> 3                  pct_60_y_mas   poblacion
#> 4          escolaridad_promedio   poblacion
#> 5       pct_sin_servicios_salud   poblacion
#> 6              pct_discapacidad   poblacion
#> 7           pct_lengua_indigena   poblacion
#> 8                     viviendas    vivienda
#> 9        ocupantes_por_vivienda    vivienda
#> 10        pct_viv_agua_entubada    vivienda
#> 11              pct_viv_drenaje    vivienda
#> 12             pct_viv_internet    vivienda
#> 13          pct_viv_computadora    vivienda
#> 14                 pct_viv_auto    vivienda
#> 15            pct_viv_bicicleta    vivienda
#> 16               superficie_km2  territorio
#> 17                     densidad  territorio
#> 18               pct_pob_urbana     entorno
#> 19              pct_pob_arboles     entorno
#> 20             pct_pob_banqueta     entorno
#> 21            pct_pob_alumbrado     entorno
#> 22               pct_pob_rampas     entorno
#> 23    pct_pob_calle_pavimentada     entorno
#> 24 pct_pob_transporte_colectivo     entorno
#> 25             pct_pob_ciclovia     entorno
#> 26   pct_pob_comercio_ambulante     entorno
#> 27             escuelas_basicas   servicios
#> 28       escuelas_basicas_10mil   servicios
#> 29               unidades_salud   servicios
#> 30         unidades_salud_10mil   servicios
#> 31                   guarderias   servicios
#> 32             guarderias_10mil   servicios
#> 33          espacios_culturales     cultura
#> 34    espacios_culturales_10mil     cultura
#> 35            clubes_deportivos     cultura
#> 36      clubes_deportivos_10mil     cultura
#> 37               ocupados_censo   traslados
#> 38   pct_trabaja_otro_municipio   traslados
#> 39     pct_trabaja_otra_entidad   traslados
#> 40          pct_traslado_mas_1h   traslados
#> 41       pct_transporte_publico   traslados
#> 42             pct_a_pie_o_bici   traslados
#> 43              pct_auto_o_moto   traslados
#> 44  pct_destino_no_especificado   traslados
#> 45   pct_estudia_otro_municipio   traslados
#> 46           indice_marginacion marginacion
#> 47            grado_marginacion marginacion
#>                                                                                          descripcion
#> 1                                                                                    Población total
#> 2                                                                                            Mujeres
#> 3                                                                          Personas de 60 años o más
#> 4                                              Escolaridad promedio de las personas de 15 años o más
#> 5                                                       Personas sin afiliación a servicios de salud
#> 6                                                                          Personas con discapacidad
#> 7                                            Personas de 3 años o más que hablan una lengua indígena
#> 8                                                                   Viviendas particulares habitadas
#> 9                                                                             Ocupantes por vivienda
#> 10                                        Viviendas con agua entubada en la vivienda o en el terreno
#> 11                                                                             Viviendas con drenaje
#> 12                                                                            Viviendas con internet
#> 13                                                       Viviendas con computadora, laptop o tableta
#> 14                                                               Viviendas con automóvil o camioneta
#> 15                                                                           Viviendas con bicicleta
#> 16                                                                                        Superficie
#> 17                                                                             Densidad de población
#> 18                                                            Población que vive en manzanas urbanas
#> 19                                Población con árboles o palmeras en todas las calles de su manzana
#> 20                                          Población con banqueta en todas las calles de su manzana
#> 21                                 Población con alumbrado público en todas las calles de su manzana
#> 22                        Población con rampa para silla de ruedas en todas las calles de su manzana
#> 23                           Población con todas las calles de su manzana pavimentadas o recubiertas
#> 24                            Población con parada o paso de transporte colectivo junto a su manzana
#> 25                                                         Población con ciclovía junto a su manzana
#> 26                                               Población con puestos ambulantes junto a su manzana
#> 27                                                     Escuelas de preescolar, primaria y secundaria
#> 28                                                Escuelas de educación básica por 10 mil habitantes
#> 29                                                                         Consultorios y hospitales
#> 30                                                   Consultorios y hospitales por 10 mil habitantes
#> 31                                                                                        Guarderías
#> 32                                                                  Guarderías por 10 mil habitantes
#> 33 Museos, sitios históricos, bibliotecas, jardines botánicos y compañías o recintos de espectáculos
#> 34                                                         Espacios culturales por 10 mil habitantes
#> 35                                                                       Clubes y centros deportivos
#> 36                                                           Clubes deportivos por 10 mil habitantes
#> 37                                                   Personas ocupadas que declararon dónde trabajan
#> 38                                                Ocupados que trabajan en otro municipio o alcaldía
#> 39                                                              Ocupados que trabajan en otro estado
#> 40                                        Ocupados que tardan más de una hora en llegar a su trabajo
#> 41                                                 Ocupados que van al trabajo en transporte público
#> 42                                                  Ocupados que van al trabajo a pie o en bicicleta
#> 43                                                 Ocupados que van al trabajo en auto o motocicleta
#> 44                                                    Ocupados sin municipio de trabajo especificado
#> 45                                             Estudiantes que estudian en otro municipio o alcaldía
#> 46                                                                             Índice de marginación
#> 47                                                                              Grado de marginación
#>                                unidad
#> 1                            personas
#> 2                   % de la población
#> 3                   % de la población
#> 4                                años
#> 5                   % de la población
#> 6                   % de la población
#> 7   % de la población de 3 años o más
#> 8                           viviendas
#> 9                            personas
#> 10                     % de viviendas
#> 11                     % de viviendas
#> 12                     % de viviendas
#> 13                     % de viviendas
#> 14                     % de viviendas
#> 15                     % de viviendas
#> 16                                km²
#> 17                 habitantes por km²
#> 18                  % de la población
#> 19           % de la población urbana
#> 20           % de la población urbana
#> 21           % de la población urbana
#> 22           % de la población urbana
#> 23           % de la población urbana
#> 24           % de la población urbana
#> 25           % de la población urbana
#> 26           % de la población urbana
#> 27                   establecimientos
#> 28                    por 10 mil hab.
#> 29                   establecimientos
#> 30                    por 10 mil hab.
#> 31                   establecimientos
#> 32                    por 10 mil hab.
#> 33                   establecimientos
#> 34                    por 10 mil hab.
#> 35                   establecimientos
#> 36                    por 10 mil hab.
#> 37               personas (estimadas)
#> 38                      % de ocupados
#> 39                      % de ocupados
#> 40          % de quienes se trasladan
#> 41          % de quienes se trasladan
#> 42          % de quienes se trasladan
#> 43          % de quienes se trasladan
#> 44                      % de ocupados
#> 45                   % de estudiantes
#> 46 índice (mayor = menos marginación)
#> 47                          categoría
#>                                                                                                              fuente
#> 1                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 2                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 3                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 4                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 5                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 6                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 7                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 8                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 9                            INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 10                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 11                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 12                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 13                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 14                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 15                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 16                                                                   INEGI, Marco Geoestadístico, diciembre de 2025
#> 17                           INEGI, Censo de Población y Vivienda 2020, principales resultados por localidad (ITER)
#> 18                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 19                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 20                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 21                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 22                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 23                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 24                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 25                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 26                      INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 27                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 28                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 29                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 30                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 31                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 32                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 33                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 34                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 35                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 36                         INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 37 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 38 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 39 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 40 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 41 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 42 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 43 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 44 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 45 INEGI, Censo de Población y Vivienda 2020, cuestionario ampliado (muestra), ponderado con su factor de expansión
#> 46                                                                 CONAPO, Índice de marginación por municipio 2020
#> 47                                                                 CONAPO, Índice de marginación por municipio 2020
#>    anio
#> 1  2020
#> 2  2020
#> 3  2020
#> 4  2020
#> 5  2020
#> 6  2020
#> 7  2020
#> 8  2020
#> 9  2020
#> 10 2020
#> 11 2020
#> 12 2020
#> 13 2020
#> 14 2020
#> 15 2020
#> 16 2025
#> 17 2020
#> 18 2020
#> 19 2020
#> 20 2020
#> 21 2020
#> 22 2020
#> 23 2020
#> 24 2020
#> 25 2020
#> 26 2020
#> 27 2026
#> 28 2026
#> 29 2026
#> 30 2026
#> 31 2026
#> 32 2026
#> 33 2026
#> 34 2026
#> 35 2026
#> 36 2026
#> 37 2020
#> 38 2020
#> 39 2020
#> 40 2020
#> 41 2020
#> 42 2020
#> 43 2020
#> 44 2020
#> 45 2020
#> 46 2020
#> 47 2020
#>                                                                                                                                                       calculo
#> 1                                                                                                                                  Total municipal del Censo.
#> 2                                                                                                                              Mujeres entre población total.
#> 3                                                                                                                 Personas de 60 y más entre población total.
#> 4                                                                                                                      Grado promedio publicado por el INEGI.
#> 5                                                                                                                       Sin afiliación entre población total.
#> 6                                                                                                                     Con discapacidad entre población total.
#> 7                                                                                                                  Hablantes entre población de 3 años o más.
#> 8                                                                                                                                  Total municipal del Censo.
#> 9                                                                                                                            Promedio publicado por el INEGI.
#> 10                                                            Entre viviendas particulares habitadas. Incluye las que sólo tienen toma en el patio o terreno.
#> 11                                                                                                                    Entre viviendas particulares habitadas.
#> 12                                                                                                                    Entre viviendas particulares habitadas.
#> 13                                                                                                                    Entre viviendas particulares habitadas.
#> 14                                                                                                                    Entre viviendas particulares habitadas.
#> 15                                                                                                                    Entre viviendas particulares habitadas.
#> 16                                                                                    Área del polígono en proyección cónica conforme de Lambert (EPSG:6372).
#> 17                                                                                             Población 2020 entre superficie del Marco Geoestadístico 2025.
#> 18                                                                       Población de las manzanas del levantamiento de entorno urbano entre población total.
#> 19 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 20 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 21 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 22 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 23 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 24                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 25                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 26                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 27                                                                                                                  SCIAN 61111 a 61114, públicas y privadas.
#> 28                                                                                              Establecimientos por cada 10 mil habitantes (población 2020).
#> 29                                                                                                                     SCIAN 6211 y 622, públicos y privados.
#> 30                                                                                              Establecimientos por cada 10 mil habitantes (población 2020).
#> 31                                                                                                                          SCIAN 62441, públicas y privadas.
#> 32                                                                                              Establecimientos por cada 10 mil habitantes (población 2020).
#> 33                                                                                                           SCIAN 71211, 712120, 71213, 51921, 7111 y 71131.
#> 34                                                                                              Establecimientos por cada 10 mil habitantes (población 2020).
#> 35                                                                                                                          SCIAN 71394, públicos y privados.
#> 36                                                                                              Establecimientos por cada 10 mil habitantes (población 2020).
#> 37                                                                                                                              Suma del factor de expansión.
#> 38                                                                                 Municipio de trabajo distinto al de residencia, dentro o fuera del estado.
#> 39                                                                                                            Entidad de trabajo distinta a la de residencia.
#> 40                                                                              Respuestas “más de 1 hora” y “más de 2 horas” entre quienes dieron un tiempo.
#> 41                                                                               Primer medio: metro o tren, trolebús, metrobús, o autobús, combi o microbús.
#> 42                                                                                                                                    Primer medio declarado.
#> 43                                                                                                                                    Primer medio declarado.
#> 44                                                                               Sin entidad o con municipio 999. Sirve para juzgar la calidad de los flujos.
#> 45                                                                                                         Municipio de la escuela distinto al de residencia.
#> 46                                                                                                                                   Publicado por el CONAPO.
#> 47                                                                                                                                   Publicado por el CONAPO.
#>        nivel
#> 1  municipio
#> 2  municipio
#> 3  municipio
#> 4  municipio
#> 5  municipio
#> 6  municipio
#> 7  municipio
#> 8  municipio
#> 9  municipio
#> 10 municipio
#> 11 municipio
#> 12 municipio
#> 13 municipio
#> 14 municipio
#> 15 municipio
#> 16 municipio
#> 17 municipio
#> 18 municipio
#> 19 municipio
#> 20 municipio
#> 21 municipio
#> 22 municipio
#> 23 municipio
#> 24 municipio
#> 25 municipio
#> 26 municipio
#> 27 municipio
#> 28 municipio
#> 29 municipio
#> 30 municipio
#> 31 municipio
#> 32 municipio
#> 33 municipio
#> 34 municipio
#> 35 municipio
#> 36 municipio
#> 37 municipio
#> 38 municipio
#> 39 municipio
#> 40 municipio
#> 41 municipio
#> 42 municipio
#> 43 municipio
#> 44 municipio
#> 45 municipio
#> 46 municipio
#> 47 municipio
catalogo_variables("entorno")
#>                       variable    tema
#> 1               pct_pob_urbana entorno
#> 2              pct_pob_arboles entorno
#> 3             pct_pob_banqueta entorno
#> 4            pct_pob_alumbrado entorno
#> 5               pct_pob_rampas entorno
#> 6    pct_pob_calle_pavimentada entorno
#> 7 pct_pob_transporte_colectivo entorno
#> 8             pct_pob_ciclovia entorno
#> 9   pct_pob_comercio_ambulante entorno
#>                                                                  descripcion
#> 1                                     Población que vive en manzanas urbanas
#> 2         Población con árboles o palmeras en todas las calles de su manzana
#> 3                   Población con banqueta en todas las calles de su manzana
#> 4          Población con alumbrado público en todas las calles de su manzana
#> 5 Población con rampa para silla de ruedas en todas las calles de su manzana
#> 6    Población con todas las calles de su manzana pavimentadas o recubiertas
#> 7     Población con parada o paso de transporte colectivo junto a su manzana
#> 8                                  Población con ciclovía junto a su manzana
#> 9                        Población con puestos ambulantes junto a su manzana
#>                     unidad
#> 1        % de la población
#> 2 % de la población urbana
#> 3 % de la población urbana
#> 4 % de la población urbana
#> 5 % de la población urbana
#> 6 % de la población urbana
#> 7 % de la población urbana
#> 8 % de la población urbana
#> 9 % de la población urbana
#>                                                                                        fuente
#> 1 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 2 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 3 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 4 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 5 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 6 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 7 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 8 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 9 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#>   anio
#> 1 2020
#> 2 2020
#> 3 2020
#> 4 2020
#> 5 2020
#> 6 2020
#> 7 2020
#> 8 2020
#> 9 2020
#>                                                                                                                                                      calculo
#> 1                                                                       Población de las manzanas del levantamiento de entorno urbano entre población total.
#> 2 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 3 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 4 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 5 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 6 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 7                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 8                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 9                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#>       nivel
#> 1 municipio
#> 2 municipio
#> 3 municipio
#> 4 municipio
#> 5 municipio
#> 6 municipio
#> 7 municipio
#> 8 municipio
#> 9 municipio
catalogo_variables(nivel = "ageb")
#>                        variable       tema
#> 1                     poblacion  poblacion
#> 2                  pct_60_y_mas  poblacion
#> 3          escolaridad_promedio  poblacion
#> 4       pct_sin_servicios_salud  poblacion
#> 5         pct_viv_agua_entubada   vivienda
#> 6              pct_viv_internet   vivienda
#> 7                  pct_viv_auto   vivienda
#> 8                     viviendas   vivienda
#> 9               pct_pob_arboles    entorno
#> 10             pct_pob_banqueta    entorno
#> 11            pct_pob_alumbrado    entorno
#> 12 pct_pob_transporte_colectivo    entorno
#> 13             escuelas_basicas  servicios
#> 14               unidades_salud  servicios
#> 15          espacios_culturales    cultura
#> 16               superficie_km2 territorio
#> 17                     densidad territorio
#> 18                   pct_0_a_14  poblacion
#> 19           comercio_alimentos  servicios
#>                                                                                          descripcion
#> 1                                                                                    Población total
#> 2                                                                          Personas de 60 años o más
#> 3                                              Escolaridad promedio de las personas de 15 años o más
#> 4                                                       Personas sin afiliación a servicios de salud
#> 5                                         Viviendas con agua entubada en la vivienda o en el terreno
#> 6                                                                             Viviendas con internet
#> 7                                                                Viviendas con automóvil o camioneta
#> 8                                                                   Viviendas particulares habitadas
#> 9                                 Población con árboles o palmeras en todas las calles de su manzana
#> 10                                          Población con banqueta en todas las calles de su manzana
#> 11                                 Población con alumbrado público en todas las calles de su manzana
#> 12                            Población con parada o paso de transporte colectivo junto a su manzana
#> 13                                                     Escuelas de preescolar, primaria y secundaria
#> 14                                                                         Consultorios y hospitales
#> 15 Museos, sitios históricos, bibliotecas, jardines botánicos y compañías o recintos de espectáculos
#> 16                                                                                        Superficie
#> 17                                                                             Densidad de población
#> 18                                                        Niñas, niños y adolescentes de 0 a 14 años
#> 19                                                                  Tiendas de abarrotes y alimentos
#>                      unidad
#> 1                  personas
#> 2         % de la población
#> 3                      años
#> 4         % de la población
#> 5            % de viviendas
#> 6            % de viviendas
#> 7            % de viviendas
#> 8                 viviendas
#> 9  % de la población urbana
#> 10 % de la población urbana
#> 11 % de la población urbana
#> 12 % de la población urbana
#> 13         establecimientos
#> 14         establecimientos
#> 15         establecimientos
#> 16                      km²
#> 17       habitantes por km²
#> 18        % de la población
#> 19         establecimientos
#>                                                                                         fuente
#> 1              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 2              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 3              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 4              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 5              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 6              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 7              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 8              INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 9  INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 10 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 11 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 12 INEGI, Censo de Población y Vivienda 2020, características del entorno urbano (por manzana)
#> 13    INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 14    INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 15    INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#> 16                                              INEGI, Marco Geoestadístico, diciembre de 2025
#> 17             INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 18             INEGI, Censo de Población y Vivienda 2020, resultados por AGEB y manzana urbana
#> 19    INEGI, Directorio Estadístico Nacional de Unidades Económicas (DENUE), noviembre de 2026
#>    anio
#> 1  2020
#> 2  2020
#> 3  2020
#> 4  2020
#> 5  2020
#> 6  2020
#> 7  2020
#> 8  2020
#> 9  2020
#> 10 2020
#> 11 2020
#> 12 2020
#> 13 2026
#> 14 2026
#> 15 2026
#> 16 2025
#> 17 2020
#> 18 2020
#> 19 2026
#>                                                                                                                                                       calculo
#> 1                                                                                                                        Total de la AGEB urbana en el Censo.
#> 2                                                                                                                 Personas de 60 y más entre población total.
#> 3                                                                                                                      Grado promedio publicado por el INEGI.
#> 4                                                                                                                       Sin afiliación entre población total.
#> 5                                                             Entre viviendas particulares habitadas. Incluye las que sólo tienen toma en el patio o terreno.
#> 6                                                                                                                     Entre viviendas particulares habitadas.
#> 7                                                                                                                     Entre viviendas particulares habitadas.
#> 8                                                                                                                        Total de la AGEB urbana en el Censo.
#> 9  Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 10 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 11 Población que vive en manzanas urbanas donde el INEGI registró el atributo en todas las vialidades que la rodean, entre la población de manzanas con dato.
#> 12                         Población que vive en manzanas urbanas con el atributo en al menos una de sus vialidades, entre la población de manzanas con dato.
#> 13                                                                                                                  SCIAN 61111 a 61114, públicas y privadas.
#> 14                                                                                                                     SCIAN 6211 y 622, públicos y privados.
#> 15                                                                                                           SCIAN 71211, 712120, 71213, 51921, 7111 y 71131.
#> 16                                                                                    Área del polígono en proyección cónica conforme de Lambert (EPSG:6372).
#> 17                                                                                             Población 2020 entre superficie del Marco Geoestadístico 2025.
#> 18                                                                                                            Población de 0 a 14 años entre población total.
#> 19                                                                                SCIAN 4611, comercio al por menor de abarrotes, alimentos, bebidas y hielo.
#>    nivel
#> 1   ageb
#> 2   ageb
#> 3   ageb
#> 4   ageb
#> 5   ageb
#> 6   ageb
#> 7   ageb
#> 8   ageb
#> 9   ageb
#> 10  ageb
#> 11  ageb
#> 12  ageb
#> 13  ageb
#> 14  ageb
#> 15  ageb
#> 16  ageb
#> 17  ageb
#> 18  ageb
#> 19  ageb
catalogo_variables("vivienda", anio = 2025)
#>                     variable     tema
#> 1                  viviendas vivienda
#> 2     ocupantes_por_vivienda vivienda
#> 3      pct_viv_agua_entubada vivienda
#> 4            pct_viv_drenaje vivienda
#> 5           pct_viv_internet vivienda
#> 6        pct_viv_computadora vivienda
#> 7               pct_viv_auto vivienda
#> 8        pct_viv_agua_dentro vivienda
#> 9  pct_viv_sin_agua_entubada vivienda
#> 10       pct_viv_piso_tierra vivienda
#>                                                   descripcion         unidad
#> 1                            Viviendas particulares habitadas      viviendas
#> 2                                      Ocupantes por vivienda       personas
#> 3  Viviendas con agua entubada en la vivienda o en el terreno % de viviendas
#> 4                                       Viviendas con drenaje % de viviendas
#> 5                                      Viviendas con internet % de viviendas
#> 6                 Viviendas con computadora, laptop o tableta % de viviendas
#> 7                         Viviendas con automóvil o camioneta % de viviendas
#> 8           Viviendas con agua entubada dentro de la vivienda % de viviendas
#> 9                                 Viviendas sin agua entubada % de viviendas
#> 10                               Viviendas con piso de tierra % de viviendas
#>                                                                                                         fuente
#> 1  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 2  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 3  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 4  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 5  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 6  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 7  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 8  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 9  INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#> 10 INEGI, Encuesta Intercensal 2025, microdatos de personas y viviendas, ponderados con su factor de expansión
#>    anio
#> 1  2025
#> 2  2025
#> 3  2025
#> 4  2025
#> 5  2025
#> 6  2025
#> 7  2025
#> 8  2025
#> 9  2025
#> 10 2025
#>                                                                                            calculo
#> 1                                                                    Suma del factor de expansión.
#> 2                                                             Promedio de residentes por vivienda.
#> 3  Entre viviendas particulares habitadas. Incluye las que sólo tienen toma en el patio o terreno.
#> 4                                                          Entre viviendas particulares habitadas.
#> 5                                                          Entre viviendas particulares habitadas.
#> 6                                                          Entre viviendas particulares habitadas.
#> 7                                                          Entre viviendas particulares habitadas.
#> 8                 Entre viviendas particulares habitadas. No cuenta la toma en el patio o terreno.
#> 9                                                              Ni en la vivienda ni en el terreno.
#> 10                                                         Entre viviendas particulares habitadas.
#>        nivel
#> 1  municipio
#> 2  municipio
#> 3  municipio
#> 4  municipio
#> 5  municipio
#> 6  municipio
#> 7  municipio
#> 8  municipio
#> 9  municipio
#> 10 municipio
```
