# Qué cambió entre 2020 y 2025

Compara el Censo 2020 con la Encuesta Intercensal 2025, municipio por
municipio, y dice si el cambio rebasa el error de muestreo de la
encuesta. Sólo usa variables definidas igual en las dos fuentes.

## Usage

``` r
comparar_anios(variable, estado = NULL, confianza = 0.9, mensajes = TRUE)
```

## Arguments

- variable:

  Una de las variables comparables: `"pct_mujeres"`, `"pct_60_y_mas"`,
  `"escolaridad_promedio"`, `"pct_sin_servicios_salud"`,
  `"pct_discapacidad"`, `"pct_lengua_indigena"`,
  `"ocupantes_por_vivienda"`, `"pct_viv_agua_entubada"`,
  `"pct_viv_drenaje"`, `"pct_viv_internet"`, `"pct_viv_computadora"` o
  `"pct_viv_auto"`.

- estado:

  Opcional: uno o varios estados.

- confianza:

  Nivel de confianza, 0.90 como en el INEGI.

- mensajes:

  Si es `TRUE`, resume cuántos municipios cambiaron.

## Value

Un data frame con `y2020`, `y2025`, `cambio`, sus límites `li` y `ls`, y
`significativo`, ordenado del mayor aumento a la mayor disminución. El
Censo se toma como un valor sin error de muestreo.

## Details

Los municipios que cambiaron de territorio (los nueve nuevos y los que
les cedieron superficie) no se comparan: su diferencia mezclaría el
cambio de la población con el del límite.

## Examples

``` r
comparar_anios("pct_viv_internet", "Chiapas")
#> ✔ De 123 municipios, 123 suben, 0 bajan y en 0 el cambio cabe en el error de
#>   muestreo (confianza de 90 %).
#>     cve_ent nombre_estado cvegeo           nombre_municipio y2020 y2025 cambio
#> 1        07       Chiapas  07010          Bejucal de Ocampo 10.47 79.38  68.91
#> 2        07       Chiapas  07080                   Siltepec  6.24 67.01  60.77
#> 3        07       Chiapas  07093                   Tenejapa  1.16 59.78  58.62
#> 4        07       Chiapas  07033             Francisco León  5.63 64.14  58.51
#> 5        07       Chiapas  07070                El Porvenir  7.16 65.50  58.34
#> 6        07       Chiapas  07016                   Catazajá  8.51 62.49  53.98
#> 7        07       Chiapas  07048                     Juárez 14.06 67.42  53.36
#> 8        07       Chiapas  07074                    Reforma 30.67 83.43  52.76
#> 9        07       Chiapas  07053           Mazapa de Madero 10.91 63.66  52.75
#> 10       07       Chiapas  07036                La Grandeza  8.13 59.67  51.54
#> 11       07       Chiapas  07045              Ixtapangajoya  8.35 58.86  50.51
#> 12       07       Chiapas  07060                   Ocotepec  6.63 56.52  49.89
#> 13       07       Chiapas  07120   Capitán Luis Ángel Vidal  8.94 57.76  48.82
#> 14       07       Chiapas  07025              Chapultenango 15.85 64.26  48.41
#> 15       07       Chiapas  07005                     Amatán  7.95 56.03  48.08
#> 16       07       Chiapas  07057                 Motozintla 19.50 67.45  47.95
#> 17       07       Chiapas  07067                   Pantepec  6.54 51.77  45.23
#> 18       07       Chiapas  07050                La Libertad  9.39 54.30  44.91
#> 19       07       Chiapas  07017                  Cintalapa 21.35 64.46  43.11
#> 20       07       Chiapas  07021                  Copainalá 11.58 54.10  42.52
#> 21       07       Chiapas  07090                   Tapalapa  5.36 47.24  41.88
#> 22       07       Chiapas  07035           Frontera Hidalgo  7.55 48.92  41.37
#> 23       07       Chiapas  07006  Amatenango de la Frontera 17.70 58.92  41.22
#> 24       07       Chiapas  07092                   Tecpatán 12.38 53.51  41.13
#> 25       07       Chiapas  07123            Emiliano Zapata 18.32 59.03  40.71
#> 26       07       Chiapas  07124                  Mezcalapa 10.93 51.39  40.46
#> 27       07       Chiapas  07068                 Pichucalco 24.40 64.53  40.13
#> 28       07       Chiapas  07034          Frontera Comalapa 15.28 55.26  39.98
#> 29       07       Chiapas  07084               Solosuchiapa 13.85 53.31  39.46
#> 30       07       Chiapas  07069                 Pijijiapan 13.33 52.26  38.93
#> 31       07       Chiapas  07051                 Mapastepec 15.55 54.29  38.74
#> 32       07       Chiapas  07043                Ixtacomitán 25.80 64.39  38.59
#> 33       07       Chiapas  07046                 Jiquipilas 15.04 53.58  38.54
#> 34       07       Chiapas  07073                      Rayón  5.91 44.24  38.33
#> 35       07       Chiapas  07062                   Ostuacán 12.68 50.91  38.23
#> 36       07       Chiapas  07108                Villaflores 20.79 58.84  38.05
#> 37       07       Chiapas  07122                  El Parral  7.06 45.09  38.03
#> 38       07       Chiapas  07014                  El Bosque  5.72 43.54  37.82
#> 39       07       Chiapas  07028                  Chiapilla  2.34 39.03  36.69
#> 40       07       Chiapas  07027            Chiapa de Corzo 29.16 65.70  36.54
#> 41       07       Chiapas  07058               Nicolás Ruíz  1.81 37.94  36.13
#> 42       07       Chiapas  07011                Bella Vista 11.32 47.23  35.91
#> 43       07       Chiapas  07052             Las Margaritas  6.96 42.51  35.55
#> 44       07       Chiapas  07104                     Tzimol 15.96 51.23  35.27
#> 45       07       Chiapas  07061   Ocozocoautla de Espinosa 21.80 57.00  35.20
#> 46       07       Chiapas  07003                 Acapetahua 10.30 45.44  35.14
#> 47       07       Chiapas  07091                   Tapilula 11.56 46.17  34.61
#> 48       07       Chiapas  07049                 Larráinzar  2.97 37.52  34.55
#> 49       07       Chiapas  07032                  Escuintla 16.23 50.61  34.38
#> 50       07       Chiapas  07013                     Bochil 14.93 49.05  34.12
#> 51       07       Chiapas  07099              La Trinitaria 14.11 48.09  33.98
#> 52       07       Chiapas  07055                     Metapa 12.64 46.09  33.45
#> 53       07       Chiapas  07041           La Independencia  5.39 38.81  33.42
#> 54       07       Chiapas  07065                   Palenque 16.58 49.93  33.35
#> 55       07       Chiapas  07056                   Mitontic  0.11 33.41  33.30
#> 56       07       Chiapas  07002                      Acala 10.29 43.52  33.23
#> 57       07       Chiapas  07039                  Huitiupán  3.58 36.52  32.94
#> 58       07       Chiapas  07083               Socoltenango 13.28 46.21  32.93
#> 59       07       Chiapas  07018                   Coapilla  4.66 37.11  32.45
#> 60       07       Chiapas  07116        Marqués de Comillas  3.56 35.96  32.40
#> 61       07       Chiapas  07079               San Fernando 23.07 55.42  32.35
#> 62       07       Chiapas  07037                  Huehuetán 10.74 42.83  32.09
#> 63       07       Chiapas  07077              Salto de Agua  4.73 36.74  32.01
#> 64       07       Chiapas  07019       Comitán de Domínguez 32.90 64.53  31.63
#> 65       07       Chiapas  07105               Unión Juárez 19.59 50.29  30.70
#> 66       07       Chiapas  07044                     Ixtapa  4.74 35.34  30.60
#> 67       07       Chiapas  07103                   Tuzantán 10.07 40.46  30.39
#> 68       07       Chiapas  07040                    Huixtla 24.89 54.58  29.69
#> 69       07       Chiapas  07075                  Las Rosas  5.59 34.61  29.02
#> 70       07       Chiapas  07086                   Suchiapa 27.32 56.19  28.87
#> 71       07       Chiapas  07094                   Teopisca  5.51 33.76  28.25
#> 72       07       Chiapas  07015                 Cacahoatán 16.83 44.93  28.10
#> 73       07       Chiapas  07089                  Tapachula 33.03 61.06  28.03
#> 74       07       Chiapas  07029                  Chicoasén 11.18 38.43  27.25
#> 75       07       Chiapas  07012                Berriozábal 35.52 62.48  26.96
#> 76       07       Chiapas  07071          Villa Comaltitlán 16.80 42.93  26.13
#> 77       07       Chiapas  07063                 Osumacinta  9.40 35.19  25.79
#> 78       07       Chiapas  07097                     Tonalá 25.79 51.30  25.51
#> 79       07       Chiapas  07047                    Jitotol  4.82 29.94  25.12
#> 80       07       Chiapas  07106        Venustiano Carranza  5.86 30.31  24.45
#> 81       07       Chiapas  07020               La Concordia  8.96 32.58  23.62
#> 82       07       Chiapas  07009                    Arriaga 29.10 52.35  23.25
#> 83       07       Chiapas  07101           Tuxtla Gutiérrez 58.70 81.93  23.23
#> 84       07       Chiapas  07114 Benemérito de las Américas  6.49 29.19  22.70
#> 85       07       Chiapas  07107                Villa Corzo 21.58 43.64  22.06
#> 86       07       Chiapas  07030                Chicomuselo 15.70 37.61  21.91
#> 87       07       Chiapas  07078 San Cristóbal de las Casas 34.08 55.90  21.82
#> 88       07       Chiapas  07118        San Andrés Duraznal  1.75 23.50  21.75
#> 89       07       Chiapas  07042                   Ixhuatán 19.91 41.50  21.59
#> 90       07       Chiapas  07115         Maravilla Tenejapa 11.72 33.28  21.56
#> 91       07       Chiapas  07004                 Altamirano  4.35 25.12  20.77
#> 92       07       Chiapas  07059                   Ocosingo  6.95 27.58  20.63
#> 93       07       Chiapas  07087                   Suchiate 25.38 45.40  20.02
#> 94       07       Chiapas  07102               Tuxtla Chico 15.10 34.95  19.85
#> 95       07       Chiapas  07081                  Simojovel  4.19 23.28  19.09
#> 96       07       Chiapas  07110                  San Lucas  2.84 21.49  18.65
#> 97       07       Chiapas  07109                    Yajalón 13.43 32.01  18.58
#> 98       07       Chiapas  07023                    Chamula  1.45 19.92  18.47
#> 99       07       Chiapas  07088                    Sunuapa 29.77 48.19  18.42
#> 100      07       Chiapas  07026                   Chenalhó  1.14 19.17  18.03
#> 101      07       Chiapas  07119          Santiago el Pinar  0.77 18.31  17.54
#> 102      07       Chiapas  07001                 Acacoyagua 24.48 41.89  17.41
#> 103      07       Chiapas  07117    Montecristo de Guerrero 16.95 34.21  17.26
#> 104      07       Chiapas  07064                     Oxchuc  1.72 18.51  16.79
#> 105      07       Chiapas  07098                   Totolapa  4.32 20.76  16.44
#> 106      07       Chiapas  07008         Ángel Albino Corzo 18.68 35.11  16.43
#> 107      07       Chiapas  07007       Amatenango del Valle  0.74 15.25  14.51
#> 108      07       Chiapas  07072 Pueblo Nuevo Solistahuacán  6.21 20.45  14.24
#> 109      07       Chiapas  07085                     Soyaló 10.83 23.93  13.10
#> 110      07       Chiapas  07031                     Chilón  2.96 16.00  13.04
#> 111      07       Chiapas  07096                       Tila  1.58 14.08  12.50
#> 112      07       Chiapas  07066                   Pantelhó  0.55 12.30  11.75
#> 113      07       Chiapas  07054                    Mazatán 23.97 33.15   9.18
#> 114      07       Chiapas  07038                    Huixtán  0.93  9.89   8.96
#> 115      07       Chiapas  07113                     Aldama  1.03  9.86   8.83
#> 116      07       Chiapas  07076                  Sabanilla  0.86  9.33   8.47
#> 117      07       Chiapas  07111                 Zinacantán  5.26 12.59   7.33
#> 118      07       Chiapas  07112            San Juan Cancuc  0.63  7.50   6.87
#> 119      07       Chiapas  07100                    Tumbalá  9.18 13.48   4.30
#> 120      07       Chiapas  07022              Chalchihuitán  1.12  5.36   4.24
#> 121      07       Chiapas  07024                     Chanal  0.27  2.76   2.49
#> 122      07       Chiapas  07082                     Sitalá  3.07  4.70   1.63
#> 123      07       Chiapas  07121   Rincón Chamula San Pedro  2.49  3.58   1.09
#>        li    ls significativo
#> 1   65.19 72.63          TRUE
#> 2   57.43 64.11          TRUE
#> 3   58.62 58.62          TRUE
#> 4   54.33 62.69          TRUE
#> 5   54.55 62.13          TRUE
#> 6   50.90 57.06          TRUE
#> 7   50.30 56.42          TRUE
#> 8   50.78 54.74          TRUE
#> 9   47.66 57.84          TRUE
#> 10  46.56 56.52          TRUE
#> 11  45.80 55.22          TRUE
#> 12  44.53 55.25          TRUE
#> 13  48.82 48.82          TRUE
#> 14  43.02 53.80          TRUE
#> 15  41.69 54.47          TRUE
#> 16  45.11 50.79          TRUE
#> 17  38.08 52.38          TRUE
#> 18  38.93 50.89          TRUE
#> 19  41.64 44.58          TRUE
#> 20  38.12 46.92          TRUE
#> 21  41.88 41.88          TRUE
#> 22  37.19 45.55          TRUE
#> 23  37.97 44.47          TRUE
#> 24  38.25 44.01          TRUE
#> 25  38.05 43.37          TRUE
#> 26  34.97 45.95          TRUE
#> 27  36.55 43.71          TRUE
#> 28  36.87 43.09          TRUE
#> 29  36.52 42.40          TRUE
#> 30  36.91 40.95          TRUE
#> 31  36.81 40.67          TRUE
#> 32  33.93 43.25          TRUE
#> 33  37.17 39.91          TRUE
#> 34  34.00 42.66          TRUE
#> 35  35.49 40.97          TRUE
#> 36  35.88 40.22          TRUE
#> 37  35.43 40.63          TRUE
#> 38  29.48 46.16          TRUE
#> 39  33.38 40.00          TRUE
#> 40  34.53 38.55          TRUE
#> 41  36.13 36.13          TRUE
#> 42  31.31 40.51          TRUE
#> 43  32.33 38.77          TRUE
#> 44  33.10 37.44          TRUE
#> 45  32.02 38.38          TRUE
#> 46  32.82 37.46          TRUE
#> 47  30.31 38.91          TRUE
#> 48  34.55 34.55          TRUE
#> 49  31.88 36.88          TRUE
#> 50  29.93 38.31          TRUE
#> 51  32.09 35.87          TRUE
#> 52  19.10 47.80          TRUE
#> 53  30.20 36.64          TRUE
#> 54  30.75 35.95          TRUE
#> 55  33.30 33.30          TRUE
#> 56  30.02 36.44          TRUE
#> 57  26.79 39.09          TRUE
#> 58  30.42 35.44          TRUE
#> 59  27.75 37.15          TRUE
#> 60  29.44 35.36          TRUE
#> 61  29.29 35.41          TRUE
#> 62  29.17 35.01          TRUE
#> 63  28.60 35.42          TRUE
#> 64  28.11 35.15          TRUE
#> 65  28.19 33.21          TRUE
#> 66  26.51 34.69          TRUE
#> 67  27.35 33.43          TRUE
#> 68  26.95 32.43          TRUE
#> 69  25.75 32.29          TRUE
#> 70  26.93 30.81          TRUE
#> 71  25.48 31.02          TRUE
#> 72  25.72 30.48          TRUE
#> 73  24.00 32.06          TRUE
#> 74  23.56 30.94          TRUE
#> 75  24.32 29.60          TRUE
#> 76  22.70 29.56          TRUE
#> 77  25.79 25.79          TRUE
#> 78  23.20 27.82          TRUE
#> 79  21.10 29.14          TRUE
#> 80  22.19 26.71          TRUE
#> 81  21.30 25.94          TRUE
#> 82  20.99 25.51          TRUE
#> 83  21.25 25.21          TRUE
#> 84  20.09 25.31          TRUE
#> 85  19.91 24.21          TRUE
#> 86  18.72 25.10          TRUE
#> 87  18.62 25.02          TRUE
#> 88  16.67 26.83          TRUE
#> 89  18.86 24.32          TRUE
#> 90  17.69 25.43          TRUE
#> 91  18.58 22.96          TRUE
#> 92  18.62 22.64          TRUE
#> 93  17.12 22.92          TRUE
#> 94  16.53 23.17          TRUE
#> 95  15.16 23.02          TRUE
#> 96  15.70 21.60          TRUE
#> 97  15.92 21.24          TRUE
#> 98  18.47 18.47          TRUE
#> 99  18.42 18.42          TRUE
#> 100 18.03 18.03          TRUE
#> 101 17.54 17.54          TRUE
#> 102 14.90 19.92          TRUE
#> 103 14.14 20.38          TRUE
#> 104 14.00 19.58          TRUE
#> 105 13.32 19.56          TRUE
#> 106 13.47 19.39          TRUE
#> 107 14.51 14.51          TRUE
#> 108 11.66 16.82          TRUE
#> 109 10.10 16.10          TRUE
#> 110 13.04 13.04          TRUE
#> 111 10.59 14.41          TRUE
#> 112 11.75 11.75          TRUE
#> 113  4.30 14.06          TRUE
#> 114  8.96  8.96          TRUE
#> 115  8.83  8.83          TRUE
#> 116  6.21 10.73          TRUE
#> 117  7.33  7.33          TRUE
#> 118  6.87  6.87          TRUE
#> 119  2.52  6.08          TRUE
#> 120  4.24  4.24          TRUE
#> 121  2.49  2.49          TRUE
#> 122  1.63  1.63          TRUE
#> 123  1.09  1.09          TRUE
```
