# Obtener el contexto de uno o varios estados

Devuelve la tabla de contexto, por municipio o por AGEB urbana, filtrada
por estado, tema o variable, y si quieres con los polígonos para hacer
mapas.

## Usage

``` r
obtener_contexto(
  estado = NULL,
  temas = NULL,
  variables = NULL,
  geometria = FALSE,
  nivel = c("municipio", "ageb"),
  anio = 2020,
  mensajes = TRUE
)
```

## Arguments

- estado:

  Uno o varios estados, en cualquier forma que acepte
  [`territorioMX::limpiar_estados()`](https://rdrr.io/pkg/territorioMX/man/limpiar_estados.html).
  Con `NULL`, todos los disponibles.

- temas:

  Temas de
  [`catalogo_variables()`](https://miguelmarrios.github.io/contextoMX/reference/catalogo_variables.md).
  Con `NULL`, todos.

- variables:

  Variables concretas. Con `NULL`, todas las de los temas.

- geometria:

  Si es `TRUE`, devuelve un objeto `sf` con los polígonos.

- nivel:

  `"municipio"` (los 2,469 del país) o `"ageb"` (AGEB urbanas de la
  Ciudad de México y del Estado de México).

- anio:

  `2020` (Censo y otras fuentes) o `2025` (Encuesta Intercensal: menos
  variables, pero cinco años más recientes y con los 2,478 municipios
  actuales). Las cifras de 2025 son estimaciones de una muestra; su
  precisión está en
  [precision_2025](https://miguelmarrios.github.io/contextoMX/reference/precision_2025.md).

- mensajes:

  Si es `TRUE`, explica qué trae la tabla.

## Value

Un data frame (o `sf`) con una fila por municipio o AGEB.

## Examples

``` r
obtener_contexto("CDMX", temas = "traslados")
#> ✔ 16 municipios de 1 estado y 9 variables.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
#>    cve_ent    nombre_estado cve_mun cvegeo       nombre_municipio
#> 1       09 Ciudad de México     002  09002           Azcapotzalco
#> 2       09 Ciudad de México     003  09003               Coyoacán
#> 3       09 Ciudad de México     004  09004  Cuajimalpa de Morelos
#> 4       09 Ciudad de México     005  09005      Gustavo A. Madero
#> 5       09 Ciudad de México     006  09006              Iztacalco
#> 6       09 Ciudad de México     007  09007             Iztapalapa
#> 7       09 Ciudad de México     008  09008 La Magdalena Contreras
#> 8       09 Ciudad de México     009  09009             Milpa Alta
#> 9       09 Ciudad de México     010  09010         Álvaro Obregón
#> 10      09 Ciudad de México     011  09011                Tláhuac
#> 11      09 Ciudad de México     012  09012                Tlalpan
#> 12      09 Ciudad de México     013  09013             Xochimilco
#> 13      09 Ciudad de México     014  09014          Benito Juárez
#> 14      09 Ciudad de México     015  09015             Cuauhtémoc
#> 15      09 Ciudad de México     016  09016         Miguel Hidalgo
#> 16      09 Ciudad de México     017  09017    Venustiano Carranza
#>    ocupados_censo pct_trabaja_otro_municipio pct_trabaja_otra_entidad
#> 1          209119                      44.34                    10.66
#> 2          291632                      39.70                     2.98
#> 3          107463                      24.29                     6.22
#> 4          542415                      41.87                     8.71
#> 5          194996                      54.53                     5.20
#> 6          818583                      39.37                     5.07
#> 7          108857                      51.65                     2.54
#> 8           73949                      36.36                     3.31
#> 9          370502                      40.29                     3.44
#> 10         179177                      47.40                     4.04
#> 11         340896                      37.97                     2.26
#> 12         199625                      37.92                     2.08
#> 13         245952                      47.47                     3.17
#> 14         295708                      29.74                     3.30
#> 15         217110                      33.20                     5.67
#> 16         214860                      41.00                     3.86
#>    pct_traslado_mas_1h pct_transporte_publico pct_a_pie_o_bici pct_auto_o_moto
#> 1                15.92                  27.69            47.30           20.76
#> 2                18.10                  34.40            28.13           32.75
#> 3                15.75                  40.87            26.41           29.44
#> 4                25.41                  48.65            26.80           20.51
#> 5                20.61                  39.19            34.80           20.88
#> 6                29.21                  43.44            35.80           16.58
#> 7                33.19                  38.64            32.60           23.39
#> 8                35.78                  33.67            41.91           18.74
#> 9                23.41                  42.57            24.87           28.03
#> 10               36.64                  51.49            29.81           12.86
#> 11               32.19                  39.72            28.71           28.19
#> 12               36.20                  39.32            39.63           16.55
#> 13                7.61                  27.92            27.71           37.83
#> 14                8.23                  29.18            48.69           17.43
#> 15                9.37                  23.73            41.72           27.82
#> 16               14.96                  44.80            32.06           17.94
#>    pct_destino_no_especificado pct_estudia_otro_municipio
#> 1                         1.81                      30.74
#> 2                         2.19                      26.32
#> 3                         1.47                      24.11
#> 4                         1.25                      23.11
#> 5                         2.51                      39.40
#> 6                         1.99                      24.30
#> 7                         1.13                      39.27
#> 8                         1.02                      22.75
#> 9                         1.10                      32.27
#> 10                        1.36                      31.36
#> 11                        1.56                      30.04
#> 12                        1.46                      25.73
#> 13                        1.64                      43.12
#> 14                        1.21                      31.35
#> 15                        1.73                      34.51
#> 16                        1.29                      33.60
obtener_contexto("Jalisco", variables = c("densidad", "pct_pob_arboles"))
#> ✔ 125 municipios de 1 estado y 2 variables.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
#>     cve_ent nombre_estado cve_mun cvegeo              nombre_municipio densidad
#> 1        14       Jalisco     001  14001                        Acatic     68.9
#> 2        14       Jalisco     002  14002             Acatlán de Juárez    158.4
#> 3        14       Jalisco     003  14003          Ahualulco de Mercado     87.0
#> 4        14       Jalisco     004  14004                      Amacueca     46.3
#> 5        14       Jalisco     005  14005                      Amatitán     96.4
#> 6        14       Jalisco     006  14006                         Ameca     72.6
#> 7        14       Jalisco     007  14007       San Juanito de Escobedo     48.9
#> 8        14       Jalisco     008  14008                       Arandas     85.6
#> 9        14       Jalisco     009  14009                     El Arenal    190.6
#> 10       14       Jalisco     010  14010          Atemajac de Brizuela     22.0
#> 11       14       Jalisco     011  14011                        Atengo     12.8
#> 12       14       Jalisco     012  14012                    Atenguillo      6.9
#> 13       14       Jalisco     013  14013            Atotonilco el Alto    126.3
#> 14       14       Jalisco     014  14014                        Atoyac     19.4
#> 15       14       Jalisco     015  14015             Autlán de Navarro     92.7
#> 16       14       Jalisco     016  14016                       Ayotlán     97.2
#> 17       14       Jalisco     017  14017                        Ayutla     14.7
#> 18       14       Jalisco     018  14018                      La Barca    163.7
#> 19       14       Jalisco     019  14019                       Bolaños      8.4
#> 20       14       Jalisco     020  14020               Cabo Corrientes      7.1
#> 21       14       Jalisco     021  14021             Casimiro Castillo     39.6
#> 22       14       Jalisco     022  14022                     Cihuatlán     80.5
#> 23       14       Jalisco     023  14023            Zapotlán el Grande    423.8
#> 24       14       Jalisco     024  14024                        Cocula     89.1
#> 25       14       Jalisco     025  14025                      Colotlán     30.7
#> 26       14       Jalisco     026  14026    Concepción de Buenos Aires     24.0
#> 27       14       Jalisco     027  14027 Cuautitlán de García Barragán     13.3
#> 28       14       Jalisco     028  14028                       Cuautla      5.2
#> 29       14       Jalisco     029  14029                        Cuquío     28.0
#> 30       14       Jalisco     030  14030                       Chapala     88.3
#> 31       14       Jalisco     031  14031                   Chimaltitán      4.9
#> 32       14       Jalisco     032  14032                 Chiquilistlán     20.3
#> 33       14       Jalisco     033  14033                     Degollado     50.1
#> 34       14       Jalisco     034  14034                        Ejutla      6.7
#> 35       14       Jalisco     035  14035           Encarnación de Díaz     42.7
#> 36       14       Jalisco     036  14036                      Etzatlán     59.8
#> 37       14       Jalisco     037  14037                     El Grullo    147.2
#> 38       14       Jalisco     038  14038                   Guachinango      5.1
#> 39       14       Jalisco     039  14039                   Guadalajara   9256.9
#> 40       14       Jalisco     040  14040               Hostotipaquillo     11.6
#> 41       14       Jalisco     041  14041                      Huejúcar     19.3
#> 42       14       Jalisco     042  14042           Huejuquilla el Alto     13.2
#> 43       14       Jalisco     043  14043                     La Huerta     11.6
#> 44       14       Jalisco     044  14044 Ixtlahuacán de los Membrillos    340.4
#> 45       14       Jalisco     045  14045           Ixtlahuacán del Río     24.8
#> 46       14       Jalisco     046  14046                 Jalostotitlán     63.3
#> 47       14       Jalisco     047  14047                         Jamay    154.1
#> 48       14       Jalisco     048  14048                   Jesús María     28.8
#> 49       14       Jalisco     049  14049       Jilotlán de los Dolores      6.4
#> 50       14       Jalisco     050  14050                     Jocotepec    146.4
#> 51       14       Jalisco     051  14051                   Juanacatlán    225.3
#> 52       14       Jalisco     052  14052                     Juchitlán     22.7
#> 53       14       Jalisco     053  14053               Lagos de Moreno     69.2
#> 54       14       Jalisco     054  14054                      El Limón     47.3
#> 55       14       Jalisco     055  14055                     Magdalena     74.9
#> 56       14       Jalisco     056  14056           Santa María del Oro      2.4
#> 57       14       Jalisco     057  14057       La Manzanilla de la Paz     30.8
#> 58       14       Jalisco     058  14058                       Mascota      7.9
#> 59       14       Jalisco     059  14059                     Mazamitla     48.9
#> 60       14       Jalisco     060  14060                    Mexticacán     18.7
#> 61       14       Jalisco     061  14061                     Mezquitic      6.6
#> 62       14       Jalisco     062  14062                       Mixtlán      5.8
#> 63       14       Jalisco     063  14063                       Ocotlán    440.4
#> 64       14       Jalisco     064  14064            Ojuelos de Jalisco     29.4
#> 65       14       Jalisco     065  14065                       Pihuamo     13.1
#> 66       14       Jalisco     066  14066                     Poncitlán     64.8
#> 67       14       Jalisco     067  14067               Puerto Vallarta    432.0
#> 68       14       Jalisco     068  14068            Villa Purificación      6.2
#> 69       14       Jalisco     069  14069                      Quitupan     11.5
#> 70       14       Jalisco     070  14070                      El Salto   2530.9
#> 71       14       Jalisco     071  14071  San Cristóbal de la Barranca      5.6
#> 72       14       Jalisco     072  14072       San Diego de Alejandría     21.8
#> 73       14       Jalisco     073  14073         San Juan de los Lagos     86.0
#> 74       14       Jalisco     074  14074                    San Julián     64.7
#> 75       14       Jalisco     075  14075                    San Marcos     12.5
#> 76       14       Jalisco     076  14076         San Martín de Bolaños      4.5
#> 77       14       Jalisco     077  14077            San Martín Hidalgo     82.6
#> 78       14       Jalisco     078  14078            San Miguel el Alto     41.0
#> 79       14       Jalisco     079  14079                  Gómez Farías     46.8
#> 80       14       Jalisco     080  14080       San Sebastián del Oeste      4.6
#> 81       14       Jalisco     081  14081    Santa María de los Ángeles     13.6
#> 82       14       Jalisco     082  14082                        Sayula    173.4
#> 83       14       Jalisco     083  14083                          Tala    195.7
#> 84       14       Jalisco     084  14084              Talpa de Allende      7.6
#> 85       14       Jalisco     085  14085          Tamazula de Gordiano     28.8
#> 86       14       Jalisco     086  14086                       Tapalpa     34.5
#> 87       14       Jalisco     087  14087                    Tecalitlán     12.9
#> 88       14       Jalisco     088  14088                    Tecolotlán     21.9
#> 89       14       Jalisco     089  14089       Techaluta de Montenegro     51.8
#> 90       14       Jalisco     090  14090                   Tenamaxtlán     26.1
#> 91       14       Jalisco     091  14091                   Teocaltiche     43.1
#> 92       14       Jalisco     092  14092        Teocuitatlán de Corona     33.3
#> 93       14       Jalisco     093  14093         Tepatitlán de Morelos    108.2
#> 94       14       Jalisco     094  14094                       Tequila     26.4
#> 95       14       Jalisco     095  14095                    Teuchitlán     44.4
#> 96       14       Jalisco     096  14096               Tizapán el Alto    118.3
#> 97       14       Jalisco     097  14097          Tlajomulco de Zúñiga   1092.7
#> 98       14       Jalisco     098  14098         San Pedro Tlaquepaque   5933.0
#> 99       14       Jalisco     099  14099                       Tolimán     22.0
#> 100      14       Jalisco     100  14100                      Tomatlán     12.1
#> 101      14       Jalisco     101  14101                        Tonalá   3638.3
#> 102      14       Jalisco     102  14102                        Tonaya     20.4
#> 103      14       Jalisco     103  14103                        Tonila     52.2
#> 104      14       Jalisco     104  14104                     Totatiche      7.2
#> 105      14       Jalisco     105  14105                      Tototlán     70.6
#> 106      14       Jalisco     106  14106                   Tuxcacuesco     12.8
#> 107      14       Jalisco     107  14107                      Tuxcueca     51.0
#> 108      14       Jalisco     108  14108                        Tuxpan     52.0
#> 109      14       Jalisco     109  14109          Unión de San Antonio     26.4
#> 110      14       Jalisco     110  14110                 Unión de Tula     31.4
#> 111      14       Jalisco     111  14111            Valle de Guadalupe     19.0
#> 112      14       Jalisco     112  14112               Valle de Juárez     31.7
#> 113      14       Jalisco     113  14113                   San Gabriel     22.3
#> 114      14       Jalisco     114  14114                  Villa Corona     60.4
#> 115      14       Jalisco     115  14115                Villa Guerrero      8.3
#> 116      14       Jalisco     116  14116                 Villa Hidalgo     44.8
#> 117      14       Jalisco     117  14117            Cañadas de Obregón     16.3
#> 118      14       Jalisco     118  14118   Yahualica de González Gallo     40.1
#> 119      14       Jalisco     119  14119            Zacoalco de Torres     65.0
#> 120      14       Jalisco     120  14120                       Zapopan   1285.4
#> 121      14       Jalisco     121  14121                    Zapotiltic    134.5
#> 122      14       Jalisco     122  14122         Zapotitlán de Vadillo     24.6
#> 123      14       Jalisco     123  14123              Zapotlán del Rey     48.6
#> 124      14       Jalisco     124  14124                   Zapotlanejo     90.9
#> 125      14       Jalisco     125  14125       San Ignacio Cerro Gordo     81.2
#>     pct_pob_arboles
#> 1              5.92
#> 2             13.65
#> 3             27.09
#> 4              5.75
#> 5             16.38
#> 6             36.39
#> 7             28.73
#> 8              6.31
#> 9             17.58
#> 10             5.31
#> 11            25.72
#> 12             1.33
#> 13             5.16
#> 14            28.93
#> 15            42.11
#> 16            10.31
#> 17             6.59
#> 18            20.37
#> 19             2.17
#> 20             4.66
#> 21            82.10
#> 22            37.26
#> 23            23.11
#> 24            26.04
#> 25             3.98
#> 26             8.40
#> 27            61.20
#> 28             1.21
#> 29            12.40
#> 30            10.80
#> 31             0.34
#> 32             7.59
#> 33            26.25
#> 34             7.32
#> 35            13.01
#> 36            23.83
#> 37            47.00
#> 38             0.05
#> 39            57.63
#> 40             1.67
#> 41             3.16
#> 42             4.03
#> 43            88.33
#> 44            23.13
#> 45            14.86
#> 46             3.28
#> 47             6.82
#> 48             5.48
#> 49             3.78
#> 50             6.90
#> 51            22.41
#> 52            23.44
#> 53            13.16
#> 54            24.33
#> 55            13.61
#> 56             0.00
#> 57             0.00
#> 58             7.10
#> 59             0.00
#> 60             1.56
#> 61            15.53
#> 62             1.24
#> 63            18.95
#> 64             8.25
#> 65             5.48
#> 66             9.03
#> 67            37.26
#> 68            53.03
#> 69             0.00
#> 70            16.06
#> 71             0.00
#> 72             0.39
#> 73            10.20
#> 74             0.43
#> 75             1.09
#> 76             0.00
#> 77            20.82
#> 78             5.06
#> 79             7.58
#> 80             0.00
#> 81             4.72
#> 82            30.21
#> 83            11.70
#> 84             4.55
#> 85            17.10
#> 86             0.00
#> 87            19.67
#> 88            20.20
#> 89            18.03
#> 90             8.14
#> 91             7.44
#> 92            12.36
#> 93            22.67
#> 94            22.84
#> 95            35.08
#> 96            15.50
#> 97            16.98
#> 98            28.51
#> 99             8.20
#> 100           40.01
#> 101           23.97
#> 102           30.73
#> 103            6.65
#> 104            0.83
#> 105            2.83
#> 106           73.54
#> 107            2.52
#> 108           14.19
#> 109            1.10
#> 110           13.05
#> 111            4.78
#> 112            0.77
#> 113            0.00
#> 114           27.62
#> 115            4.85
#> 116           16.11
#> 117            2.65
#> 118            5.75
#> 119           48.26
#> 120           37.27
#> 121            9.82
#> 122            4.97
#> 123           12.60
#> 124           19.17
#> 125            7.76
obtener_contexto("CDMX", temas = "entorno", nivel = "ageb")
#> ✔ 2,433 AGEB urbanas de 1 estado y 4 variables.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
#>             cvegeo cve_ent    nombre_estado cve_mun cvegeo_mun
#> 1    0900200010010      09 Ciudad de México     002      09002
#> 2    0900200010025      09 Ciudad de México     002      09002
#> 3    090020001003A      09 Ciudad de México     002      09002
#> 4    0900200010044      09 Ciudad de México     002      09002
#> 5    0900200010097      09 Ciudad de México     002      09002
#> 6    090020001010A      09 Ciudad de México     002      09002
#> 7    0900200010114      09 Ciudad de México     002      09002
#> 8    0900200010129      09 Ciudad de México     002      09002
#> 9    0900200010133      09 Ciudad de México     002      09002
#> 10   0900200010148      09 Ciudad de México     002      09002
#> 11   0900200010167      09 Ciudad de México     002      09002
#> 12   0900200010171      09 Ciudad de México     002      09002
#> 13   0900200010186      09 Ciudad de México     002      09002
#> 14   0900200010190      09 Ciudad de México     002      09002
#> 15   0900200010203      09 Ciudad de México     002      09002
#> 16   0900200010218      09 Ciudad de México     002      09002
#> 17   0900200010222      09 Ciudad de México     002      09002
#> 18   0900200010237      09 Ciudad de México     002      09002
#> 19   0900200010256      09 Ciudad de México     002      09002
#> 20   0900200010260      09 Ciudad de México     002      09002
#> 21   0900200010275      09 Ciudad de México     002      09002
#> 22   090020001028A      09 Ciudad de México     002      09002
#> 23   0900200010294      09 Ciudad de México     002      09002
#> 24   0900200010307      09 Ciudad de México     002      09002
#> 25   0900200010311      09 Ciudad de México     002      09002
#> 26   0900200010326      09 Ciudad de México     002      09002
#> 27   0900200010330      09 Ciudad de México     002      09002
#> 28   0900200010345      09 Ciudad de México     002      09002
#> 29   090020001035A      09 Ciudad de México     002      09002
#> 30   0900200010364      09 Ciudad de México     002      09002
#> 31   0900200010379      09 Ciudad de México     002      09002
#> 32   0900200010383      09 Ciudad de México     002      09002
#> 33   0900200010398      09 Ciudad de México     002      09002
#> 34   0900200010400      09 Ciudad de México     002      09002
#> 35   0900200010415      09 Ciudad de México     002      09002
#> 36   0900200010434      09 Ciudad de México     002      09002
#> 37   0900200010449      09 Ciudad de México     002      09002
#> 38   0900200010468      09 Ciudad de México     002      09002
#> 39   0900200010472      09 Ciudad de México     002      09002
#> 40   0900200010487      09 Ciudad de México     002      09002
#> 41   0900200010491      09 Ciudad de México     002      09002
#> 42   0900200010504      09 Ciudad de México     002      09002
#> 43   0900200010519      09 Ciudad de México     002      09002
#> 44   0900200010542      09 Ciudad de México     002      09002
#> 45   0900200010557      09 Ciudad de México     002      09002
#> 46   0900200010561      09 Ciudad de México     002      09002
#> 47   0900200010576      09 Ciudad de México     002      09002
#> 48   0900200010580      09 Ciudad de México     002      09002
#> 49   0900200010595      09 Ciudad de México     002      09002
#> 50   0900200010608      09 Ciudad de México     002      09002
#> 51   0900200010612      09 Ciudad de México     002      09002
#> 52   0900200010627      09 Ciudad de México     002      09002
#> 53   0900200010631      09 Ciudad de México     002      09002
#> 54   0900200010650      09 Ciudad de México     002      09002
#> 55   0900200010665      09 Ciudad de México     002      09002
#> 56   090020001067A      09 Ciudad de México     002      09002
#> 57   0900200010684      09 Ciudad de México     002      09002
#> 58   0900200010699      09 Ciudad de México     002      09002
#> 59   0900200010701      09 Ciudad de México     002      09002
#> 60   0900200010716      09 Ciudad de México     002      09002
#> 61   0900200010720      09 Ciudad de México     002      09002
#> 62   090020001074A      09 Ciudad de México     002      09002
#> 63   0900200010754      09 Ciudad de México     002      09002
#> 64   0900200010769      09 Ciudad de México     002      09002
#> 65   0900200010773      09 Ciudad de México     002      09002
#> 66   0900200010788      09 Ciudad de México     002      09002
#> 67   0900200010792      09 Ciudad de México     002      09002
#> 68   0900200010805      09 Ciudad de México     002      09002
#> 69   090020001081A      09 Ciudad de México     002      09002
#> 70   0900200010824      09 Ciudad de México     002      09002
#> 71   0900200010839      09 Ciudad de México     002      09002
#> 72   0900200010843      09 Ciudad de México     002      09002
#> 73   0900200010858      09 Ciudad de México     002      09002
#> 74   0900200010877      09 Ciudad de México     002      09002
#> 75   0900200010881      09 Ciudad de México     002      09002
#> 76   0900200010896      09 Ciudad de México     002      09002
#> 77   0900200010909      09 Ciudad de México     002      09002
#> 78   0900200010913      09 Ciudad de México     002      09002
#> 79   0900200010928      09 Ciudad de México     002      09002
#> 80   0900200010932      09 Ciudad de México     002      09002
#> 81   0900200010947      09 Ciudad de México     002      09002
#> 82   0900200010966      09 Ciudad de México     002      09002
#> 83   0900200010970      09 Ciudad de México     002      09002
#> 84   0900200010985      09 Ciudad de México     002      09002
#> 85   090020001099A      09 Ciudad de México     002      09002
#> 86   0900200011004      09 Ciudad de México     002      09002
#> 87   0900200011019      09 Ciudad de México     002      09002
#> 88   0900200011023      09 Ciudad de México     002      09002
#> 89   0900200011038      09 Ciudad de México     002      09002
#> 90   0900200011042      09 Ciudad de México     002      09002
#> 91   0900200011057      09 Ciudad de México     002      09002
#> 92   0900200011061      09 Ciudad de México     002      09002
#> 93   0900200011076      09 Ciudad de México     002      09002
#> 94   0900200011080      09 Ciudad de México     002      09002
#> 95   0900200011095      09 Ciudad de México     002      09002
#> 96   0900200011112      09 Ciudad de México     002      09002
#> 97   0900200011127      09 Ciudad de México     002      09002
#> 98   0900200011131      09 Ciudad de México     002      09002
#> 99   0900200011146      09 Ciudad de México     002      09002
#> 100  0900200011150      09 Ciudad de México     002      09002
#> 101  0900200011165      09 Ciudad de México     002      09002
#> 102  090020001117A      09 Ciudad de México     002      09002
#> 103  0900200011184      09 Ciudad de México     002      09002
#> 104  0900300010018      09 Ciudad de México     003      09003
#> 105  0900300010022      09 Ciudad de México     003      09003
#> 106  0900300010037      09 Ciudad de México     003      09003
#> 107  0900300010041      09 Ciudad de México     003      09003
#> 108  0900300010056      09 Ciudad de México     003      09003
#> 109  0900300010060      09 Ciudad de México     003      09003
#> 110  0900300010075      09 Ciudad de México     003      09003
#> 111  090030001008A      09 Ciudad de México     003      09003
#> 112  0900300010094      09 Ciudad de México     003      09003
#> 113  0900300010107      09 Ciudad de México     003      09003
#> 114  0900300010111      09 Ciudad de México     003      09003
#> 115  0900300010126      09 Ciudad de México     003      09003
#> 116  0900300010130      09 Ciudad de México     003      09003
#> 117  0900300010145      09 Ciudad de México     003      09003
#> 118  090030001015A      09 Ciudad de México     003      09003
#> 119  0900300010164      09 Ciudad de México     003      09003
#> 120  0900300010179      09 Ciudad de México     003      09003
#> 121  0900300010183      09 Ciudad de México     003      09003
#> 122  0900300010198      09 Ciudad de México     003      09003
#> 123  0900300010200      09 Ciudad de México     003      09003
#> 124  0900300010215      09 Ciudad de México     003      09003
#> 125  090030001022A      09 Ciudad de México     003      09003
#> 126  0900300010234      09 Ciudad de México     003      09003
#> 127  0900300010249      09 Ciudad de México     003      09003
#> 128  0900300010268      09 Ciudad de México     003      09003
#> 129  0900300010272      09 Ciudad de México     003      09003
#> 130  0900300010287      09 Ciudad de México     003      09003
#> 131  0900300010291      09 Ciudad de México     003      09003
#> 132  0900300010304      09 Ciudad de México     003      09003
#> 133  0900300010319      09 Ciudad de México     003      09003
#> 134  0900300010323      09 Ciudad de México     003      09003
#> 135  0900300010342      09 Ciudad de México     003      09003
#> 136  0900300010357      09 Ciudad de México     003      09003
#> 137  0900300010361      09 Ciudad de México     003      09003
#> 138  0900300010376      09 Ciudad de México     003      09003
#> 139  0900300010380      09 Ciudad de México     003      09003
#> 140  0900300010395      09 Ciudad de México     003      09003
#> 141  0900300010408      09 Ciudad de México     003      09003
#> 142  0900300010412      09 Ciudad de México     003      09003
#> 143  0900300010427      09 Ciudad de México     003      09003
#> 144  0900300010431      09 Ciudad de México     003      09003
#> 145  0900300010446      09 Ciudad de México     003      09003
#> 146  0900300010450      09 Ciudad de México     003      09003
#> 147  0900300010465      09 Ciudad de México     003      09003
#> 148  0900300010484      09 Ciudad de México     003      09003
#> 149  0900300010499      09 Ciudad de México     003      09003
#> 150  0900300010501      09 Ciudad de México     003      09003
#> 151  0900300010516      09 Ciudad de México     003      09003
#> 152  0900300010520      09 Ciudad de México     003      09003
#> 153  0900300010535      09 Ciudad de México     003      09003
#> 154  090030001054A      09 Ciudad de México     003      09003
#> 155  0900300010554      09 Ciudad de México     003      09003
#> 156  0900300010573      09 Ciudad de México     003      09003
#> 157  0900300010588      09 Ciudad de México     003      09003
#> 158  0900300010605      09 Ciudad de México     003      09003
#> 159  090030001061A      09 Ciudad de México     003      09003
#> 160  0900300010624      09 Ciudad de México     003      09003
#> 161  0900300010639      09 Ciudad de México     003      09003
#> 162  0900300010643      09 Ciudad de México     003      09003
#> 163  0900300010658      09 Ciudad de México     003      09003
#> 164  0900300010662      09 Ciudad de México     003      09003
#> 165  0900300010677      09 Ciudad de México     003      09003
#> 166  0900300010681      09 Ciudad de México     003      09003
#> 167  0900300010696      09 Ciudad de México     003      09003
#> 168  0900300010709      09 Ciudad de México     003      09003
#> 169  0900300010713      09 Ciudad de México     003      09003
#> 170  0900300010728      09 Ciudad de México     003      09003
#> 171  0900300010770      09 Ciudad de México     003      09003
#> 172  0900300010785      09 Ciudad de México     003      09003
#> 173  090030001079A      09 Ciudad de México     003      09003
#> 174  0900300010802      09 Ciudad de México     003      09003
#> 175  0900300010817      09 Ciudad de México     003      09003
#> 176  0900300010821      09 Ciudad de México     003      09003
#> 177  0900300010836      09 Ciudad de México     003      09003
#> 178  0900300010840      09 Ciudad de México     003      09003
#> 179  0900300010855      09 Ciudad de México     003      09003
#> 180  090030001086A      09 Ciudad de México     003      09003
#> 181  0900300010889      09 Ciudad de México     003      09003
#> 182  0900300010893      09 Ciudad de México     003      09003
#> 183  0900300010906      09 Ciudad de México     003      09003
#> 184  090030001093A      09 Ciudad de México     003      09003
#> 185  0900300010959      09 Ciudad de México     003      09003
#> 186  0900300010963      09 Ciudad de México     003      09003
#> 187  0900300010978      09 Ciudad de México     003      09003
#> 188  0900300010982      09 Ciudad de México     003      09003
#> 189  0900300010997      09 Ciudad de México     003      09003
#> 190  0900300011001      09 Ciudad de México     003      09003
#> 191  0900300011016      09 Ciudad de México     003      09003
#> 192  0900300011020      09 Ciudad de México     003      09003
#> 193  0900300011069      09 Ciudad de México     003      09003
#> 194  0900300011073      09 Ciudad de México     003      09003
#> 195  0900300011092      09 Ciudad de México     003      09003
#> 196  0900300011105      09 Ciudad de México     003      09003
#> 197  0900300011124      09 Ciudad de México     003      09003
#> 198  0900300011139      09 Ciudad de México     003      09003
#> 199  0900300011143      09 Ciudad de México     003      09003
#> 200  0900300011158      09 Ciudad de México     003      09003
#> 201  0900300011162      09 Ciudad de México     003      09003
#> 202  0900300011181      09 Ciudad de México     003      09003
#> 203  0900300011213      09 Ciudad de México     003      09003
#> 204  0900300011228      09 Ciudad de México     003      09003
#> 205  0900300011232      09 Ciudad de México     003      09003
#> 206  0900300011247      09 Ciudad de México     003      09003
#> 207  0900300011251      09 Ciudad de México     003      09003
#> 208  0900300011266      09 Ciudad de México     003      09003
#> 209  0900300011270      09 Ciudad de México     003      09003
#> 210  0900300011285      09 Ciudad de México     003      09003
#> 211  090030001129A      09 Ciudad de México     003      09003
#> 212  0900300011302      09 Ciudad de México     003      09003
#> 213  0900300011317      09 Ciudad de México     003      09003
#> 214  0900300011321      09 Ciudad de México     003      09003
#> 215  0900300011336      09 Ciudad de México     003      09003
#> 216  0900300011340      09 Ciudad de México     003      09003
#> 217  0900300011355      09 Ciudad de México     003      09003
#> 218  090030001136A      09 Ciudad de México     003      09003
#> 219  0900300011374      09 Ciudad de México     003      09003
#> 220  0900300011389      09 Ciudad de México     003      09003
#> 221  0900300011393      09 Ciudad de México     003      09003
#> 222  0900300011406      09 Ciudad de México     003      09003
#> 223  0900300011410      09 Ciudad de México     003      09003
#> 224  0900300011425      09 Ciudad de México     003      09003
#> 225  090030001143A      09 Ciudad de México     003      09003
#> 226  0900300011444      09 Ciudad de México     003      09003
#> 227  0900300011459      09 Ciudad de México     003      09003
#> 228  0900300011463      09 Ciudad de México     003      09003
#> 229  0900300011478      09 Ciudad de México     003      09003
#> 230  0900300011482      09 Ciudad de México     003      09003
#> 231  0900300011497      09 Ciudad de México     003      09003
#> 232  090030001150A      09 Ciudad de México     003      09003
#> 233  0900300011514      09 Ciudad de México     003      09003
#> 234  0900300011529      09 Ciudad de México     003      09003
#> 235  0900300011533      09 Ciudad de México     003      09003
#> 236  0900300011548      09 Ciudad de México     003      09003
#> 237  0900300011552      09 Ciudad de México     003      09003
#> 238  0900300011567      09 Ciudad de México     003      09003
#> 239  0900300011571      09 Ciudad de México     003      09003
#> 240  0900300011586      09 Ciudad de México     003      09003
#> 241  0900300011590      09 Ciudad de México     003      09003
#> 242  0900300011618      09 Ciudad de México     003      09003
#> 243  0900300011622      09 Ciudad de México     003      09003
#> 244  0900300011637      09 Ciudad de México     003      09003
#> 245  0900300011641      09 Ciudad de México     003      09003
#> 246  0900300011656      09 Ciudad de México     003      09003
#> 247  0900300011660      09 Ciudad de México     003      09003
#> 248  0900300011675      09 Ciudad de México     003      09003
#> 249  090030001168A      09 Ciudad de México     003      09003
#> 250  0900300011694      09 Ciudad de México     003      09003
#> 251  0900300011707      09 Ciudad de México     003      09003
#> 252  0900300011726      09 Ciudad de México     003      09003
#> 253  0900300011730      09 Ciudad de México     003      09003
#> 254  0900300011745      09 Ciudad de México     003      09003
#> 255  090030001175A      09 Ciudad de México     003      09003
#> 256  0900300011764      09 Ciudad de México     003      09003
#> 257  0900300011779      09 Ciudad de México     003      09003
#> 258  0900300011783      09 Ciudad de México     003      09003
#> 259  0900300011798      09 Ciudad de México     003      09003
#> 260  090040001002A      09 Ciudad de México     004      09004
#> 261  0900400010049      09 Ciudad de México     004      09004
#> 262  0900400010053      09 Ciudad de México     004      09004
#> 263  0900400010072      09 Ciudad de México     004      09004
#> 264  0900400010091      09 Ciudad de México     004      09004
#> 265  0900400010104      09 Ciudad de México     004      09004
#> 266  0900400010119      09 Ciudad de México     004      09004
#> 267  0900400010123      09 Ciudad de México     004      09004
#> 268  0900400010138      09 Ciudad de México     004      09004
#> 269  0900400010176      09 Ciudad de México     004      09004
#> 270  0900400010180      09 Ciudad de México     004      09004
#> 271  0900400010195      09 Ciudad de México     004      09004
#> 272  0900400010208      09 Ciudad de México     004      09004
#> 273  0900400010212      09 Ciudad de México     004      09004
#> 274  0900400010227      09 Ciudad de México     004      09004
#> 275  0900400010231      09 Ciudad de México     004      09004
#> 276  0900400010250      09 Ciudad de México     004      09004
#> 277  090040001027A      09 Ciudad de México     004      09004
#> 278  0900400010299      09 Ciudad de México     004      09004
#> 279  0900400010301      09 Ciudad de México     004      09004
#> 280  0900400010320      09 Ciudad de México     004      09004
#> 281  090040001034A      09 Ciudad de México     004      09004
#> 282  0900400010354      09 Ciudad de México     004      09004
#> 283  0900400010369      09 Ciudad de México     004      09004
#> 284  0900400010373      09 Ciudad de México     004      09004
#> 285  0900400010392      09 Ciudad de México     004      09004
#> 286  0900400010405      09 Ciudad de México     004      09004
#> 287  090040001041A      09 Ciudad de México     004      09004
#> 288  0900400200246      09 Ciudad de México     004      09004
#> 289  0900400200316      09 Ciudad de México     004      09004
#> 290  0900400200388      09 Ciudad de México     004      09004
#> 291  0900500010012      09 Ciudad de México     005      09005
#> 292  0900500010027      09 Ciudad de México     005      09005
#> 293  0900500010050      09 Ciudad de México     005      09005
#> 294  0900500010084      09 Ciudad de México     005      09005
#> 295  0900500010099      09 Ciudad de México     005      09005
#> 296  0900500010101      09 Ciudad de México     005      09005
#> 297  0900500010135      09 Ciudad de México     005      09005
#> 298  090050001014A      09 Ciudad de México     005      09005
#> 299  0900500010154      09 Ciudad de México     005      09005
#> 300  0900500010169      09 Ciudad de México     005      09005
#> 301  0900500010173      09 Ciudad de México     005      09005
#> 302  0900500010188      09 Ciudad de México     005      09005
#> 303  0900500010192      09 Ciudad de México     005      09005
#> 304  0900500010205      09 Ciudad de México     005      09005
#> 305  0900500010224      09 Ciudad de México     005      09005
#> 306  0900500010243      09 Ciudad de México     005      09005
#> 307  0900500010258      09 Ciudad de México     005      09005
#> 308  0900500010262      09 Ciudad de México     005      09005
#> 309  0900500010277      09 Ciudad de México     005      09005
#> 310  0900500010281      09 Ciudad de México     005      09005
#> 311  0900500010296      09 Ciudad de México     005      09005
#> 312  0900500010309      09 Ciudad de México     005      09005
#> 313  0900500010313      09 Ciudad de México     005      09005
#> 314  0900500010328      09 Ciudad de México     005      09005
#> 315  0900500010332      09 Ciudad de México     005      09005
#> 316  0900500010351      09 Ciudad de México     005      09005
#> 317  0900500010366      09 Ciudad de México     005      09005
#> 318  0900500010370      09 Ciudad de México     005      09005
#> 319  0900500010385      09 Ciudad de México     005      09005
#> 320  090050001039A      09 Ciudad de México     005      09005
#> 321  0900500010402      09 Ciudad de México     005      09005
#> 322  0900500010417      09 Ciudad de México     005      09005
#> 323  0900500010421      09 Ciudad de México     005      09005
#> 324  0900500010436      09 Ciudad de México     005      09005
#> 325  0900500010440      09 Ciudad de México     005      09005
#> 326  0900500010455      09 Ciudad de México     005      09005
#> 327  0900500010474      09 Ciudad de México     005      09005
#> 328  0900500010489      09 Ciudad de México     005      09005
#> 329  0900500010493      09 Ciudad de México     005      09005
#> 330  0900500010506      09 Ciudad de México     005      09005
#> 331  0900500010510      09 Ciudad de México     005      09005
#> 332  0900500010525      09 Ciudad de México     005      09005
#> 333  0900500010559      09 Ciudad de México     005      09005
#> 334  0900500010563      09 Ciudad de México     005      09005
#> 335  0900500010582      09 Ciudad de México     005      09005
#> 336  0900500010597      09 Ciudad de México     005      09005
#> 337  090050001060A      09 Ciudad de México     005      09005
#> 338  0900500010614      09 Ciudad de México     005      09005
#> 339  0900500010629      09 Ciudad de México     005      09005
#> 340  0900500010633      09 Ciudad de México     005      09005
#> 341  0900500010667      09 Ciudad de México     005      09005
#> 342  0900500010671      09 Ciudad de México     005      09005
#> 343  0900500010703      09 Ciudad de México     005      09005
#> 344  0900500010718      09 Ciudad de México     005      09005
#> 345  0900500010722      09 Ciudad de México     005      09005
#> 346  0900500010737      09 Ciudad de México     005      09005
#> 347  0900500010741      09 Ciudad de México     005      09005
#> 348  0900500010756      09 Ciudad de México     005      09005
#> 349  0900500010760      09 Ciudad de México     005      09005
#> 350  0900500010775      09 Ciudad de México     005      09005
#> 351  090050001078A      09 Ciudad de México     005      09005
#> 352  0900500010794      09 Ciudad de México     005      09005
#> 353  0900500010807      09 Ciudad de México     005      09005
#> 354  0900500010811      09 Ciudad de México     005      09005
#> 355  0900500010826      09 Ciudad de México     005      09005
#> 356  0900500010830      09 Ciudad de México     005      09005
#> 357  0900500010845      09 Ciudad de México     005      09005
#> 358  090050001085A      09 Ciudad de México     005      09005
#> 359  0900500010864      09 Ciudad de México     005      09005
#> 360  0900500010879      09 Ciudad de México     005      09005
#> 361  0900500010883      09 Ciudad de México     005      09005
#> 362  0900500010898      09 Ciudad de México     005      09005
#> 363  0900500010900      09 Ciudad de México     005      09005
#> 364  0900500010915      09 Ciudad de México     005      09005
#> 365  090050001092A      09 Ciudad de México     005      09005
#> 366  0900500010934      09 Ciudad de México     005      09005
#> 367  0900500010949      09 Ciudad de México     005      09005
#> 368  0900500010953      09 Ciudad de México     005      09005
#> 369  0900500010968      09 Ciudad de México     005      09005
#> 370  0900500010972      09 Ciudad de México     005      09005
#> 371  0900500010987      09 Ciudad de México     005      09005
#> 372  0900500010991      09 Ciudad de México     005      09005
#> 373  0900500011006      09 Ciudad de México     005      09005
#> 374  0900500011025      09 Ciudad de México     005      09005
#> 375  090050001103A      09 Ciudad de México     005      09005
#> 376  0900500011044      09 Ciudad de México     005      09005
#> 377  0900500011059      09 Ciudad de México     005      09005
#> 378  0900500011063      09 Ciudad de México     005      09005
#> 379  0900500011078      09 Ciudad de México     005      09005
#> 380  0900500011082      09 Ciudad de México     005      09005
#> 381  0900500011097      09 Ciudad de México     005      09005
#> 382  090050001110A      09 Ciudad de México     005      09005
#> 383  0900500011114      09 Ciudad de México     005      09005
#> 384  0900500011129      09 Ciudad de México     005      09005
#> 385  0900500011133      09 Ciudad de México     005      09005
#> 386  0900500011148      09 Ciudad de México     005      09005
#> 387  0900500011152      09 Ciudad de México     005      09005
#> 388  0900500011167      09 Ciudad de México     005      09005
#> 389  0900500011171      09 Ciudad de México     005      09005
#> 390  0900500011186      09 Ciudad de México     005      09005
#> 391  0900500011190      09 Ciudad de México     005      09005
#> 392  0900500011203      09 Ciudad de México     005      09005
#> 393  0900500011218      09 Ciudad de México     005      09005
#> 394  0900500011222      09 Ciudad de México     005      09005
#> 395  0900500011237      09 Ciudad de México     005      09005
#> 396  0900500011241      09 Ciudad de México     005      09005
#> 397  0900500011256      09 Ciudad de México     005      09005
#> 398  0900500011260      09 Ciudad de México     005      09005
#> 399  0900500011275      09 Ciudad de México     005      09005
#> 400  090050001128A      09 Ciudad de México     005      09005
#> 401  0900500011294      09 Ciudad de México     005      09005
#> 402  0900500011307      09 Ciudad de México     005      09005
#> 403  0900500011311      09 Ciudad de México     005      09005
#> 404  0900500011326      09 Ciudad de México     005      09005
#> 405  0900500011330      09 Ciudad de México     005      09005
#> 406  0900500011345      09 Ciudad de México     005      09005
#> 407  090050001135A      09 Ciudad de México     005      09005
#> 408  0900500011364      09 Ciudad de México     005      09005
#> 409  0900500011379      09 Ciudad de México     005      09005
#> 410  0900500011383      09 Ciudad de México     005      09005
#> 411  0900500011398      09 Ciudad de México     005      09005
#> 412  0900500011400      09 Ciudad de México     005      09005
#> 413  0900500011415      09 Ciudad de México     005      09005
#> 414  090050001142A      09 Ciudad de México     005      09005
#> 415  0900500011434      09 Ciudad de México     005      09005
#> 416  0900500011449      09 Ciudad de México     005      09005
#> 417  0900500011453      09 Ciudad de México     005      09005
#> 418  0900500011468      09 Ciudad de México     005      09005
#> 419  0900500011472      09 Ciudad de México     005      09005
#> 420  0900500011487      09 Ciudad de México     005      09005
#> 421  0900500011504      09 Ciudad de México     005      09005
#> 422  0900500011523      09 Ciudad de México     005      09005
#> 423  0900500011538      09 Ciudad de México     005      09005
#> 424  0900500011542      09 Ciudad de México     005      09005
#> 425  0900500011557      09 Ciudad de México     005      09005
#> 426  0900500011561      09 Ciudad de México     005      09005
#> 427  0900500011576      09 Ciudad de México     005      09005
#> 428  0900500011580      09 Ciudad de México     005      09005
#> 429  0900500011595      09 Ciudad de México     005      09005
#> 430  0900500011608      09 Ciudad de México     005      09005
#> 431  0900500011612      09 Ciudad de México     005      09005
#> 432  0900500011627      09 Ciudad de México     005      09005
#> 433  0900500011631      09 Ciudad de México     005      09005
#> 434  0900500011646      09 Ciudad de México     005      09005
#> 435  0900500011650      09 Ciudad de México     005      09005
#> 436  0900500011665      09 Ciudad de México     005      09005
#> 437  090050001167A      09 Ciudad de México     005      09005
#> 438  0900500011684      09 Ciudad de México     005      09005
#> 439  0900500011699      09 Ciudad de México     005      09005
#> 440  0900500011701      09 Ciudad de México     005      09005
#> 441  0900500011716      09 Ciudad de México     005      09005
#> 442  0900500011720      09 Ciudad de México     005      09005
#> 443  0900500011735      09 Ciudad de México     005      09005
#> 444  090050001174A      09 Ciudad de México     005      09005
#> 445  0900500011754      09 Ciudad de México     005      09005
#> 446  0900500011769      09 Ciudad de México     005      09005
#> 447  0900500011773      09 Ciudad de México     005      09005
#> 448  0900500011788      09 Ciudad de México     005      09005
#> 449  0900500011792      09 Ciudad de México     005      09005
#> 450  0900500011805      09 Ciudad de México     005      09005
#> 451  090050001181A      09 Ciudad de México     005      09005
#> 452  0900500011824      09 Ciudad de México     005      09005
#> 453  0900500011839      09 Ciudad de México     005      09005
#> 454  0900500011843      09 Ciudad de México     005      09005
#> 455  0900500011858      09 Ciudad de México     005      09005
#> 456  0900500011862      09 Ciudad de México     005      09005
#> 457  0900500011877      09 Ciudad de México     005      09005
#> 458  0900500011881      09 Ciudad de México     005      09005
#> 459  0900500011896      09 Ciudad de México     005      09005
#> 460  0900500011909      09 Ciudad de México     005      09005
#> 461  0900500011913      09 Ciudad de México     005      09005
#> 462  0900500011928      09 Ciudad de México     005      09005
#> 463  0900500011932      09 Ciudad de México     005      09005
#> 464  0900500011951      09 Ciudad de México     005      09005
#> 465  0900500011970      09 Ciudad de México     005      09005
#> 466  0900500011985      09 Ciudad de México     005      09005
#> 467  090050001199A      09 Ciudad de México     005      09005
#> 468  0900500012004      09 Ciudad de México     005      09005
#> 469  0900500012019      09 Ciudad de México     005      09005
#> 470  0900500012023      09 Ciudad de México     005      09005
#> 471  0900500012038      09 Ciudad de México     005      09005
#> 472  0900500012042      09 Ciudad de México     005      09005
#> 473  0900500012057      09 Ciudad de México     005      09005
#> 474  0900500012061      09 Ciudad de México     005      09005
#> 475  0900500012076      09 Ciudad de México     005      09005
#> 476  0900500012080      09 Ciudad de México     005      09005
#> 477  0900500012095      09 Ciudad de México     005      09005
#> 478  0900500012108      09 Ciudad de México     005      09005
#> 479  0900500012112      09 Ciudad de México     005      09005
#> 480  0900500012127      09 Ciudad de México     005      09005
#> 481  0900500012131      09 Ciudad de México     005      09005
#> 482  0900500012146      09 Ciudad de México     005      09005
#> 483  0900500012150      09 Ciudad de México     005      09005
#> 484  0900500012165      09 Ciudad de México     005      09005
#> 485  090050001217A      09 Ciudad de México     005      09005
#> 486  0900500012184      09 Ciudad de México     005      09005
#> 487  0900500012199      09 Ciudad de México     005      09005
#> 488  0900500012201      09 Ciudad de México     005      09005
#> 489  0900500012216      09 Ciudad de México     005      09005
#> 490  0900500012220      09 Ciudad de México     005      09005
#> 491  0900500012235      09 Ciudad de México     005      09005
#> 492  090050001224A      09 Ciudad de México     005      09005
#> 493  0900500012254      09 Ciudad de México     005      09005
#> 494  0900500012269      09 Ciudad de México     005      09005
#> 495  0900500012273      09 Ciudad de México     005      09005
#> 496  0900500012288      09 Ciudad de México     005      09005
#> 497  0900500012292      09 Ciudad de México     005      09005
#> 498  0900500012305      09 Ciudad de México     005      09005
#> 499  090050001231A      09 Ciudad de México     005      09005
#> 500  0900500012324      09 Ciudad de México     005      09005
#> 501  0900500012339      09 Ciudad de México     005      09005
#> 502  0900500012343      09 Ciudad de México     005      09005
#> 503  0900500012358      09 Ciudad de México     005      09005
#> 504  0900500012362      09 Ciudad de México     005      09005
#> 505  0900500012377      09 Ciudad de México     005      09005
#> 506  0900500012381      09 Ciudad de México     005      09005
#> 507  0900500012396      09 Ciudad de México     005      09005
#> 508  0900500012409      09 Ciudad de México     005      09005
#> 509  0900500012428      09 Ciudad de México     005      09005
#> 510  0900500012432      09 Ciudad de México     005      09005
#> 511  0900500012447      09 Ciudad de México     005      09005
#> 512  0900500012451      09 Ciudad de México     005      09005
#> 513  0900500012466      09 Ciudad de México     005      09005
#> 514  0900500012470      09 Ciudad de México     005      09005
#> 515  0900500012485      09 Ciudad de México     005      09005
#> 516  0900500012536      09 Ciudad de México     005      09005
#> 517  0900500012574      09 Ciudad de México     005      09005
#> 518  0900500012593      09 Ciudad de México     005      09005
#> 519  0900500012606      09 Ciudad de México     005      09005
#> 520  0900500012610      09 Ciudad de México     005      09005
#> 521  0900500012625      09 Ciudad de México     005      09005
#> 522  090050001263A      09 Ciudad de México     005      09005
#> 523  0900500012644      09 Ciudad de México     005      09005
#> 524  0900500012659      09 Ciudad de México     005      09005
#> 525  0900500012663      09 Ciudad de México     005      09005
#> 526  0900500012678      09 Ciudad de México     005      09005
#> 527  0900500012682      09 Ciudad de México     005      09005
#> 528  0900500012697      09 Ciudad de México     005      09005
#> 529  090050001270A      09 Ciudad de México     005      09005
#> 530  0900500012714      09 Ciudad de México     005      09005
#> 531  0900500012729      09 Ciudad de México     005      09005
#> 532  0900500012733      09 Ciudad de México     005      09005
#> 533  0900500012748      09 Ciudad de México     005      09005
#> 534  0900500012752      09 Ciudad de México     005      09005
#> 535  0900500012767      09 Ciudad de México     005      09005
#> 536  0900500012771      09 Ciudad de México     005      09005
#> 537  0900500012786      09 Ciudad de México     005      09005
#> 538  0900500012790      09 Ciudad de México     005      09005
#> 539  0900500012803      09 Ciudad de México     005      09005
#> 540  0900500012822      09 Ciudad de México     005      09005
#> 541  0900500012837      09 Ciudad de México     005      09005
#> 542  0900500012841      09 Ciudad de México     005      09005
#> 543  0900500012856      09 Ciudad de México     005      09005
#> 544  0900500012860      09 Ciudad de México     005      09005
#> 545  0900500012875      09 Ciudad de México     005      09005
#> 546  090050001288A      09 Ciudad de México     005      09005
#> 547  0900500012894      09 Ciudad de México     005      09005
#> 548  0900500012907      09 Ciudad de México     005      09005
#> 549  0900500012930      09 Ciudad de México     005      09005
#> 550  0900500012945      09 Ciudad de México     005      09005
#> 551  090050001295A      09 Ciudad de México     005      09005
#> 552  0900500012964      09 Ciudad de México     005      09005
#> 553  0900500012979      09 Ciudad de México     005      09005
#> 554  0900500012983      09 Ciudad de México     005      09005
#> 555  0900500012998      09 Ciudad de México     005      09005
#> 556  0900500013017      09 Ciudad de México     005      09005
#> 557  0900500013055      09 Ciudad de México     005      09005
#> 558  090050001306A      09 Ciudad de México     005      09005
#> 559  0900500013074      09 Ciudad de México     005      09005
#> 560  0900500013089      09 Ciudad de México     005      09005
#> 561  0900500013093      09 Ciudad de México     005      09005
#> 562  0900500013110      09 Ciudad de México     005      09005
#> 563  0900500013125      09 Ciudad de México     005      09005
#> 564  090050001313A      09 Ciudad de México     005      09005
#> 565  0900500013144      09 Ciudad de México     005      09005
#> 566  0900500013159      09 Ciudad de México     005      09005
#> 567  0900500013163      09 Ciudad de México     005      09005
#> 568  0900500013178      09 Ciudad de México     005      09005
#> 569  0900500013182      09 Ciudad de México     005      09005
#> 570  0900500013197      09 Ciudad de México     005      09005
#> 571  090050001320A      09 Ciudad de México     005      09005
#> 572  0900500013214      09 Ciudad de México     005      09005
#> 573  0900500013229      09 Ciudad de México     005      09005
#> 574  0900500013233      09 Ciudad de México     005      09005
#> 575  0900500013248      09 Ciudad de México     005      09005
#> 576  0900500013252      09 Ciudad de México     005      09005
#> 577  0900500013267      09 Ciudad de México     005      09005
#> 578  0900500013271      09 Ciudad de México     005      09005
#> 579  0900500013286      09 Ciudad de México     005      09005
#> 580  0900500013290      09 Ciudad de México     005      09005
#> 581  0900500013303      09 Ciudad de México     005      09005
#> 582  0900500013318      09 Ciudad de México     005      09005
#> 583  0900500013322      09 Ciudad de México     005      09005
#> 584  0900500013337      09 Ciudad de México     005      09005
#> 585  0900500013341      09 Ciudad de México     005      09005
#> 586  0900500013356      09 Ciudad de México     005      09005
#> 587  0900500013360      09 Ciudad de México     005      09005
#> 588  0900500013375      09 Ciudad de México     005      09005
#> 589  090050001338A      09 Ciudad de México     005      09005
#> 590  0900500013394      09 Ciudad de México     005      09005
#> 591  0900500013407      09 Ciudad de México     005      09005
#> 592  0900500013411      09 Ciudad de México     005      09005
#> 593  0900500013426      09 Ciudad de México     005      09005
#> 594  0900500013430      09 Ciudad de México     005      09005
#> 595  0900500013445      09 Ciudad de México     005      09005
#> 596  090060001001A      09 Ciudad de México     006      09006
#> 597  0900600010024      09 Ciudad de México     006      09006
#> 598  0900600010039      09 Ciudad de México     006      09006
#> 599  0900600010043      09 Ciudad de México     006      09006
#> 600  0900600010058      09 Ciudad de México     006      09006
#> 601  0900600010077      09 Ciudad de México     006      09006
#> 602  0900600010081      09 Ciudad de México     006      09006
#> 603  0900600010096      09 Ciudad de México     006      09006
#> 604  0900600010109      09 Ciudad de México     006      09006
#> 605  0900600010128      09 Ciudad de México     006      09006
#> 606  0900600010132      09 Ciudad de México     006      09006
#> 607  0900600010147      09 Ciudad de México     006      09006
#> 608  0900600010151      09 Ciudad de México     006      09006
#> 609  0900600010166      09 Ciudad de México     006      09006
#> 610  0900600010170      09 Ciudad de México     006      09006
#> 611  0900600010185      09 Ciudad de México     006      09006
#> 612  090060001019A      09 Ciudad de México     006      09006
#> 613  0900600010202      09 Ciudad de México     006      09006
#> 614  0900600010217      09 Ciudad de México     006      09006
#> 615  0900600010221      09 Ciudad de México     006      09006
#> 616  0900600010236      09 Ciudad de México     006      09006
#> 617  0900600010240      09 Ciudad de México     006      09006
#> 618  0900600010255      09 Ciudad de México     006      09006
#> 619  090060001026A      09 Ciudad de México     006      09006
#> 620  0900600010274      09 Ciudad de México     006      09006
#> 621  0900600010289      09 Ciudad de México     006      09006
#> 622  0900600010293      09 Ciudad de México     006      09006
#> 623  0900600010310      09 Ciudad de México     006      09006
#> 624  0900600010325      09 Ciudad de México     006      09006
#> 625  090060001033A      09 Ciudad de México     006      09006
#> 626  0900600010344      09 Ciudad de México     006      09006
#> 627  0900600010359      09 Ciudad de México     006      09006
#> 628  0900600010363      09 Ciudad de México     006      09006
#> 629  0900600010378      09 Ciudad de México     006      09006
#> 630  0900600010382      09 Ciudad de México     006      09006
#> 631  0900600010397      09 Ciudad de México     006      09006
#> 632  0900600010414      09 Ciudad de México     006      09006
#> 633  0900600010429      09 Ciudad de México     006      09006
#> 634  0900600010433      09 Ciudad de México     006      09006
#> 635  0900600010448      09 Ciudad de México     006      09006
#> 636  0900600010452      09 Ciudad de México     006      09006
#> 637  0900600010467      09 Ciudad de México     006      09006
#> 638  0900600010471      09 Ciudad de México     006      09006
#> 639  0900600010486      09 Ciudad de México     006      09006
#> 640  0900600010490      09 Ciudad de México     006      09006
#> 641  0900600010503      09 Ciudad de México     006      09006
#> 642  0900600010518      09 Ciudad de México     006      09006
#> 643  0900600010522      09 Ciudad de México     006      09006
#> 644  0900600010537      09 Ciudad de México     006      09006
#> 645  0900600010541      09 Ciudad de México     006      09006
#> 646  0900600010556      09 Ciudad de México     006      09006
#> 647  0900600010575      09 Ciudad de México     006      09006
#> 648  090060001058A      09 Ciudad de México     006      09006
#> 649  0900600010594      09 Ciudad de México     006      09006
#> 650  0900600010607      09 Ciudad de México     006      09006
#> 651  0900600010611      09 Ciudad de México     006      09006
#> 652  0900600010626      09 Ciudad de México     006      09006
#> 653  0900600010630      09 Ciudad de México     006      09006
#> 654  0900600010645      09 Ciudad de México     006      09006
#> 655  090060001065A      09 Ciudad de México     006      09006
#> 656  0900600010664      09 Ciudad de México     006      09006
#> 657  0900600010679      09 Ciudad de México     006      09006
#> 658  0900600010683      09 Ciudad de México     006      09006
#> 659  0900600010698      09 Ciudad de México     006      09006
#> 660  0900600010700      09 Ciudad de México     006      09006
#> 661  0900600010715      09 Ciudad de México     006      09006
#> 662  090060001072A      09 Ciudad de México     006      09006
#> 663  0900600010734      09 Ciudad de México     006      09006
#> 664  0900600010749      09 Ciudad de México     006      09006
#> 665  0900600010753      09 Ciudad de México     006      09006
#> 666  0900600010768      09 Ciudad de México     006      09006
#> 667  0900600010772      09 Ciudad de México     006      09006
#> 668  0900600010787      09 Ciudad de México     006      09006
#> 669  0900600010791      09 Ciudad de México     006      09006
#> 670  0900600010804      09 Ciudad de México     006      09006
#> 671  0900600010823      09 Ciudad de México     006      09006
#> 672  0900600010838      09 Ciudad de México     006      09006
#> 673  0900600010842      09 Ciudad de México     006      09006
#> 674  0900600010876      09 Ciudad de México     006      09006
#> 675  0900600010880      09 Ciudad de México     006      09006
#> 676  0900600010895      09 Ciudad de México     006      09006
#> 677  0900600010908      09 Ciudad de México     006      09006
#> 678  0900600010927      09 Ciudad de México     006      09006
#> 679  0900600010931      09 Ciudad de México     006      09006
#> 680  0900600010946      09 Ciudad de México     006      09006
#> 681  0900600010950      09 Ciudad de México     006      09006
#> 682  0900600010965      09 Ciudad de México     006      09006
#> 683  090060001097A      09 Ciudad de México     006      09006
#> 684  0900600010984      09 Ciudad de México     006      09006
#> 685  0900600010999      09 Ciudad de México     006      09006
#> 686  0900600011003      09 Ciudad de México     006      09006
#> 687  0900600011018      09 Ciudad de México     006      09006
#> 688  0900600011022      09 Ciudad de México     006      09006
#> 689  0900600011037      09 Ciudad de México     006      09006
#> 690  0900600011041      09 Ciudad de México     006      09006
#> 691  0900600011056      09 Ciudad de México     006      09006
#> 692  0900600011060      09 Ciudad de México     006      09006
#> 693  0900600011075      09 Ciudad de México     006      09006
#> 694  090060001108A      09 Ciudad de México     006      09006
#> 695  0900600011094      09 Ciudad de México     006      09006
#> 696  0900600011107      09 Ciudad de México     006      09006
#> 697  0900600011111      09 Ciudad de México     006      09006
#> 698  0900600011126      09 Ciudad de México     006      09006
#> 699  0900600011130      09 Ciudad de México     006      09006
#> 700  090060001115A      09 Ciudad de México     006      09006
#> 701  0900600011164      09 Ciudad de México     006      09006
#> 702  0900600011179      09 Ciudad de México     006      09006
#> 703  0900600011183      09 Ciudad de México     006      09006
#> 704  0900600011198      09 Ciudad de México     006      09006
#> 705  0900600011200      09 Ciudad de México     006      09006
#> 706  0900700010017      09 Ciudad de México     007      09007
#> 707  0900700010021      09 Ciudad de México     007      09007
#> 708  0900700010036      09 Ciudad de México     007      09007
#> 709  0900700010040      09 Ciudad de México     007      09007
#> 710  0900700010055      09 Ciudad de México     007      09007
#> 711  090070001006A      09 Ciudad de México     007      09007
#> 712  0900700010074      09 Ciudad de México     007      09007
#> 713  0900700010089      09 Ciudad de México     007      09007
#> 714  0900700010093      09 Ciudad de México     007      09007
#> 715  0900700010106      09 Ciudad de México     007      09007
#> 716  0900700010110      09 Ciudad de México     007      09007
#> 717  090070001013A      09 Ciudad de México     007      09007
#> 718  0900700010144      09 Ciudad de México     007      09007
#> 719  0900700010178      09 Ciudad de México     007      09007
#> 720  0900700010182      09 Ciudad de México     007      09007
#> 721  0900700010197      09 Ciudad de México     007      09007
#> 722  0900700010214      09 Ciudad de México     007      09007
#> 723  0900700010229      09 Ciudad de México     007      09007
#> 724  0900700010233      09 Ciudad de México     007      09007
#> 725  0900700010248      09 Ciudad de México     007      09007
#> 726  0900700010252      09 Ciudad de México     007      09007
#> 727  0900700010271      09 Ciudad de México     007      09007
#> 728  0900700010286      09 Ciudad de México     007      09007
#> 729  0900700010290      09 Ciudad de México     007      09007
#> 730  0900700010303      09 Ciudad de México     007      09007
#> 731  0900700010318      09 Ciudad de México     007      09007
#> 732  0900700010322      09 Ciudad de México     007      09007
#> 733  0900700010337      09 Ciudad de México     007      09007
#> 734  0900700010356      09 Ciudad de México     007      09007
#> 735  0900700010360      09 Ciudad de México     007      09007
#> 736  0900700010375      09 Ciudad de México     007      09007
#> 737  090070001038A      09 Ciudad de México     007      09007
#> 738  0900700010407      09 Ciudad de México     007      09007
#> 739  0900700010411      09 Ciudad de México     007      09007
#> 740  0900700010426      09 Ciudad de México     007      09007
#> 741  0900700010445      09 Ciudad de México     007      09007
#> 742  0900700010464      09 Ciudad de México     007      09007
#> 743  0900700010479      09 Ciudad de México     007      09007
#> 744  0900700010483      09 Ciudad de México     007      09007
#> 745  0900700010498      09 Ciudad de México     007      09007
#> 746  0900700010500      09 Ciudad de México     007      09007
#> 747  0900700010515      09 Ciudad de México     007      09007
#> 748  0900700010534      09 Ciudad de México     007      09007
#> 749  0900700010553      09 Ciudad de México     007      09007
#> 750  0900700010568      09 Ciudad de México     007      09007
#> 751  0900700010572      09 Ciudad de México     007      09007
#> 752  0900700010587      09 Ciudad de México     007      09007
#> 753  0900700010591      09 Ciudad de México     007      09007
#> 754  0900700010604      09 Ciudad de México     007      09007
#> 755  0900700010619      09 Ciudad de México     007      09007
#> 756  0900700010623      09 Ciudad de México     007      09007
#> 757  0900700010638      09 Ciudad de México     007      09007
#> 758  0900700010642      09 Ciudad de México     007      09007
#> 759  0900700010657      09 Ciudad de México     007      09007
#> 760  0900700010676      09 Ciudad de México     007      09007
#> 761  0900700010680      09 Ciudad de México     007      09007
#> 762  0900700010695      09 Ciudad de México     007      09007
#> 763  0900700010708      09 Ciudad de México     007      09007
#> 764  0900700010727      09 Ciudad de México     007      09007
#> 765  0900700010731      09 Ciudad de México     007      09007
#> 766  0900700010746      09 Ciudad de México     007      09007
#> 767  0900700010750      09 Ciudad de México     007      09007
#> 768  0900700010765      09 Ciudad de México     007      09007
#> 769  090070001077A      09 Ciudad de México     007      09007
#> 770  0900700010784      09 Ciudad de México     007      09007
#> 771  0900700010801      09 Ciudad de México     007      09007
#> 772  0900700010816      09 Ciudad de México     007      09007
#> 773  0900700010820      09 Ciudad de México     007      09007
#> 774  0900700010835      09 Ciudad de México     007      09007
#> 775  090070001084A      09 Ciudad de México     007      09007
#> 776  0900700010854      09 Ciudad de México     007      09007
#> 777  0900700010888      09 Ciudad de México     007      09007
#> 778  0900700010892      09 Ciudad de México     007      09007
#> 779  0900700010905      09 Ciudad de México     007      09007
#> 780  090070001091A      09 Ciudad de México     007      09007
#> 781  0900700010924      09 Ciudad de México     007      09007
#> 782  0900700010939      09 Ciudad de México     007      09007
#> 783  0900700010943      09 Ciudad de México     007      09007
#> 784  0900700010958      09 Ciudad de México     007      09007
#> 785  0900700010962      09 Ciudad de México     007      09007
#> 786  0900700010977      09 Ciudad de México     007      09007
#> 787  0900700010981      09 Ciudad de México     007      09007
#> 788  0900700011000      09 Ciudad de México     007      09007
#> 789  0900700011015      09 Ciudad de México     007      09007
#> 790  0900700011034      09 Ciudad de México     007      09007
#> 791  0900700011049      09 Ciudad de México     007      09007
#> 792  0900700011053      09 Ciudad de México     007      09007
#> 793  0900700011087      09 Ciudad de México     007      09007
#> 794  0900700011091      09 Ciudad de México     007      09007
#> 795  0900700011104      09 Ciudad de México     007      09007
#> 796  0900700011123      09 Ciudad de México     007      09007
#> 797  0900700011138      09 Ciudad de México     007      09007
#> 798  0900700011142      09 Ciudad de México     007      09007
#> 799  0900700011157      09 Ciudad de México     007      09007
#> 800  0900700011176      09 Ciudad de México     007      09007
#> 801  0900700011180      09 Ciudad de México     007      09007
#> 802  0900700011195      09 Ciudad de México     007      09007
#> 803  0900700011208      09 Ciudad de México     007      09007
#> 804  0900700011227      09 Ciudad de México     007      09007
#> 805  0900700011246      09 Ciudad de México     007      09007
#> 806  0900700011250      09 Ciudad de México     007      09007
#> 807  0900700011265      09 Ciudad de México     007      09007
#> 808  090070001127A      09 Ciudad de México     007      09007
#> 809  0900700011284      09 Ciudad de México     007      09007
#> 810  0900700011299      09 Ciudad de México     007      09007
#> 811  0900700011301      09 Ciudad de México     007      09007
#> 812  0900700011316      09 Ciudad de México     007      09007
#> 813  0900700011335      09 Ciudad de México     007      09007
#> 814  090070001134A      09 Ciudad de México     007      09007
#> 815  0900700011354      09 Ciudad de México     007      09007
#> 816  0900700011369      09 Ciudad de México     007      09007
#> 817  0900700011388      09 Ciudad de México     007      09007
#> 818  090070001141A      09 Ciudad de México     007      09007
#> 819  0900700011424      09 Ciudad de México     007      09007
#> 820  0900700011439      09 Ciudad de México     007      09007
#> 821  0900700011443      09 Ciudad de México     007      09007
#> 822  0900700011458      09 Ciudad de México     007      09007
#> 823  0900700011462      09 Ciudad de México     007      09007
#> 824  0900700011477      09 Ciudad de México     007      09007
#> 825  0900700011481      09 Ciudad de México     007      09007
#> 826  0900700011496      09 Ciudad de México     007      09007
#> 827  0900700011509      09 Ciudad de México     007      09007
#> 828  0900700011513      09 Ciudad de México     007      09007
#> 829  0900700011566      09 Ciudad de México     007      09007
#> 830  0900700011585      09 Ciudad de México     007      09007
#> 831  090070001159A      09 Ciudad de México     007      09007
#> 832  0900700011621      09 Ciudad de México     007      09007
#> 833  0900700011636      09 Ciudad de México     007      09007
#> 834  0900700011640      09 Ciudad de México     007      09007
#> 835  0900700011655      09 Ciudad de México     007      09007
#> 836  090070001166A      09 Ciudad de México     007      09007
#> 837  0900700011674      09 Ciudad de México     007      09007
#> 838  0900700011689      09 Ciudad de México     007      09007
#> 839  0900700011693      09 Ciudad de México     007      09007
#> 840  0900700011706      09 Ciudad de México     007      09007
#> 841  0900700011710      09 Ciudad de México     007      09007
#> 842  0900700011759      09 Ciudad de México     007      09007
#> 843  0900700011763      09 Ciudad de México     007      09007
#> 844  0900700011778      09 Ciudad de México     007      09007
#> 845  0900700011814      09 Ciudad de México     007      09007
#> 846  0900700011833      09 Ciudad de México     007      09007
#> 847  0900700011848      09 Ciudad de México     007      09007
#> 848  0900700011852      09 Ciudad de México     007      09007
#> 849  0900700011867      09 Ciudad de México     007      09007
#> 850  0900700011890      09 Ciudad de México     007      09007
#> 851  0900700011918      09 Ciudad de México     007      09007
#> 852  0900700011941      09 Ciudad de México     007      09007
#> 853  0900700011960      09 Ciudad de México     007      09007
#> 854  0900700011975      09 Ciudad de México     007      09007
#> 855  090070001198A      09 Ciudad de México     007      09007
#> 856  0900700011994      09 Ciudad de México     007      09007
#> 857  0900700012047      09 Ciudad de México     007      09007
#> 858  0900700012051      09 Ciudad de México     007      09007
#> 859  0900700012070      09 Ciudad de México     007      09007
#> 860  0900700012085      09 Ciudad de México     007      09007
#> 861  090070001209A      09 Ciudad de México     007      09007
#> 862  0900700012102      09 Ciudad de México     007      09007
#> 863  0900700012117      09 Ciudad de México     007      09007
#> 864  0900700012121      09 Ciudad de México     007      09007
#> 865  0900700012140      09 Ciudad de México     007      09007
#> 866  0900700012155      09 Ciudad de México     007      09007
#> 867  090070001216A      09 Ciudad de México     007      09007
#> 868  0900700012174      09 Ciudad de México     007      09007
#> 869  0900700012189      09 Ciudad de México     007      09007
#> 870  0900700012193      09 Ciudad de México     007      09007
#> 871  0900700012206      09 Ciudad de México     007      09007
#> 872  0900700012371      09 Ciudad de México     007      09007
#> 873  0900700012386      09 Ciudad de México     007      09007
#> 874  0900700012390      09 Ciudad de México     007      09007
#> 875  0900700012403      09 Ciudad de México     007      09007
#> 876  0900700012437      09 Ciudad de México     007      09007
#> 877  0900700012441      09 Ciudad de México     007      09007
#> 878  0900700012456      09 Ciudad de México     007      09007
#> 879  0900700012460      09 Ciudad de México     007      09007
#> 880  0900700012475      09 Ciudad de México     007      09007
#> 881  0900700012494      09 Ciudad de México     007      09007
#> 882  0900700012507      09 Ciudad de México     007      09007
#> 883  0900700012511      09 Ciudad de México     007      09007
#> 884  0900700012526      09 Ciudad de México     007      09007
#> 885  0900700012530      09 Ciudad de México     007      09007
#> 886  0900700012545      09 Ciudad de México     007      09007
#> 887  090070001255A      09 Ciudad de México     007      09007
#> 888  0900700012564      09 Ciudad de México     007      09007
#> 889  0900700012579      09 Ciudad de México     007      09007
#> 890  0900700012600      09 Ciudad de México     007      09007
#> 891  0900700012615      09 Ciudad de México     007      09007
#> 892  090070001262A      09 Ciudad de México     007      09007
#> 893  0900700012634      09 Ciudad de México     007      09007
#> 894  0900700012649      09 Ciudad de México     007      09007
#> 895  0900700012653      09 Ciudad de México     007      09007
#> 896  0900700012668      09 Ciudad de México     007      09007
#> 897  0900700012672      09 Ciudad de México     007      09007
#> 898  0900700012687      09 Ciudad de México     007      09007
#> 899  0900700012691      09 Ciudad de México     007      09007
#> 900  0900700012704      09 Ciudad de México     007      09007
#> 901  0900700012719      09 Ciudad de México     007      09007
#> 902  0900700012723      09 Ciudad de México     007      09007
#> 903  0900700012738      09 Ciudad de México     007      09007
#> 904  0900700012757      09 Ciudad de México     007      09007
#> 905  0900700012776      09 Ciudad de México     007      09007
#> 906  0900700012780      09 Ciudad de México     007      09007
#> 907  0900700012795      09 Ciudad de México     007      09007
#> 908  0900700012808      09 Ciudad de México     007      09007
#> 909  0900700012812      09 Ciudad de México     007      09007
#> 910  0900700012831      09 Ciudad de México     007      09007
#> 911  0900700012846      09 Ciudad de México     007      09007
#> 912  0900700012850      09 Ciudad de México     007      09007
#> 913  090070001287A      09 Ciudad de México     007      09007
#> 914  0900700012884      09 Ciudad de México     007      09007
#> 915  0900700012899      09 Ciudad de México     007      09007
#> 916  0900700012901      09 Ciudad de México     007      09007
#> 917  0900700012920      09 Ciudad de México     007      09007
#> 918  0900700012935      09 Ciudad de México     007      09007
#> 919  090070001294A      09 Ciudad de México     007      09007
#> 920  0900700012954      09 Ciudad de México     007      09007
#> 921  0900700012969      09 Ciudad de México     007      09007
#> 922  0900700012973      09 Ciudad de México     007      09007
#> 923  0900700012988      09 Ciudad de México     007      09007
#> 924  0900700013026      09 Ciudad de México     007      09007
#> 925  0900700013030      09 Ciudad de México     007      09007
#> 926  0900700013045      09 Ciudad de México     007      09007
#> 927  090070001305A      09 Ciudad de México     007      09007
#> 928  0900700013064      09 Ciudad de México     007      09007
#> 929  0900700013079      09 Ciudad de México     007      09007
#> 930  0900700013083      09 Ciudad de México     007      09007
#> 931  0900700013100      09 Ciudad de México     007      09007
#> 932  0900700013115      09 Ciudad de México     007      09007
#> 933  0900700013134      09 Ciudad de México     007      09007
#> 934  0900700013149      09 Ciudad de México     007      09007
#> 935  0900700013153      09 Ciudad de México     007      09007
#> 936  0900700013204      09 Ciudad de México     007      09007
#> 937  0900700013219      09 Ciudad de México     007      09007
#> 938  0900700013223      09 Ciudad de México     007      09007
#> 939  0900700013238      09 Ciudad de México     007      09007
#> 940  0900700013242      09 Ciudad de México     007      09007
#> 941  0900700013257      09 Ciudad de México     007      09007
#> 942  0900700013276      09 Ciudad de México     007      09007
#> 943  0900700013295      09 Ciudad de México     007      09007
#> 944  0900700013327      09 Ciudad de México     007      09007
#> 945  0900700013346      09 Ciudad de México     007      09007
#> 946  0900700013365      09 Ciudad de México     007      09007
#> 947  090070001337A      09 Ciudad de México     007      09007
#> 948  0900700013401      09 Ciudad de México     007      09007
#> 949  0900700013420      09 Ciudad de México     007      09007
#> 950  0900700013488      09 Ciudad de México     007      09007
#> 951  0900700013492      09 Ciudad de México     007      09007
#> 952  0900700013505      09 Ciudad de México     007      09007
#> 953  090070001351A      09 Ciudad de México     007      09007
#> 954  0900700013539      09 Ciudad de México     007      09007
#> 955  0900700013558      09 Ciudad de México     007      09007
#> 956  0900700013562      09 Ciudad de México     007      09007
#> 957  0900700013577      09 Ciudad de México     007      09007
#> 958  0900700013581      09 Ciudad de México     007      09007
#> 959  0900700013596      09 Ciudad de México     007      09007
#> 960  0900700013613      09 Ciudad de México     007      09007
#> 961  0900700013628      09 Ciudad de México     007      09007
#> 962  0900700013632      09 Ciudad de México     007      09007
#> 963  0900700013647      09 Ciudad de México     007      09007
#> 964  0900700013651      09 Ciudad de México     007      09007
#> 965  0900700013666      09 Ciudad de México     007      09007
#> 966  0900700013670      09 Ciudad de México     007      09007
#> 967  090070001369A      09 Ciudad de México     007      09007
#> 968  0900700013702      09 Ciudad de México     007      09007
#> 969  0900700013717      09 Ciudad de México     007      09007
#> 970  0900700013721      09 Ciudad de México     007      09007
#> 971  0900700013740      09 Ciudad de México     007      09007
#> 972  0900700013755      09 Ciudad de México     007      09007
#> 973  090070001376A      09 Ciudad de México     007      09007
#> 974  0900700013774      09 Ciudad de México     007      09007
#> 975  0900700013789      09 Ciudad de México     007      09007
#> 976  0900700013793      09 Ciudad de México     007      09007
#> 977  0900700013806      09 Ciudad de México     007      09007
#> 978  0900700013810      09 Ciudad de México     007      09007
#> 979  0900700013825      09 Ciudad de México     007      09007
#> 980  090070001383A      09 Ciudad de México     007      09007
#> 981  0900700013844      09 Ciudad de México     007      09007
#> 982  0900700013859      09 Ciudad de México     007      09007
#> 983  0900700013863      09 Ciudad de México     007      09007
#> 984  0900700013897      09 Ciudad de México     007      09007
#> 985  090070001390A      09 Ciudad de México     007      09007
#> 986  0900700013914      09 Ciudad de México     007      09007
#> 987  0900700013967      09 Ciudad de México     007      09007
#> 988  0900700013971      09 Ciudad de México     007      09007
#> 989  0900700013986      09 Ciudad de México     007      09007
#> 990  0900700013990      09 Ciudad de México     007      09007
#> 991  090070001401A      09 Ciudad de México     007      09007
#> 992  0900700014024      09 Ciudad de México     007      09007
#> 993  0900700014039      09 Ciudad de México     007      09007
#> 994  0900700014043      09 Ciudad de México     007      09007
#> 995  0900700014058      09 Ciudad de México     007      09007
#> 996  0900700014062      09 Ciudad de México     007      09007
#> 997  0900700014077      09 Ciudad de México     007      09007
#> 998  0900700014081      09 Ciudad de México     007      09007
#> 999  0900700014096      09 Ciudad de México     007      09007
#> 1000 0900700014109      09 Ciudad de México     007      09007
#> 1001 0900700014113      09 Ciudad de México     007      09007
#> 1002 0900700014128      09 Ciudad de México     007      09007
#> 1003 0900700014147      09 Ciudad de México     007      09007
#> 1004 0900700014151      09 Ciudad de México     007      09007
#> 1005 0900700014166      09 Ciudad de México     007      09007
#> 1006 0900700014170      09 Ciudad de México     007      09007
#> 1007 0900700014185      09 Ciudad de México     007      09007
#> 1008 090070001419A      09 Ciudad de México     007      09007
#> 1009 0900700014202      09 Ciudad de México     007      09007
#> 1010 0900700014217      09 Ciudad de México     007      09007
#> 1011 0900700014236      09 Ciudad de México     007      09007
#> 1012 0900700014240      09 Ciudad de México     007      09007
#> 1013 090070001426A      09 Ciudad de México     007      09007
#> 1014 0900700014274      09 Ciudad de México     007      09007
#> 1015 0900700014289      09 Ciudad de México     007      09007
#> 1016 0900700014293      09 Ciudad de México     007      09007
#> 1017 0900700014306      09 Ciudad de México     007      09007
#> 1018 0900700014310      09 Ciudad de México     007      09007
#> 1019 0900700014325      09 Ciudad de México     007      09007
#> 1020 090070001433A      09 Ciudad de México     007      09007
#> 1021 0900700014344      09 Ciudad de México     007      09007
#> 1022 0900700014359      09 Ciudad de México     007      09007
#> 1023 0900700014363      09 Ciudad de México     007      09007
#> 1024 0900700014382      09 Ciudad de México     007      09007
#> 1025 0900700014397      09 Ciudad de México     007      09007
#> 1026 090070001440A      09 Ciudad de México     007      09007
#> 1027 0900700014414      09 Ciudad de México     007      09007
#> 1028 0900700014429      09 Ciudad de México     007      09007
#> 1029 0900700014433      09 Ciudad de México     007      09007
#> 1030 0900700014448      09 Ciudad de México     007      09007
#> 1031 0900700014452      09 Ciudad de México     007      09007
#> 1032 0900700014467      09 Ciudad de México     007      09007
#> 1033 0900700014471      09 Ciudad de México     007      09007
#> 1034 0900700014503      09 Ciudad de México     007      09007
#> 1035 0900700014522      09 Ciudad de México     007      09007
#> 1036 0900700014537      09 Ciudad de México     007      09007
#> 1037 0900700014541      09 Ciudad de México     007      09007
#> 1038 0900700014556      09 Ciudad de México     007      09007
#> 1039 0900700014560      09 Ciudad de México     007      09007
#> 1040 0900700014575      09 Ciudad de México     007      09007
#> 1041 0900700014594      09 Ciudad de México     007      09007
#> 1042 0900700014611      09 Ciudad de México     007      09007
#> 1043 0900700014645      09 Ciudad de México     007      09007
#> 1044 090070001465A      09 Ciudad de México     007      09007
#> 1045 0900700014664      09 Ciudad de México     007      09007
#> 1046 0900700014679      09 Ciudad de México     007      09007
#> 1047 0900700014683      09 Ciudad de México     007      09007
#> 1048 0900700014698      09 Ciudad de México     007      09007
#> 1049 0900700014715      09 Ciudad de México     007      09007
#> 1050 090070001472A      09 Ciudad de México     007      09007
#> 1051 0900700014734      09 Ciudad de México     007      09007
#> 1052 0900700014749      09 Ciudad de México     007      09007
#> 1053 0900700014768      09 Ciudad de México     007      09007
#> 1054 0900700014772      09 Ciudad de México     007      09007
#> 1055 0900700014791      09 Ciudad de México     007      09007
#> 1056 0900700014804      09 Ciudad de México     007      09007
#> 1057 0900700014838      09 Ciudad de México     007      09007
#> 1058 0900700014842      09 Ciudad de México     007      09007
#> 1059 0900700014857      09 Ciudad de México     007      09007
#> 1060 0900700014861      09 Ciudad de México     007      09007
#> 1061 0900700014876      09 Ciudad de México     007      09007
#> 1062 0900700014880      09 Ciudad de México     007      09007
#> 1063 0900700014895      09 Ciudad de México     007      09007
#> 1064 0900700014908      09 Ciudad de México     007      09007
#> 1065 0900700014912      09 Ciudad de México     007      09007
#> 1066 0900700014927      09 Ciudad de México     007      09007
#> 1067 0900700014931      09 Ciudad de México     007      09007
#> 1068 0900700014946      09 Ciudad de México     007      09007
#> 1069 0900700014965      09 Ciudad de México     007      09007
#> 1070 090070001497A      09 Ciudad de México     007      09007
#> 1071 0900700014984      09 Ciudad de México     007      09007
#> 1072 0900700014999      09 Ciudad de México     007      09007
#> 1073 0900700015003      09 Ciudad de México     007      09007
#> 1074 0900700015018      09 Ciudad de México     007      09007
#> 1075 0900700015037      09 Ciudad de México     007      09007
#> 1076 0900700015041      09 Ciudad de México     007      09007
#> 1077 0900700015056      09 Ciudad de México     007      09007
#> 1078 0900700015060      09 Ciudad de México     007      09007
#> 1079 0900700015075      09 Ciudad de México     007      09007
#> 1080 090070001508A      09 Ciudad de México     007      09007
#> 1081 0900700015094      09 Ciudad de México     007      09007
#> 1082 0900700015107      09 Ciudad de México     007      09007
#> 1083 0900700015111      09 Ciudad de México     007      09007
#> 1084 0900700015126      09 Ciudad de México     007      09007
#> 1085 0900700015130      09 Ciudad de México     007      09007
#> 1086 0900700015145      09 Ciudad de México     007      09007
#> 1087 090070001515A      09 Ciudad de México     007      09007
#> 1088 0900700015179      09 Ciudad de México     007      09007
#> 1089 0900700015183      09 Ciudad de México     007      09007
#> 1090 0900700015198      09 Ciudad de México     007      09007
#> 1091 0900700015200      09 Ciudad de México     007      09007
#> 1092 0900700015215      09 Ciudad de México     007      09007
#> 1093 090070001522A      09 Ciudad de México     007      09007
#> 1094 0900700015249      09 Ciudad de México     007      09007
#> 1095 0900700015253      09 Ciudad de México     007      09007
#> 1096 0900700015268      09 Ciudad de México     007      09007
#> 1097 0900700015272      09 Ciudad de México     007      09007
#> 1098 0900700015287      09 Ciudad de México     007      09007
#> 1099 0900700015291      09 Ciudad de México     007      09007
#> 1100 0900700015304      09 Ciudad de México     007      09007
#> 1101 0900700015319      09 Ciudad de México     007      09007
#> 1102 0900700015323      09 Ciudad de México     007      09007
#> 1103 0900700015338      09 Ciudad de México     007      09007
#> 1104 0900700015342      09 Ciudad de México     007      09007
#> 1105 0900700015357      09 Ciudad de México     007      09007
#> 1106 0900700015361      09 Ciudad de México     007      09007
#> 1107 0900700015376      09 Ciudad de México     007      09007
#> 1108 0900700015380      09 Ciudad de México     007      09007
#> 1109 0900700015395      09 Ciudad de México     007      09007
#> 1110 0900700015408      09 Ciudad de México     007      09007
#> 1111 0900700015412      09 Ciudad de México     007      09007
#> 1112 0900700015427      09 Ciudad de México     007      09007
#> 1113 0900700015431      09 Ciudad de México     007      09007
#> 1114 0900700015446      09 Ciudad de México     007      09007
#> 1115 0900700015450      09 Ciudad de México     007      09007
#> 1116 0900700015465      09 Ciudad de México     007      09007
#> 1117 090070001547A      09 Ciudad de México     007      09007
#> 1118 0900700015484      09 Ciudad de México     007      09007
#> 1119 0900700015499      09 Ciudad de México     007      09007
#> 1120 0900700015501      09 Ciudad de México     007      09007
#> 1121 0900700015516      09 Ciudad de México     007      09007
#> 1122 0900700015520      09 Ciudad de México     007      09007
#> 1123 0900700015535      09 Ciudad de México     007      09007
#> 1124 090070001554A      09 Ciudad de México     007      09007
#> 1125 0900700015554      09 Ciudad de México     007      09007
#> 1126 0900700015569      09 Ciudad de México     007      09007
#> 1127 0900700015573      09 Ciudad de México     007      09007
#> 1128 0900700015588      09 Ciudad de México     007      09007
#> 1129 0900700015592      09 Ciudad de México     007      09007
#> 1130 0900700015605      09 Ciudad de México     007      09007
#> 1131 090070001561A      09 Ciudad de México     007      09007
#> 1132 0900700015624      09 Ciudad de México     007      09007
#> 1133 0900700015639      09 Ciudad de México     007      09007
#> 1134 0900700015643      09 Ciudad de México     007      09007
#> 1135 0900700015658      09 Ciudad de México     007      09007
#> 1136 0900700015662      09 Ciudad de México     007      09007
#> 1137 0900700015677      09 Ciudad de México     007      09007
#> 1138 0900700015681      09 Ciudad de México     007      09007
#> 1139 0900700015696      09 Ciudad de México     007      09007
#> 1140 0900700015709      09 Ciudad de México     007      09007
#> 1141 0900700015713      09 Ciudad de México     007      09007
#> 1142 0900700015728      09 Ciudad de México     007      09007
#> 1143 0900700015732      09 Ciudad de México     007      09007
#> 1144 0900700015747      09 Ciudad de México     007      09007
#> 1145 0900700015751      09 Ciudad de México     007      09007
#> 1146 0900700015766      09 Ciudad de México     007      09007
#> 1147 0900700015770      09 Ciudad de México     007      09007
#> 1148 0900700015785      09 Ciudad de México     007      09007
#> 1149 090070001579A      09 Ciudad de México     007      09007
#> 1150 0900700015802      09 Ciudad de México     007      09007
#> 1151 0900700015817      09 Ciudad de México     007      09007
#> 1152 0900700015821      09 Ciudad de México     007      09007
#> 1153 0900700015836      09 Ciudad de México     007      09007
#> 1154 0900700015840      09 Ciudad de México     007      09007
#> 1155 0900700015855      09 Ciudad de México     007      09007
#> 1156 090070001586A      09 Ciudad de México     007      09007
#> 1157 0900700015874      09 Ciudad de México     007      09007
#> 1158 0900700015889      09 Ciudad de México     007      09007
#> 1159 0900700015893      09 Ciudad de México     007      09007
#> 1160 0900700015906      09 Ciudad de México     007      09007
#> 1161 0900700015910      09 Ciudad de México     007      09007
#> 1162 0900700015925      09 Ciudad de México     007      09007
#> 1163 090070001593A      09 Ciudad de México     007      09007
#> 1164 0900800010014      09 Ciudad de México     008      09008
#> 1165 0900800010029      09 Ciudad de México     008      09008
#> 1166 0900800010033      09 Ciudad de México     008      09008
#> 1167 0900800010048      09 Ciudad de México     008      09008
#> 1168 0900800010052      09 Ciudad de México     008      09008
#> 1169 0900800010067      09 Ciudad de México     008      09008
#> 1170 0900800010071      09 Ciudad de México     008      09008
#> 1171 0900800010086      09 Ciudad de México     008      09008
#> 1172 0900800010090      09 Ciudad de México     008      09008
#> 1173 0900800010103      09 Ciudad de México     008      09008
#> 1174 0900800010118      09 Ciudad de México     008      09008
#> 1175 0900800010122      09 Ciudad de México     008      09008
#> 1176 0900800010137      09 Ciudad de México     008      09008
#> 1177 0900800010141      09 Ciudad de México     008      09008
#> 1178 0900800010156      09 Ciudad de México     008      09008
#> 1179 0900800010160      09 Ciudad de México     008      09008
#> 1180 0900800010175      09 Ciudad de México     008      09008
#> 1181 090080001018A      09 Ciudad de México     008      09008
#> 1182 0900800010194      09 Ciudad de México     008      09008
#> 1183 0900800010207      09 Ciudad de México     008      09008
#> 1184 0900800010211      09 Ciudad de México     008      09008
#> 1185 0900800010226      09 Ciudad de México     008      09008
#> 1186 0900800010230      09 Ciudad de México     008      09008
#> 1187 0900800010245      09 Ciudad de México     008      09008
#> 1188 090080001025A      09 Ciudad de México     008      09008
#> 1189 0900800010264      09 Ciudad de México     008      09008
#> 1190 0900800010283      09 Ciudad de México     008      09008
#> 1191 0900800010298      09 Ciudad de México     008      09008
#> 1192 0900800010300      09 Ciudad de México     008      09008
#> 1193 0900800010315      09 Ciudad de México     008      09008
#> 1194 090080001032A      09 Ciudad de México     008      09008
#> 1195 0900800010334      09 Ciudad de México     008      09008
#> 1196 0900800010349      09 Ciudad de México     008      09008
#> 1197 0900800010353      09 Ciudad de México     008      09008
#> 1198 0900800010387      09 Ciudad de México     008      09008
#> 1199 0900800010404      09 Ciudad de México     008      09008
#> 1200 0900800010423      09 Ciudad de México     008      09008
#> 1201 0900800010438      09 Ciudad de México     008      09008
#> 1202 0900800010457      09 Ciudad de México     008      09008
#> 1203 0900800010461      09 Ciudad de México     008      09008
#> 1204 0900800010476      09 Ciudad de México     008      09008
#> 1205 0900800010495      09 Ciudad de México     008      09008
#> 1206 0900800010508      09 Ciudad de México     008      09008
#> 1207 0900800010512      09 Ciudad de México     008      09008
#> 1208 0900800010527      09 Ciudad de México     008      09008
#> 1209 0900800010531      09 Ciudad de México     008      09008
#> 1210 0900800010546      09 Ciudad de México     008      09008
#> 1211 0900800010550      09 Ciudad de México     008      09008
#> 1212 0900800010565      09 Ciudad de México     008      09008
#> 1213 090080001057A      09 Ciudad de México     008      09008
#> 1214 0900800010584      09 Ciudad de México     008      09008
#> 1215 0900800010599      09 Ciudad de México     008      09008
#> 1216 0900900010026      09 Ciudad de México     009      09009
#> 1217 0900900010308      09 Ciudad de México     009      09009
#> 1218 0900900010312      09 Ciudad de México     009      09009
#> 1219 0900900010327      09 Ciudad de México     009      09009
#> 1220 0900900010331      09 Ciudad de México     009      09009
#> 1221 0900900010492      09 Ciudad de México     009      09009
#> 1222 0900900010505      09 Ciudad de México     009      09009
#> 1223 0900900010562      09 Ciudad de México     009      09009
#> 1224 0900900110401      09 Ciudad de México     009      09009
#> 1225 0900900110416      09 Ciudad de México     009      09009
#> 1226 0900900110420      09 Ciudad de México     009      09009
#> 1227 0900900110435      09 Ciudad de México     009      09009
#> 1228 090090011051A      09 Ciudad de México     009      09009
#> 1229 0900900110543      09 Ciudad de México     009      09009
#> 1230 090090015012A      09 Ciudad de México     009      09009
#> 1231 0900900170365      09 Ciudad de México     009      09009
#> 1232 090090017037A      09 Ciudad de México     009      09009
#> 1233 0900900170384      09 Ciudad de México     009      09009
#> 1234 0900900170399      09 Ciudad de México     009      09009
#> 1235 0900900170558      09 Ciudad de México     009      09009
#> 1236 0900900240191      09 Ciudad de México     009      09009
#> 1237 0900900240204      09 Ciudad de México     009      09009
#> 1238 0900900240219      09 Ciudad de México     009      09009
#> 1239 0900900240577      09 Ciudad de México     009      09009
#> 1240 0900900240581      09 Ciudad de México     009      09009
#> 1241 0900900240596      09 Ciudad de México     009      09009
#> 1242 0900900240651      09 Ciudad de México     009      09009
#> 1243 090090029044A      09 Ciudad de México     009      09009
#> 1244 0900900290454      09 Ciudad de México     009      09009
#> 1245 0900900290469      09 Ciudad de México     009      09009
#> 1246 0900900290473      09 Ciudad de México     009      09009
#> 1247 0900900290609      09 Ciudad de México     009      09009
#> 1248 0900900330346      09 Ciudad de México     009      09009
#> 1249 0900900330350      09 Ciudad de México     009      09009
#> 1250 0900900330488      09 Ciudad de México     009      09009
#> 1251 0900900360223      09 Ciudad de México     009      09009
#> 1252 0900900360238      09 Ciudad de México     009      09009
#> 1253 0900900360242      09 Ciudad de México     009      09009
#> 1254 0900901520613      09 Ciudad de México     009      09009
#> 1255 0900901520628      09 Ciudad de México     009      09009
#> 1256 0900903000632      09 Ciudad de México     009      09009
#> 1257 0900903000647      09 Ciudad de México     009      09009
#> 1258 0901000010012      09 Ciudad de México     010      09010
#> 1259 0901000010027      09 Ciudad de México     010      09010
#> 1260 0901000010031      09 Ciudad de México     010      09010
#> 1261 0901000010046      09 Ciudad de México     010      09010
#> 1262 0901000010050      09 Ciudad de México     010      09010
#> 1263 0901000010065      09 Ciudad de México     010      09010
#> 1264 0901000010084      09 Ciudad de México     010      09010
#> 1265 0901000010099      09 Ciudad de México     010      09010
#> 1266 0901000010101      09 Ciudad de México     010      09010
#> 1267 0901000010116      09 Ciudad de México     010      09010
#> 1268 0901000010135      09 Ciudad de México     010      09010
#> 1269 090100001014A      09 Ciudad de México     010      09010
#> 1270 0901000010169      09 Ciudad de México     010      09010
#> 1271 0901000010173      09 Ciudad de México     010      09010
#> 1272 0901000010188      09 Ciudad de México     010      09010
#> 1273 0901000010192      09 Ciudad de México     010      09010
#> 1274 0901000010205      09 Ciudad de México     010      09010
#> 1275 090100001021A      09 Ciudad de México     010      09010
#> 1276 0901000010224      09 Ciudad de México     010      09010
#> 1277 0901000010239      09 Ciudad de México     010      09010
#> 1278 0901000010243      09 Ciudad de México     010      09010
#> 1279 0901000010258      09 Ciudad de México     010      09010
#> 1280 0901000010262      09 Ciudad de México     010      09010
#> 1281 0901000010277      09 Ciudad de México     010      09010
#> 1282 0901000010281      09 Ciudad de México     010      09010
#> 1283 0901000010296      09 Ciudad de México     010      09010
#> 1284 0901000010309      09 Ciudad de México     010      09010
#> 1285 0901000010313      09 Ciudad de México     010      09010
#> 1286 0901000010328      09 Ciudad de México     010      09010
#> 1287 0901000010332      09 Ciudad de México     010      09010
#> 1288 0901000010347      09 Ciudad de México     010      09010
#> 1289 0901000010351      09 Ciudad de México     010      09010
#> 1290 0901000010370      09 Ciudad de México     010      09010
#> 1291 0901000010385      09 Ciudad de México     010      09010
#> 1292 0901000010417      09 Ciudad de México     010      09010
#> 1293 0901000010421      09 Ciudad de México     010      09010
#> 1294 0901000010440      09 Ciudad de México     010      09010
#> 1295 0901000010455      09 Ciudad de México     010      09010
#> 1296 0901000010474      09 Ciudad de México     010      09010
#> 1297 0901000010489      09 Ciudad de México     010      09010
#> 1298 0901000010493      09 Ciudad de México     010      09010
#> 1299 0901000010506      09 Ciudad de México     010      09010
#> 1300 0901000010510      09 Ciudad de México     010      09010
#> 1301 0901000010525      09 Ciudad de México     010      09010
#> 1302 090100001053A      09 Ciudad de México     010      09010
#> 1303 0901000010544      09 Ciudad de México     010      09010
#> 1304 0901000010559      09 Ciudad de México     010      09010
#> 1305 0901000010563      09 Ciudad de México     010      09010
#> 1306 0901000010578      09 Ciudad de México     010      09010
#> 1307 0901000010597      09 Ciudad de México     010      09010
#> 1308 090100001060A      09 Ciudad de México     010      09010
#> 1309 0901000010614      09 Ciudad de México     010      09010
#> 1310 0901000010629      09 Ciudad de México     010      09010
#> 1311 0901000010633      09 Ciudad de México     010      09010
#> 1312 0901000010648      09 Ciudad de México     010      09010
#> 1313 0901000010667      09 Ciudad de México     010      09010
#> 1314 0901000010671      09 Ciudad de México     010      09010
#> 1315 0901000010686      09 Ciudad de México     010      09010
#> 1316 0901000010690      09 Ciudad de México     010      09010
#> 1317 0901000010703      09 Ciudad de México     010      09010
#> 1318 0901000010718      09 Ciudad de México     010      09010
#> 1319 0901000010722      09 Ciudad de México     010      09010
#> 1320 0901000010737      09 Ciudad de México     010      09010
#> 1321 0901000010741      09 Ciudad de México     010      09010
#> 1322 0901000010756      09 Ciudad de México     010      09010
#> 1323 0901000010760      09 Ciudad de México     010      09010
#> 1324 0901000010775      09 Ciudad de México     010      09010
#> 1325 090100001078A      09 Ciudad de México     010      09010
#> 1326 0901000010794      09 Ciudad de México     010      09010
#> 1327 0901000010807      09 Ciudad de México     010      09010
#> 1328 0901000010811      09 Ciudad de México     010      09010
#> 1329 0901000010826      09 Ciudad de México     010      09010
#> 1330 0901000010830      09 Ciudad de México     010      09010
#> 1331 0901000010845      09 Ciudad de México     010      09010
#> 1332 0901000010864      09 Ciudad de México     010      09010
#> 1333 0901000010898      09 Ciudad de México     010      09010
#> 1334 0901000010900      09 Ciudad de México     010      09010
#> 1335 0901000010915      09 Ciudad de México     010      09010
#> 1336 090100001092A      09 Ciudad de México     010      09010
#> 1337 0901000010949      09 Ciudad de México     010      09010
#> 1338 0901000010953      09 Ciudad de México     010      09010
#> 1339 0901000010968      09 Ciudad de México     010      09010
#> 1340 0901000010972      09 Ciudad de México     010      09010
#> 1341 0901000010987      09 Ciudad de México     010      09010
#> 1342 0901000010991      09 Ciudad de México     010      09010
#> 1343 0901000011006      09 Ciudad de México     010      09010
#> 1344 0901000011010      09 Ciudad de México     010      09010
#> 1345 0901000011025      09 Ciudad de México     010      09010
#> 1346 090100001103A      09 Ciudad de México     010      09010
#> 1347 0901000011044      09 Ciudad de México     010      09010
#> 1348 0901000011059      09 Ciudad de México     010      09010
#> 1349 0901000011063      09 Ciudad de México     010      09010
#> 1350 0901000011078      09 Ciudad de México     010      09010
#> 1351 090100001110A      09 Ciudad de México     010      09010
#> 1352 0901000011114      09 Ciudad de México     010      09010
#> 1353 0901000011129      09 Ciudad de México     010      09010
#> 1354 0901000011133      09 Ciudad de México     010      09010
#> 1355 0901000011148      09 Ciudad de México     010      09010
#> 1356 0901000011152      09 Ciudad de México     010      09010
#> 1357 0901000011171      09 Ciudad de México     010      09010
#> 1358 0901000011186      09 Ciudad de México     010      09010
#> 1359 0901000011190      09 Ciudad de México     010      09010
#> 1360 0901000011203      09 Ciudad de México     010      09010
#> 1361 0901000011218      09 Ciudad de México     010      09010
#> 1362 0901000011222      09 Ciudad de México     010      09010
#> 1363 0901000011237      09 Ciudad de México     010      09010
#> 1364 0901000011241      09 Ciudad de México     010      09010
#> 1365 0901000011260      09 Ciudad de México     010      09010
#> 1366 0901000011275      09 Ciudad de México     010      09010
#> 1367 090100001128A      09 Ciudad de México     010      09010
#> 1368 0901000011294      09 Ciudad de México     010      09010
#> 1369 0901000011307      09 Ciudad de México     010      09010
#> 1370 0901000011330      09 Ciudad de México     010      09010
#> 1371 0901000011345      09 Ciudad de México     010      09010
#> 1372 090100001135A      09 Ciudad de México     010      09010
#> 1373 0901000011364      09 Ciudad de México     010      09010
#> 1374 0901000011379      09 Ciudad de México     010      09010
#> 1375 0901000011434      09 Ciudad de México     010      09010
#> 1376 0901000011453      09 Ciudad de México     010      09010
#> 1377 0901000011468      09 Ciudad de México     010      09010
#> 1378 0901000011472      09 Ciudad de México     010      09010
#> 1379 0901000011487      09 Ciudad de México     010      09010
#> 1380 0901000011519      09 Ciudad de México     010      09010
#> 1381 0901000011523      09 Ciudad de México     010      09010
#> 1382 0901000011542      09 Ciudad de México     010      09010
#> 1383 0901000011557      09 Ciudad de México     010      09010
#> 1384 0901000011561      09 Ciudad de México     010      09010
#> 1385 0901000011580      09 Ciudad de México     010      09010
#> 1386 0901000011595      09 Ciudad de México     010      09010
#> 1387 0901000011627      09 Ciudad de México     010      09010
#> 1388 0901000011631      09 Ciudad de México     010      09010
#> 1389 0901000011646      09 Ciudad de México     010      09010
#> 1390 0901000011650      09 Ciudad de México     010      09010
#> 1391 0901000011665      09 Ciudad de México     010      09010
#> 1392 090100001167A      09 Ciudad de México     010      09010
#> 1393 0901000011684      09 Ciudad de México     010      09010
#> 1394 0901000011699      09 Ciudad de México     010      09010
#> 1395 0901000011716      09 Ciudad de México     010      09010
#> 1396 0901000011720      09 Ciudad de México     010      09010
#> 1397 0901000011735      09 Ciudad de México     010      09010
#> 1398 090100001174A      09 Ciudad de México     010      09010
#> 1399 0901000011754      09 Ciudad de México     010      09010
#> 1400 0901000011769      09 Ciudad de México     010      09010
#> 1401 0901000011773      09 Ciudad de México     010      09010
#> 1402 0901000011788      09 Ciudad de México     010      09010
#> 1403 0901000011792      09 Ciudad de México     010      09010
#> 1404 0901000011805      09 Ciudad de México     010      09010
#> 1405 090100001181A      09 Ciudad de México     010      09010
#> 1406 0901000011824      09 Ciudad de México     010      09010
#> 1407 0901000011839      09 Ciudad de México     010      09010
#> 1408 0901000011843      09 Ciudad de México     010      09010
#> 1409 0901000011858      09 Ciudad de México     010      09010
#> 1410 0901000011881      09 Ciudad de México     010      09010
#> 1411 0901000011913      09 Ciudad de México     010      09010
#> 1412 0901000011928      09 Ciudad de México     010      09010
#> 1413 0901000011932      09 Ciudad de México     010      09010
#> 1414 0901000011947      09 Ciudad de México     010      09010
#> 1415 0901000011951      09 Ciudad de México     010      09010
#> 1416 0901000011966      09 Ciudad de México     010      09010
#> 1417 0901000011970      09 Ciudad de México     010      09010
#> 1418 0901000011985      09 Ciudad de México     010      09010
#> 1419 090100001199A      09 Ciudad de México     010      09010
#> 1420 0901000012004      09 Ciudad de México     010      09010
#> 1421 0901000012019      09 Ciudad de México     010      09010
#> 1422 0901000012023      09 Ciudad de México     010      09010
#> 1423 0901000012038      09 Ciudad de México     010      09010
#> 1424 0901000012042      09 Ciudad de México     010      09010
#> 1425 0901000012057      09 Ciudad de México     010      09010
#> 1426 0901000012061      09 Ciudad de México     010      09010
#> 1427 0901000012076      09 Ciudad de México     010      09010
#> 1428 0901000012080      09 Ciudad de México     010      09010
#> 1429 0901000012095      09 Ciudad de México     010      09010
#> 1430 0901000012108      09 Ciudad de México     010      09010
#> 1431 0901000012112      09 Ciudad de México     010      09010
#> 1432 0901000012131      09 Ciudad de México     010      09010
#> 1433 0901000012146      09 Ciudad de México     010      09010
#> 1434 0901000012150      09 Ciudad de México     010      09010
#> 1435 0901000012165      09 Ciudad de México     010      09010
#> 1436 0901000012184      09 Ciudad de México     010      09010
#> 1437 0901000012199      09 Ciudad de México     010      09010
#> 1438 0901000012201      09 Ciudad de México     010      09010
#> 1439 0901000012216      09 Ciudad de México     010      09010
#> 1440 0901000012220      09 Ciudad de México     010      09010
#> 1441 0901000012235      09 Ciudad de México     010      09010
#> 1442 090100001224A      09 Ciudad de México     010      09010
#> 1443 0901000012254      09 Ciudad de México     010      09010
#> 1444 0901000012269      09 Ciudad de México     010      09010
#> 1445 0901000012273      09 Ciudad de México     010      09010
#> 1446 0901000012288      09 Ciudad de México     010      09010
#> 1447 0901000012292      09 Ciudad de México     010      09010
#> 1448 0901000012305      09 Ciudad de México     010      09010
#> 1449 090100001231A      09 Ciudad de México     010      09010
#> 1450 0901000012324      09 Ciudad de México     010      09010
#> 1451 0901000012339      09 Ciudad de México     010      09010
#> 1452 0901000012343      09 Ciudad de México     010      09010
#> 1453 0901000012358      09 Ciudad de México     010      09010
#> 1454 0901000012362      09 Ciudad de México     010      09010
#> 1455 0901000012377      09 Ciudad de México     010      09010
#> 1456 0901000012381      09 Ciudad de México     010      09010
#> 1457 090110001001A      09 Ciudad de México     011      09011
#> 1458 0901100010039      09 Ciudad de México     011      09011
#> 1459 0901100010043      09 Ciudad de México     011      09011
#> 1460 0901100010058      09 Ciudad de México     011      09011
#> 1461 0901100010077      09 Ciudad de México     011      09011
#> 1462 0901100010096      09 Ciudad de México     011      09011
#> 1463 0901100010113      09 Ciudad de México     011      09011
#> 1464 0901100010128      09 Ciudad de México     011      09011
#> 1465 0901100010132      09 Ciudad de México     011      09011
#> 1466 0901100010147      09 Ciudad de México     011      09011
#> 1467 0901100010151      09 Ciudad de México     011      09011
#> 1468 0901100010166      09 Ciudad de México     011      09011
#> 1469 0901100010170      09 Ciudad de México     011      09011
#> 1470 0901100010185      09 Ciudad de México     011      09011
#> 1471 0901100010202      09 Ciudad de México     011      09011
#> 1472 0901100010217      09 Ciudad de México     011      09011
#> 1473 0901100010240      09 Ciudad de México     011      09011
#> 1474 0901100010255      09 Ciudad de México     011      09011
#> 1475 090110001026A      09 Ciudad de México     011      09011
#> 1476 0901100010274      09 Ciudad de México     011      09011
#> 1477 0901100010289      09 Ciudad de México     011      09011
#> 1478 0901100010306      09 Ciudad de México     011      09011
#> 1479 0901100010310      09 Ciudad de México     011      09011
#> 1480 0901100010325      09 Ciudad de México     011      09011
#> 1481 0901100010344      09 Ciudad de México     011      09011
#> 1482 0901100010359      09 Ciudad de México     011      09011
#> 1483 0901100010363      09 Ciudad de México     011      09011
#> 1484 0901100010378      09 Ciudad de México     011      09011
#> 1485 0901100010382      09 Ciudad de México     011      09011
#> 1486 0901100010397      09 Ciudad de México     011      09011
#> 1487 090110001040A      09 Ciudad de México     011      09011
#> 1488 0901100010414      09 Ciudad de México     011      09011
#> 1489 0901100010433      09 Ciudad de México     011      09011
#> 1490 0901100010448      09 Ciudad de México     011      09011
#> 1491 0901100010452      09 Ciudad de México     011      09011
#> 1492 0901100010575      09 Ciudad de México     011      09011
#> 1493 0901100010594      09 Ciudad de México     011      09011
#> 1494 0901100010607      09 Ciudad de México     011      09011
#> 1495 0901100010626      09 Ciudad de México     011      09011
#> 1496 0901100010630      09 Ciudad de México     011      09011
#> 1497 0901100010645      09 Ciudad de México     011      09011
#> 1498 090110001065A      09 Ciudad de México     011      09011
#> 1499 0901100010664      09 Ciudad de México     011      09011
#> 1500 0901100010679      09 Ciudad de México     011      09011
#> 1501 0901100010753      09 Ciudad de México     011      09011
#> 1502 0901100010768      09 Ciudad de México     011      09011
#> 1503 0901100010772      09 Ciudad de México     011      09011
#> 1504 0901100010804      09 Ciudad de México     011      09011
#> 1505 0901100010819      09 Ciudad de México     011      09011
#> 1506 0901100010823      09 Ciudad de México     011      09011
#> 1507 0901100010927      09 Ciudad de México     011      09011
#> 1508 0901100010931      09 Ciudad de México     011      09011
#> 1509 0901100010946      09 Ciudad de México     011      09011
#> 1510 0901100010950      09 Ciudad de México     011      09011
#> 1511 0901100010984      09 Ciudad de México     011      09011
#> 1512 0901100010999      09 Ciudad de México     011      09011
#> 1513 0901100011056      09 Ciudad de México     011      09011
#> 1514 0901100011075      09 Ciudad de México     011      09011
#> 1515 090110001108A      09 Ciudad de México     011      09011
#> 1516 0901100011094      09 Ciudad de México     011      09011
#> 1517 0901100011111      09 Ciudad de México     011      09011
#> 1518 0901100011145      09 Ciudad de México     011      09011
#> 1519 090110001122A      09 Ciudad de México     011      09011
#> 1520 0901100011234      09 Ciudad de México     011      09011
#> 1521 0901100011249      09 Ciudad de México     011      09011
#> 1522 0901100011253      09 Ciudad de México     011      09011
#> 1523 0901100011268      09 Ciudad de México     011      09011
#> 1524 0901100011272      09 Ciudad de México     011      09011
#> 1525 0901100011287      09 Ciudad de México     011      09011
#> 1526 0901100011291      09 Ciudad de México     011      09011
#> 1527 0901100011304      09 Ciudad de México     011      09011
#> 1528 0901100011319      09 Ciudad de México     011      09011
#> 1529 0901100011323      09 Ciudad de México     011      09011
#> 1530 0901100011338      09 Ciudad de México     011      09011
#> 1531 0901100011342      09 Ciudad de México     011      09011
#> 1532 0901100011357      09 Ciudad de México     011      09011
#> 1533 0901100011361      09 Ciudad de México     011      09011
#> 1534 0901100011376      09 Ciudad de México     011      09011
#> 1535 0901100011380      09 Ciudad de México     011      09011
#> 1536 0901100011395      09 Ciudad de México     011      09011
#> 1537 0901100011412      09 Ciudad de México     011      09011
#> 1538 0901100011427      09 Ciudad de México     011      09011
#> 1539 0901100011431      09 Ciudad de México     011      09011
#> 1540 0901100011446      09 Ciudad de México     011      09011
#> 1541 0901100011450      09 Ciudad de México     011      09011
#> 1542 0901100011465      09 Ciudad de México     011      09011
#> 1543 090110001147A      09 Ciudad de México     011      09011
#> 1544 0901100011484      09 Ciudad de México     011      09011
#> 1545 0901100011499      09 Ciudad de México     011      09011
#> 1546 0901100011535      09 Ciudad de México     011      09011
#> 1547 090110001154A      09 Ciudad de México     011      09011
#> 1548 090110011072A      09 Ciudad de México     011      09011
#> 1549 0901100111037      09 Ciudad de México     011      09011
#> 1550 0901100111041      09 Ciudad de México     011      09011
#> 1551 0901100210787      09 Ciudad de México     011      09011
#> 1552 0901100210791      09 Ciudad de México     011      09011
#> 1553 0901100211003      09 Ciudad de México     011      09011
#> 1554 0901100211018      09 Ciudad de México     011      09011
#> 1555 0901100211022      09 Ciudad de México     011      09011
#> 1556 090110021115A      09 Ciudad de México     011      09011
#> 1557 0901100211516      09 Ciudad de México     011      09011
#> 1558 0901100240734      09 Ciudad de México     011      09011
#> 1559 0901100240749      09 Ciudad de México     011      09011
#> 1560 0901100241183      09 Ciudad de México     011      09011
#> 1561 0901100241408      09 Ciudad de México     011      09011
#> 1562 0901100241520      09 Ciudad de México     011      09011
#> 1563 0901100260965      09 Ciudad de México     011      09011
#> 1564 090110026097A      09 Ciudad de México     011      09011
#> 1565 0901100261164      09 Ciudad de México     011      09011
#> 1566 0901100261501      09 Ciudad de México     011      09011
#> 1567 0901101101107      09 Ciudad de México     011      09011
#> 1568 0901200010017      09 Ciudad de México     012      09012
#> 1569 0901200010021      09 Ciudad de México     012      09012
#> 1570 0901200010040      09 Ciudad de México     012      09012
#> 1571 0901200010074      09 Ciudad de México     012      09012
#> 1572 0901200010089      09 Ciudad de México     012      09012
#> 1573 0901200010093      09 Ciudad de México     012      09012
#> 1574 0901200010106      09 Ciudad de México     012      09012
#> 1575 0901200010125      09 Ciudad de México     012      09012
#> 1576 090120001013A      09 Ciudad de México     012      09012
#> 1577 0901200010144      09 Ciudad de México     012      09012
#> 1578 0901200010159      09 Ciudad de México     012      09012
#> 1579 0901200010163      09 Ciudad de México     012      09012
#> 1580 0901200010178      09 Ciudad de México     012      09012
#> 1581 0901200010182      09 Ciudad de México     012      09012
#> 1582 0901200010197      09 Ciudad de México     012      09012
#> 1583 090120001020A      09 Ciudad de México     012      09012
#> 1584 0901200010214      09 Ciudad de México     012      09012
#> 1585 0901200010229      09 Ciudad de México     012      09012
#> 1586 0901200010233      09 Ciudad de México     012      09012
#> 1587 0901200010248      09 Ciudad de México     012      09012
#> 1588 0901200010267      09 Ciudad de México     012      09012
#> 1589 0901200010303      09 Ciudad de México     012      09012
#> 1590 0901200010318      09 Ciudad de México     012      09012
#> 1591 0901200010322      09 Ciudad de México     012      09012
#> 1592 0901200010337      09 Ciudad de México     012      09012
#> 1593 0901200010341      09 Ciudad de México     012      09012
#> 1594 0901200010360      09 Ciudad de México     012      09012
#> 1595 0901200010375      09 Ciudad de México     012      09012
#> 1596 090120001038A      09 Ciudad de México     012      09012
#> 1597 0901200010394      09 Ciudad de México     012      09012
#> 1598 0901200010407      09 Ciudad de México     012      09012
#> 1599 0901200010411      09 Ciudad de México     012      09012
#> 1600 0901200010426      09 Ciudad de México     012      09012
#> 1601 0901200010430      09 Ciudad de México     012      09012
#> 1602 0901200010445      09 Ciudad de México     012      09012
#> 1603 090120001045A      09 Ciudad de México     012      09012
#> 1604 0901200010464      09 Ciudad de México     012      09012
#> 1605 0901200010479      09 Ciudad de México     012      09012
#> 1606 0901200010483      09 Ciudad de México     012      09012
#> 1607 0901200010498      09 Ciudad de México     012      09012
#> 1608 0901200010500      09 Ciudad de México     012      09012
#> 1609 0901200010515      09 Ciudad de México     012      09012
#> 1610 090120001052A      09 Ciudad de México     012      09012
#> 1611 0901200010534      09 Ciudad de México     012      09012
#> 1612 0901200010549      09 Ciudad de México     012      09012
#> 1613 0901200010553      09 Ciudad de México     012      09012
#> 1614 0901200010568      09 Ciudad de México     012      09012
#> 1615 0901200010572      09 Ciudad de México     012      09012
#> 1616 0901200010587      09 Ciudad de México     012      09012
#> 1617 0901200010591      09 Ciudad de México     012      09012
#> 1618 0901200010604      09 Ciudad de México     012      09012
#> 1619 0901200010619      09 Ciudad de México     012      09012
#> 1620 0901200010623      09 Ciudad de México     012      09012
#> 1621 0901200010638      09 Ciudad de México     012      09012
#> 1622 0901200010642      09 Ciudad de México     012      09012
#> 1623 0901200010657      09 Ciudad de México     012      09012
#> 1624 0901200010661      09 Ciudad de México     012      09012
#> 1625 0901200010676      09 Ciudad de México     012      09012
#> 1626 0901200010680      09 Ciudad de México     012      09012
#> 1627 0901200010695      09 Ciudad de México     012      09012
#> 1628 0901200010708      09 Ciudad de México     012      09012
#> 1629 0901200010712      09 Ciudad de México     012      09012
#> 1630 0901200010727      09 Ciudad de México     012      09012
#> 1631 0901200010731      09 Ciudad de México     012      09012
#> 1632 0901200010746      09 Ciudad de México     012      09012
#> 1633 0901200010750      09 Ciudad de México     012      09012
#> 1634 0901200010765      09 Ciudad de México     012      09012
#> 1635 090120001077A      09 Ciudad de México     012      09012
#> 1636 0901200010784      09 Ciudad de México     012      09012
#> 1637 0901200010799      09 Ciudad de México     012      09012
#> 1638 0901200010801      09 Ciudad de México     012      09012
#> 1639 0901200010816      09 Ciudad de México     012      09012
#> 1640 0901200010820      09 Ciudad de México     012      09012
#> 1641 0901200010835      09 Ciudad de México     012      09012
#> 1642 090120001084A      09 Ciudad de México     012      09012
#> 1643 0901200010854      09 Ciudad de México     012      09012
#> 1644 0901200010869      09 Ciudad de México     012      09012
#> 1645 0901200010888      09 Ciudad de México     012      09012
#> 1646 0901200010892      09 Ciudad de México     012      09012
#> 1647 0901200010905      09 Ciudad de México     012      09012
#> 1648 090120001091A      09 Ciudad de México     012      09012
#> 1649 0901200010924      09 Ciudad de México     012      09012
#> 1650 0901200010939      09 Ciudad de México     012      09012
#> 1651 0901200010943      09 Ciudad de México     012      09012
#> 1652 0901200010958      09 Ciudad de México     012      09012
#> 1653 0901200010962      09 Ciudad de México     012      09012
#> 1654 0901200010977      09 Ciudad de México     012      09012
#> 1655 0901200010981      09 Ciudad de México     012      09012
#> 1656 0901200010996      09 Ciudad de México     012      09012
#> 1657 0901200011000      09 Ciudad de México     012      09012
#> 1658 0901200011015      09 Ciudad de México     012      09012
#> 1659 090120001102A      09 Ciudad de México     012      09012
#> 1660 0901200011034      09 Ciudad de México     012      09012
#> 1661 0901200011049      09 Ciudad de México     012      09012
#> 1662 0901200011053      09 Ciudad de México     012      09012
#> 1663 0901200011068      09 Ciudad de México     012      09012
#> 1664 0901200011072      09 Ciudad de México     012      09012
#> 1665 0901200011087      09 Ciudad de México     012      09012
#> 1666 0901200011091      09 Ciudad de México     012      09012
#> 1667 0901200011104      09 Ciudad de México     012      09012
#> 1668 0901200011119      09 Ciudad de México     012      09012
#> 1669 0901200011123      09 Ciudad de México     012      09012
#> 1670 0901200011142      09 Ciudad de México     012      09012
#> 1671 0901200011157      09 Ciudad de México     012      09012
#> 1672 0901200011161      09 Ciudad de México     012      09012
#> 1673 0901200011176      09 Ciudad de México     012      09012
#> 1674 0901200011195      09 Ciudad de México     012      09012
#> 1675 0901200011212      09 Ciudad de México     012      09012
#> 1676 0901200011299      09 Ciudad de México     012      09012
#> 1677 0901200011316      09 Ciudad de México     012      09012
#> 1678 0901200011369      09 Ciudad de México     012      09012
#> 1679 0901200011388      09 Ciudad de México     012      09012
#> 1680 0901200011424      09 Ciudad de México     012      09012
#> 1681 0901200011439      09 Ciudad de México     012      09012
#> 1682 0901200011443      09 Ciudad de México     012      09012
#> 1683 0901200011458      09 Ciudad de México     012      09012
#> 1684 0901200011462      09 Ciudad de México     012      09012
#> 1685 0901200011477      09 Ciudad de México     012      09012
#> 1686 0901200011481      09 Ciudad de México     012      09012
#> 1687 0901200011496      09 Ciudad de México     012      09012
#> 1688 0901200011509      09 Ciudad de México     012      09012
#> 1689 0901200011513      09 Ciudad de México     012      09012
#> 1690 0901200011547      09 Ciudad de México     012      09012
#> 1691 0901200011566      09 Ciudad de México     012      09012
#> 1692 0901200011570      09 Ciudad de México     012      09012
#> 1693 0901200011585      09 Ciudad de México     012      09012
#> 1694 090120001159A      09 Ciudad de México     012      09012
#> 1695 0901200011602      09 Ciudad de México     012      09012
#> 1696 0901200011617      09 Ciudad de México     012      09012
#> 1697 0901200011621      09 Ciudad de México     012      09012
#> 1698 0901200011636      09 Ciudad de México     012      09012
#> 1699 0901200011640      09 Ciudad de México     012      09012
#> 1700 0901200011655      09 Ciudad de México     012      09012
#> 1701 090120001173A      09 Ciudad de México     012      09012
#> 1702 0901200011744      09 Ciudad de México     012      09012
#> 1703 0901200011759      09 Ciudad de México     012      09012
#> 1704 0901200011890      09 Ciudad de México     012      09012
#> 1705 0901200011903      09 Ciudad de México     012      09012
#> 1706 0901200011918      09 Ciudad de México     012      09012
#> 1707 0901200011922      09 Ciudad de México     012      09012
#> 1708 0901200011937      09 Ciudad de México     012      09012
#> 1709 0901200011941      09 Ciudad de México     012      09012
#> 1710 0901200011956      09 Ciudad de México     012      09012
#> 1711 0901200011960      09 Ciudad de México     012      09012
#> 1712 0901200011975      09 Ciudad de México     012      09012
#> 1713 090120001198A      09 Ciudad de México     012      09012
#> 1714 0901200011994      09 Ciudad de México     012      09012
#> 1715 0901200012009      09 Ciudad de México     012      09012
#> 1716 0901200012013      09 Ciudad de México     012      09012
#> 1717 0901200012047      09 Ciudad de México     012      09012
#> 1718 0901200012051      09 Ciudad de México     012      09012
#> 1719 0901200012066      09 Ciudad de México     012      09012
#> 1720 0901200012070      09 Ciudad de México     012      09012
#> 1721 0901200012085      09 Ciudad de México     012      09012
#> 1722 0901200012102      09 Ciudad de México     012      09012
#> 1723 0901200012121      09 Ciudad de México     012      09012
#> 1724 0901200012136      09 Ciudad de México     012      09012
#> 1725 0901200012140      09 Ciudad de México     012      09012
#> 1726 0901200012155      09 Ciudad de México     012      09012
#> 1727 090120001216A      09 Ciudad de México     012      09012
#> 1728 0901200012174      09 Ciudad de México     012      09012
#> 1729 0901200012189      09 Ciudad de México     012      09012
#> 1730 0901200012193      09 Ciudad de México     012      09012
#> 1731 0901200012206      09 Ciudad de México     012      09012
#> 1732 0901200012210      09 Ciudad de México     012      09012
#> 1733 0901200012225      09 Ciudad de México     012      09012
#> 1734 090120001223A      09 Ciudad de México     012      09012
#> 1735 0901200012244      09 Ciudad de México     012      09012
#> 1736 0901200012259      09 Ciudad de México     012      09012
#> 1737 0901200012263      09 Ciudad de México     012      09012
#> 1738 0901200012278      09 Ciudad de México     012      09012
#> 1739 0901200012282      09 Ciudad de México     012      09012
#> 1740 0901200012333      09 Ciudad de México     012      09012
#> 1741 0901200012348      09 Ciudad de México     012      09012
#> 1742 0901200012352      09 Ciudad de México     012      09012
#> 1743 0901200012367      09 Ciudad de México     012      09012
#> 1744 0901200012371      09 Ciudad de México     012      09012
#> 1745 0901200012386      09 Ciudad de México     012      09012
#> 1746 0901200012441      09 Ciudad de México     012      09012
#> 1747 0901200012456      09 Ciudad de México     012      09012
#> 1748 0901200192460      09 Ciudad de México     012      09012
#> 1749 0901200192475      09 Ciudad de México     012      09012
#> 1750 0901200261528      09 Ciudad de México     012      09012
#> 1751 0901200261532      09 Ciudad de México     012      09012
#> 1752 090120026166A      09 Ciudad de México     012      09012
#> 1753 0901200261674      09 Ciudad de México     012      09012
#> 1754 0901200261689      09 Ciudad de México     012      09012
#> 1755 0901200261693      09 Ciudad de México     012      09012
#> 1756 0901200261706      09 Ciudad de México     012      09012
#> 1757 0901200261710      09 Ciudad de México     012      09012
#> 1758 0901200262297      09 Ciudad de México     012      09012
#> 1759 0901200262314      09 Ciudad de México     012      09012
#> 1760 0901200262329      09 Ciudad de México     012      09012
#> 1761 0901200262390      09 Ciudad de México     012      09012
#> 1762 0901200262403      09 Ciudad de México     012      09012
#> 1763 0901200262418      09 Ciudad de México     012      09012
#> 1764 0901200262437      09 Ciudad de México     012      09012
#> 1765 090120026248A      09 Ciudad de México     012      09012
#> 1766 0901200271763      09 Ciudad de México     012      09012
#> 1767 0901200271778      09 Ciudad de México     012      09012
#> 1768 0901200271782      09 Ciudad de México     012      09012
#> 1769 0901200271797      09 Ciudad de México     012      09012
#> 1770 090120027180A      09 Ciudad de México     012      09012
#> 1771 0901200272028      09 Ciudad de México     012      09012
#> 1772 0901200272032      09 Ciudad de México     012      09012
#> 1773 090120027230A      09 Ciudad de México     012      09012
#> 1774 0901200272422      09 Ciudad de México     012      09012
#> 1775 0901201351227      09 Ciudad de México     012      09012
#> 1776 0901300010014      09 Ciudad de México     013      09013
#> 1777 0901300010029      09 Ciudad de México     013      09013
#> 1778 0901300010033      09 Ciudad de México     013      09013
#> 1779 0901300010052      09 Ciudad de México     013      09013
#> 1780 0901300010067      09 Ciudad de México     013      09013
#> 1781 0901300010086      09 Ciudad de México     013      09013
#> 1782 0901300010090      09 Ciudad de México     013      09013
#> 1783 0901300010122      09 Ciudad de México     013      09013
#> 1784 0901300010137      09 Ciudad de México     013      09013
#> 1785 0901300010160      09 Ciudad de México     013      09013
#> 1786 0901300010175      09 Ciudad de México     013      09013
#> 1787 090130001018A      09 Ciudad de México     013      09013
#> 1788 0901300010194      09 Ciudad de México     013      09013
#> 1789 0901300010207      09 Ciudad de México     013      09013
#> 1790 0901300010211      09 Ciudad de México     013      09013
#> 1791 0901300010226      09 Ciudad de México     013      09013
#> 1792 0901300010230      09 Ciudad de México     013      09013
#> 1793 0901300010245      09 Ciudad de México     013      09013
#> 1794 090130001025A      09 Ciudad de México     013      09013
#> 1795 0901300010279      09 Ciudad de México     013      09013
#> 1796 0901300010283      09 Ciudad de México     013      09013
#> 1797 0901300010298      09 Ciudad de México     013      09013
#> 1798 0901300010300      09 Ciudad de México     013      09013
#> 1799 0901300010315      09 Ciudad de México     013      09013
#> 1800 090130001032A      09 Ciudad de México     013      09013
#> 1801 0901300010334      09 Ciudad de México     013      09013
#> 1802 0901300010353      09 Ciudad de México     013      09013
#> 1803 0901300010368      09 Ciudad de México     013      09013
#> 1804 0901300010372      09 Ciudad de México     013      09013
#> 1805 0901300010387      09 Ciudad de México     013      09013
#> 1806 0901300010391      09 Ciudad de México     013      09013
#> 1807 0901300010404      09 Ciudad de México     013      09013
#> 1808 0901300010419      09 Ciudad de México     013      09013
#> 1809 0901300010423      09 Ciudad de México     013      09013
#> 1810 0901300010438      09 Ciudad de México     013      09013
#> 1811 0901300010442      09 Ciudad de México     013      09013
#> 1812 0901300010461      09 Ciudad de México     013      09013
#> 1813 0901300010480      09 Ciudad de México     013      09013
#> 1814 0901300010495      09 Ciudad de México     013      09013
#> 1815 0901300010508      09 Ciudad de México     013      09013
#> 1816 0901300010527      09 Ciudad de México     013      09013
#> 1817 0901300010550      09 Ciudad de México     013      09013
#> 1818 0901300010565      09 Ciudad de México     013      09013
#> 1819 090130001057A      09 Ciudad de México     013      09013
#> 1820 0901300010599      09 Ciudad de México     013      09013
#> 1821 0901300010601      09 Ciudad de México     013      09013
#> 1822 090130001064A      09 Ciudad de México     013      09013
#> 1823 0901300010654      09 Ciudad de México     013      09013
#> 1824 0901300010669      09 Ciudad de México     013      09013
#> 1825 0901300010688      09 Ciudad de México     013      09013
#> 1826 0901300010692      09 Ciudad de México     013      09013
#> 1827 0901300010705      09 Ciudad de México     013      09013
#> 1828 090130001071A      09 Ciudad de México     013      09013
#> 1829 0901300010724      09 Ciudad de México     013      09013
#> 1830 0901300010739      09 Ciudad de México     013      09013
#> 1831 0901300010743      09 Ciudad de México     013      09013
#> 1832 0901300010758      09 Ciudad de México     013      09013
#> 1833 0901300010762      09 Ciudad de México     013      09013
#> 1834 0901300010777      09 Ciudad de México     013      09013
#> 1835 0901300010809      09 Ciudad de México     013      09013
#> 1836 0901300010813      09 Ciudad de México     013      09013
#> 1837 0901300010828      09 Ciudad de México     013      09013
#> 1838 0901300010832      09 Ciudad de México     013      09013
#> 1839 0901300010847      09 Ciudad de México     013      09013
#> 1840 0901300010851      09 Ciudad de México     013      09013
#> 1841 0901300010866      09 Ciudad de México     013      09013
#> 1842 0901300010870      09 Ciudad de México     013      09013
#> 1843 0901300010885      09 Ciudad de México     013      09013
#> 1844 090130001089A      09 Ciudad de México     013      09013
#> 1845 0901300010917      09 Ciudad de México     013      09013
#> 1846 0901300011027      09 Ciudad de México     013      09013
#> 1847 0901300011031      09 Ciudad de México     013      09013
#> 1848 0901300011046      09 Ciudad de México     013      09013
#> 1849 0901300011050      09 Ciudad de México     013      09013
#> 1850 0901300011065      09 Ciudad de México     013      09013
#> 1851 090130001107A      09 Ciudad de México     013      09013
#> 1852 0901300011084      09 Ciudad de México     013      09013
#> 1853 0901300011099      09 Ciudad de México     013      09013
#> 1854 0901300011101      09 Ciudad de México     013      09013
#> 1855 0901300011116      09 Ciudad de México     013      09013
#> 1856 0901300011120      09 Ciudad de México     013      09013
#> 1857 0901300011135      09 Ciudad de México     013      09013
#> 1858 090130001114A      09 Ciudad de México     013      09013
#> 1859 0901300011154      09 Ciudad de México     013      09013
#> 1860 0901300011169      09 Ciudad de México     013      09013
#> 1861 0901300011173      09 Ciudad de México     013      09013
#> 1862 0901300011188      09 Ciudad de México     013      09013
#> 1863 0901300011192      09 Ciudad de México     013      09013
#> 1864 0901300011205      09 Ciudad de México     013      09013
#> 1865 090130001121A      09 Ciudad de México     013      09013
#> 1866 0901300011224      09 Ciudad de México     013      09013
#> 1867 0901300011239      09 Ciudad de México     013      09013
#> 1868 0901300011243      09 Ciudad de México     013      09013
#> 1869 0901300011262      09 Ciudad de México     013      09013
#> 1870 0901300011277      09 Ciudad de México     013      09013
#> 1871 0901300011296      09 Ciudad de México     013      09013
#> 1872 0901300011309      09 Ciudad de México     013      09013
#> 1873 0901300011313      09 Ciudad de México     013      09013
#> 1874 0901300011328      09 Ciudad de México     013      09013
#> 1875 0901300011332      09 Ciudad de México     013      09013
#> 1876 0901300011347      09 Ciudad de México     013      09013
#> 1877 0901300011366      09 Ciudad de México     013      09013
#> 1878 0901300011370      09 Ciudad de México     013      09013
#> 1879 0901300011385      09 Ciudad de México     013      09013
#> 1880 090130001139A      09 Ciudad de México     013      09013
#> 1881 0901300011402      09 Ciudad de México     013      09013
#> 1882 0901300011417      09 Ciudad de México     013      09013
#> 1883 0901300011421      09 Ciudad de México     013      09013
#> 1884 0901300011436      09 Ciudad de México     013      09013
#> 1885 0901300011440      09 Ciudad de México     013      09013
#> 1886 0901300011455      09 Ciudad de México     013      09013
#> 1887 090130001146A      09 Ciudad de México     013      09013
#> 1888 0901300011474      09 Ciudad de México     013      09013
#> 1889 0901300011489      09 Ciudad de México     013      09013
#> 1890 0901300011493      09 Ciudad de México     013      09013
#> 1891 0901300011506      09 Ciudad de México     013      09013
#> 1892 0901300011510      09 Ciudad de México     013      09013
#> 1893 0901300011525      09 Ciudad de México     013      09013
#> 1894 0901300011544      09 Ciudad de México     013      09013
#> 1895 0901300011559      09 Ciudad de México     013      09013
#> 1896 0901300011563      09 Ciudad de México     013      09013
#> 1897 0901300011578      09 Ciudad de México     013      09013
#> 1898 0901400010011      09 Ciudad de México     014      09014
#> 1899 0901400010026      09 Ciudad de México     014      09014
#> 1900 0901400010030      09 Ciudad de México     014      09014
#> 1901 0901400010045      09 Ciudad de México     014      09014
#> 1902 090140001005A      09 Ciudad de México     014      09014
#> 1903 0901400010064      09 Ciudad de México     014      09014
#> 1904 0901400010079      09 Ciudad de México     014      09014
#> 1905 0901400010083      09 Ciudad de México     014      09014
#> 1906 0901400010098      09 Ciudad de México     014      09014
#> 1907 0901400010100      09 Ciudad de México     014      09014
#> 1908 0901400010115      09 Ciudad de México     014      09014
#> 1909 090140001012A      09 Ciudad de México     014      09014
#> 1910 0901400010134      09 Ciudad de México     014      09014
#> 1911 0901400010149      09 Ciudad de México     014      09014
#> 1912 0901400010153      09 Ciudad de México     014      09014
#> 1913 0901400010168      09 Ciudad de México     014      09014
#> 1914 0901400010172      09 Ciudad de México     014      09014
#> 1915 0901400010187      09 Ciudad de México     014      09014
#> 1916 0901400010191      09 Ciudad de México     014      09014
#> 1917 0901400010204      09 Ciudad de México     014      09014
#> 1918 0901400010219      09 Ciudad de México     014      09014
#> 1919 0901400010223      09 Ciudad de México     014      09014
#> 1920 0901400010238      09 Ciudad de México     014      09014
#> 1921 0901400010242      09 Ciudad de México     014      09014
#> 1922 0901400010257      09 Ciudad de México     014      09014
#> 1923 0901400010261      09 Ciudad de México     014      09014
#> 1924 0901400010276      09 Ciudad de México     014      09014
#> 1925 0901400010280      09 Ciudad de México     014      09014
#> 1926 0901400010295      09 Ciudad de México     014      09014
#> 1927 0901400010308      09 Ciudad de México     014      09014
#> 1928 0901400010312      09 Ciudad de México     014      09014
#> 1929 0901400010327      09 Ciudad de México     014      09014
#> 1930 0901400010331      09 Ciudad de México     014      09014
#> 1931 0901400010346      09 Ciudad de México     014      09014
#> 1932 0901400010350      09 Ciudad de México     014      09014
#> 1933 0901400010365      09 Ciudad de México     014      09014
#> 1934 090140001037A      09 Ciudad de México     014      09014
#> 1935 0901400010384      09 Ciudad de México     014      09014
#> 1936 0901400010399      09 Ciudad de México     014      09014
#> 1937 0901400010401      09 Ciudad de México     014      09014
#> 1938 0901400010416      09 Ciudad de México     014      09014
#> 1939 0901400010420      09 Ciudad de México     014      09014
#> 1940 0901400010435      09 Ciudad de México     014      09014
#> 1941 090140001044A      09 Ciudad de México     014      09014
#> 1942 0901400010454      09 Ciudad de México     014      09014
#> 1943 0901400010469      09 Ciudad de México     014      09014
#> 1944 0901400010473      09 Ciudad de México     014      09014
#> 1945 0901400010488      09 Ciudad de México     014      09014
#> 1946 0901400010492      09 Ciudad de México     014      09014
#> 1947 0901400010505      09 Ciudad de México     014      09014
#> 1948 090140001051A      09 Ciudad de México     014      09014
#> 1949 0901400010524      09 Ciudad de México     014      09014
#> 1950 0901400010539      09 Ciudad de México     014      09014
#> 1951 0901400010543      09 Ciudad de México     014      09014
#> 1952 0901400010558      09 Ciudad de México     014      09014
#> 1953 0901400010562      09 Ciudad de México     014      09014
#> 1954 0901400010577      09 Ciudad de México     014      09014
#> 1955 0901400010581      09 Ciudad de México     014      09014
#> 1956 0901400010596      09 Ciudad de México     014      09014
#> 1957 0901400010609      09 Ciudad de México     014      09014
#> 1958 0901400010613      09 Ciudad de México     014      09014
#> 1959 0901400010628      09 Ciudad de México     014      09014
#> 1960 0901400010632      09 Ciudad de México     014      09014
#> 1961 0901400010647      09 Ciudad de México     014      09014
#> 1962 0901400010651      09 Ciudad de México     014      09014
#> 1963 0901400010666      09 Ciudad de México     014      09014
#> 1964 0901400010670      09 Ciudad de México     014      09014
#> 1965 0901400010685      09 Ciudad de México     014      09014
#> 1966 090140001069A      09 Ciudad de México     014      09014
#> 1967 0901400010702      09 Ciudad de México     014      09014
#> 1968 0901400010717      09 Ciudad de México     014      09014
#> 1969 0901400010721      09 Ciudad de México     014      09014
#> 1970 0901400010736      09 Ciudad de México     014      09014
#> 1971 0901400010740      09 Ciudad de México     014      09014
#> 1972 0901400010755      09 Ciudad de México     014      09014
#> 1973 090140001076A      09 Ciudad de México     014      09014
#> 1974 0901400010774      09 Ciudad de México     014      09014
#> 1975 0901400010789      09 Ciudad de México     014      09014
#> 1976 0901400010793      09 Ciudad de México     014      09014
#> 1977 0901400010806      09 Ciudad de México     014      09014
#> 1978 0901400010810      09 Ciudad de México     014      09014
#> 1979 0901400010825      09 Ciudad de México     014      09014
#> 1980 090140001083A      09 Ciudad de México     014      09014
#> 1981 0901400010844      09 Ciudad de México     014      09014
#> 1982 0901400010859      09 Ciudad de México     014      09014
#> 1983 0901400010863      09 Ciudad de México     014      09014
#> 1984 0901400010878      09 Ciudad de México     014      09014
#> 1985 0901400010882      09 Ciudad de México     014      09014
#> 1986 0901400010897      09 Ciudad de México     014      09014
#> 1987 090140001090A      09 Ciudad de México     014      09014
#> 1988 0901400010914      09 Ciudad de México     014      09014
#> 1989 0901400010929      09 Ciudad de México     014      09014
#> 1990 0901400010933      09 Ciudad de México     014      09014
#> 1991 0901400010948      09 Ciudad de México     014      09014
#> 1992 0901400010952      09 Ciudad de México     014      09014
#> 1993 0901400010967      09 Ciudad de México     014      09014
#> 1994 0901400010971      09 Ciudad de México     014      09014
#> 1995 0901400010986      09 Ciudad de México     014      09014
#> 1996 0901400010990      09 Ciudad de México     014      09014
#> 1997 0901400011005      09 Ciudad de México     014      09014
#> 1998 090140001101A      09 Ciudad de México     014      09014
#> 1999 0901400011024      09 Ciudad de México     014      09014
#> 2000 0901500010019      09 Ciudad de México     015      09015
#> 2001 0901500010023      09 Ciudad de México     015      09015
#> 2002 0901500010038      09 Ciudad de México     015      09015
#> 2003 0901500010042      09 Ciudad de México     015      09015
#> 2004 0901500010057      09 Ciudad de México     015      09015
#> 2005 0901500010061      09 Ciudad de México     015      09015
#> 2006 0901500010076      09 Ciudad de México     015      09015
#> 2007 0901500010080      09 Ciudad de México     015      09015
#> 2008 0901500010095      09 Ciudad de México     015      09015
#> 2009 0901500010108      09 Ciudad de México     015      09015
#> 2010 0901500010112      09 Ciudad de México     015      09015
#> 2011 0901500010127      09 Ciudad de México     015      09015
#> 2012 0901500010131      09 Ciudad de México     015      09015
#> 2013 0901500010146      09 Ciudad de México     015      09015
#> 2014 0901500010150      09 Ciudad de México     015      09015
#> 2015 0901500010165      09 Ciudad de México     015      09015
#> 2016 090150001017A      09 Ciudad de México     015      09015
#> 2017 0901500010184      09 Ciudad de México     015      09015
#> 2018 0901500010199      09 Ciudad de México     015      09015
#> 2019 0901500010201      09 Ciudad de México     015      09015
#> 2020 0901500010216      09 Ciudad de México     015      09015
#> 2021 0901500010220      09 Ciudad de México     015      09015
#> 2022 0901500010235      09 Ciudad de México     015      09015
#> 2023 090150001024A      09 Ciudad de México     015      09015
#> 2024 0901500010254      09 Ciudad de México     015      09015
#> 2025 0901500010269      09 Ciudad de México     015      09015
#> 2026 0901500010273      09 Ciudad de México     015      09015
#> 2027 0901500010288      09 Ciudad de México     015      09015
#> 2028 0901500010292      09 Ciudad de México     015      09015
#> 2029 0901500010305      09 Ciudad de México     015      09015
#> 2030 090150001031A      09 Ciudad de México     015      09015
#> 2031 0901500010324      09 Ciudad de México     015      09015
#> 2032 0901500010339      09 Ciudad de México     015      09015
#> 2033 0901500010343      09 Ciudad de México     015      09015
#> 2034 0901500010358      09 Ciudad de México     015      09015
#> 2035 0901500010362      09 Ciudad de México     015      09015
#> 2036 0901500010377      09 Ciudad de México     015      09015
#> 2037 0901500010381      09 Ciudad de México     015      09015
#> 2038 0901500010396      09 Ciudad de México     015      09015
#> 2039 0901500010409      09 Ciudad de México     015      09015
#> 2040 0901500010413      09 Ciudad de México     015      09015
#> 2041 0901500010428      09 Ciudad de México     015      09015
#> 2042 0901500010432      09 Ciudad de México     015      09015
#> 2043 0901500010447      09 Ciudad de México     015      09015
#> 2044 0901500010451      09 Ciudad de México     015      09015
#> 2045 0901500010466      09 Ciudad de México     015      09015
#> 2046 0901500010470      09 Ciudad de México     015      09015
#> 2047 0901500010485      09 Ciudad de México     015      09015
#> 2048 090150001049A      09 Ciudad de México     015      09015
#> 2049 0901500010502      09 Ciudad de México     015      09015
#> 2050 0901500010517      09 Ciudad de México     015      09015
#> 2051 0901500010521      09 Ciudad de México     015      09015
#> 2052 0901500010536      09 Ciudad de México     015      09015
#> 2053 0901500010540      09 Ciudad de México     015      09015
#> 2054 0901500010555      09 Ciudad de México     015      09015
#> 2055 090150001056A      09 Ciudad de México     015      09015
#> 2056 0901500010574      09 Ciudad de México     015      09015
#> 2057 0901500010589      09 Ciudad de México     015      09015
#> 2058 0901500010593      09 Ciudad de México     015      09015
#> 2059 0901500010606      09 Ciudad de México     015      09015
#> 2060 0901500010610      09 Ciudad de México     015      09015
#> 2061 0901500010625      09 Ciudad de México     015      09015
#> 2062 090150001063A      09 Ciudad de México     015      09015
#> 2063 0901500010644      09 Ciudad de México     015      09015
#> 2064 0901500010659      09 Ciudad de México     015      09015
#> 2065 0901500010663      09 Ciudad de México     015      09015
#> 2066 0901500010678      09 Ciudad de México     015      09015
#> 2067 0901500010682      09 Ciudad de México     015      09015
#> 2068 0901500010697      09 Ciudad de México     015      09015
#> 2069 090150001070A      09 Ciudad de México     015      09015
#> 2070 0901500010714      09 Ciudad de México     015      09015
#> 2071 0901500010729      09 Ciudad de México     015      09015
#> 2072 0901500010733      09 Ciudad de México     015      09015
#> 2073 0901500010748      09 Ciudad de México     015      09015
#> 2074 0901500010752      09 Ciudad de México     015      09015
#> 2075 0901500010767      09 Ciudad de México     015      09015
#> 2076 0901500010771      09 Ciudad de México     015      09015
#> 2077 0901500010786      09 Ciudad de México     015      09015
#> 2078 0901500010790      09 Ciudad de México     015      09015
#> 2079 0901500010803      09 Ciudad de México     015      09015
#> 2080 0901500010818      09 Ciudad de México     015      09015
#> 2081 0901500010822      09 Ciudad de México     015      09015
#> 2082 0901500010837      09 Ciudad de México     015      09015
#> 2083 0901500010841      09 Ciudad de México     015      09015
#> 2084 0901500010856      09 Ciudad de México     015      09015
#> 2085 0901500010860      09 Ciudad de México     015      09015
#> 2086 0901500010875      09 Ciudad de México     015      09015
#> 2087 090150001088A      09 Ciudad de México     015      09015
#> 2088 0901500010894      09 Ciudad de México     015      09015
#> 2089 0901500010907      09 Ciudad de México     015      09015
#> 2090 0901500010911      09 Ciudad de México     015      09015
#> 2091 0901500010926      09 Ciudad de México     015      09015
#> 2092 0901500010930      09 Ciudad de México     015      09015
#> 2093 0901500010945      09 Ciudad de México     015      09015
#> 2094 090150001095A      09 Ciudad de México     015      09015
#> 2095 0901500010964      09 Ciudad de México     015      09015
#> 2096 0901500010979      09 Ciudad de México     015      09015
#> 2097 0901500010983      09 Ciudad de México     015      09015
#> 2098 0901500010998      09 Ciudad de México     015      09015
#> 2099 0901500011002      09 Ciudad de México     015      09015
#> 2100 0901500011017      09 Ciudad de México     015      09015
#> 2101 0901500011036      09 Ciudad de México     015      09015
#> 2102 0901500011040      09 Ciudad de México     015      09015
#> 2103 0901500011055      09 Ciudad de México     015      09015
#> 2104 090150001106A      09 Ciudad de México     015      09015
#> 2105 0901500011074      09 Ciudad de México     015      09015
#> 2106 0901500011089      09 Ciudad de México     015      09015
#> 2107 0901500011093      09 Ciudad de México     015      09015
#> 2108 0901500011106      09 Ciudad de México     015      09015
#> 2109 0901500011110      09 Ciudad de México     015      09015
#> 2110 0901500011125      09 Ciudad de México     015      09015
#> 2111 090150001113A      09 Ciudad de México     015      09015
#> 2112 0901500011144      09 Ciudad de México     015      09015
#> 2113 0901500011159      09 Ciudad de México     015      09015
#> 2114 0901500011163      09 Ciudad de México     015      09015
#> 2115 0901500011178      09 Ciudad de México     015      09015
#> 2116 0901500011182      09 Ciudad de México     015      09015
#> 2117 0901500011197      09 Ciudad de México     015      09015
#> 2118 090150001120A      09 Ciudad de México     015      09015
#> 2119 0901500011214      09 Ciudad de México     015      09015
#> 2120 0901500011229      09 Ciudad de México     015      09015
#> 2121 0901500011233      09 Ciudad de México     015      09015
#> 2122 0901500011248      09 Ciudad de México     015      09015
#> 2123 0901500011252      09 Ciudad de México     015      09015
#> 2124 0901500011267      09 Ciudad de México     015      09015
#> 2125 0901500011271      09 Ciudad de México     015      09015
#> 2126 0901500011286      09 Ciudad de México     015      09015
#> 2127 0901500011290      09 Ciudad de México     015      09015
#> 2128 0901500011303      09 Ciudad de México     015      09015
#> 2129 0901500011318      09 Ciudad de México     015      09015
#> 2130 0901500011322      09 Ciudad de México     015      09015
#> 2131 0901500011337      09 Ciudad de México     015      09015
#> 2132 0901500011341      09 Ciudad de México     015      09015
#> 2133 0901500011356      09 Ciudad de México     015      09015
#> 2134 0901500011360      09 Ciudad de México     015      09015
#> 2135 0901500011375      09 Ciudad de México     015      09015
#> 2136 090150001138A      09 Ciudad de México     015      09015
#> 2137 0901500011394      09 Ciudad de México     015      09015
#> 2138 0901500011407      09 Ciudad de México     015      09015
#> 2139 0901500011411      09 Ciudad de México     015      09015
#> 2140 0901500011426      09 Ciudad de México     015      09015
#> 2141 0901500011430      09 Ciudad de México     015      09015
#> 2142 0901500011445      09 Ciudad de México     015      09015
#> 2143 090150001145A      09 Ciudad de México     015      09015
#> 2144 0901500011464      09 Ciudad de México     015      09015
#> 2145 0901500011479      09 Ciudad de México     015      09015
#> 2146 0901500011483      09 Ciudad de México     015      09015
#> 2147 0901500011498      09 Ciudad de México     015      09015
#> 2148 0901500011500      09 Ciudad de México     015      09015
#> 2149 0901500011515      09 Ciudad de México     015      09015
#> 2150 090150001152A      09 Ciudad de México     015      09015
#> 2151 0901500011534      09 Ciudad de México     015      09015
#> 2152 0901500011549      09 Ciudad de México     015      09015
#> 2153 0901600010016      09 Ciudad de México     016      09016
#> 2154 0901600010020      09 Ciudad de México     016      09016
#> 2155 0901600010035      09 Ciudad de México     016      09016
#> 2156 090160001004A      09 Ciudad de México     016      09016
#> 2157 0901600010054      09 Ciudad de México     016      09016
#> 2158 0901600010069      09 Ciudad de México     016      09016
#> 2159 0901600010073      09 Ciudad de México     016      09016
#> 2160 0901600010088      09 Ciudad de México     016      09016
#> 2161 0901600010092      09 Ciudad de México     016      09016
#> 2162 0901600010105      09 Ciudad de México     016      09016
#> 2163 090160001011A      09 Ciudad de México     016      09016
#> 2164 0901600010124      09 Ciudad de México     016      09016
#> 2165 0901600010139      09 Ciudad de México     016      09016
#> 2166 0901600010143      09 Ciudad de México     016      09016
#> 2167 0901600010158      09 Ciudad de México     016      09016
#> 2168 0901600010162      09 Ciudad de México     016      09016
#> 2169 0901600010177      09 Ciudad de México     016      09016
#> 2170 0901600010181      09 Ciudad de México     016      09016
#> 2171 0901600010196      09 Ciudad de México     016      09016
#> 2172 0901600010209      09 Ciudad de México     016      09016
#> 2173 0901600010213      09 Ciudad de México     016      09016
#> 2174 0901600010228      09 Ciudad de México     016      09016
#> 2175 0901600010232      09 Ciudad de México     016      09016
#> 2176 0901600010247      09 Ciudad de México     016      09016
#> 2177 0901600010251      09 Ciudad de México     016      09016
#> 2178 0901600010270      09 Ciudad de México     016      09016
#> 2179 0901600010285      09 Ciudad de México     016      09016
#> 2180 090160001029A      09 Ciudad de México     016      09016
#> 2181 0901600010302      09 Ciudad de México     016      09016
#> 2182 0901600010317      09 Ciudad de México     016      09016
#> 2183 0901600010321      09 Ciudad de México     016      09016
#> 2184 0901600010336      09 Ciudad de México     016      09016
#> 2185 0901600010340      09 Ciudad de México     016      09016
#> 2186 090160001036A      09 Ciudad de México     016      09016
#> 2187 0901600010374      09 Ciudad de México     016      09016
#> 2188 0901600010389      09 Ciudad de México     016      09016
#> 2189 0901600010393      09 Ciudad de México     016      09016
#> 2190 0901600010410      09 Ciudad de México     016      09016
#> 2191 0901600010425      09 Ciudad de México     016      09016
#> 2192 090160001043A      09 Ciudad de México     016      09016
#> 2193 0901600010444      09 Ciudad de México     016      09016
#> 2194 0901600010459      09 Ciudad de México     016      09016
#> 2195 0901600010463      09 Ciudad de México     016      09016
#> 2196 0901600010478      09 Ciudad de México     016      09016
#> 2197 0901600010482      09 Ciudad de México     016      09016
#> 2198 0901600010497      09 Ciudad de México     016      09016
#> 2199 090160001050A      09 Ciudad de México     016      09016
#> 2200 0901600010514      09 Ciudad de México     016      09016
#> 2201 0901600010529      09 Ciudad de México     016      09016
#> 2202 0901600010533      09 Ciudad de México     016      09016
#> 2203 0901600010548      09 Ciudad de México     016      09016
#> 2204 0901600010552      09 Ciudad de México     016      09016
#> 2205 0901600010571      09 Ciudad de México     016      09016
#> 2206 0901600010586      09 Ciudad de México     016      09016
#> 2207 0901600010590      09 Ciudad de México     016      09016
#> 2208 0901600010603      09 Ciudad de México     016      09016
#> 2209 0901600010618      09 Ciudad de México     016      09016
#> 2210 0901600010622      09 Ciudad de México     016      09016
#> 2211 0901600010637      09 Ciudad de México     016      09016
#> 2212 0901600010641      09 Ciudad de México     016      09016
#> 2213 0901600010656      09 Ciudad de México     016      09016
#> 2214 0901600010660      09 Ciudad de México     016      09016
#> 2215 0901600010675      09 Ciudad de México     016      09016
#> 2216 090160001068A      09 Ciudad de México     016      09016
#> 2217 0901600010694      09 Ciudad de México     016      09016
#> 2218 0901600010707      09 Ciudad de México     016      09016
#> 2219 0901600010711      09 Ciudad de México     016      09016
#> 2220 0901600010730      09 Ciudad de México     016      09016
#> 2221 0901600010745      09 Ciudad de México     016      09016
#> 2222 090160001075A      09 Ciudad de México     016      09016
#> 2223 0901600010764      09 Ciudad de México     016      09016
#> 2224 0901600010779      09 Ciudad de México     016      09016
#> 2225 0901600010783      09 Ciudad de México     016      09016
#> 2226 0901600010798      09 Ciudad de México     016      09016
#> 2227 0901600010800      09 Ciudad de México     016      09016
#> 2228 0901600010815      09 Ciudad de México     016      09016
#> 2229 090160001082A      09 Ciudad de México     016      09016
#> 2230 0901600010834      09 Ciudad de México     016      09016
#> 2231 0901600010849      09 Ciudad de México     016      09016
#> 2232 0901600010853      09 Ciudad de México     016      09016
#> 2233 0901600010868      09 Ciudad de México     016      09016
#> 2234 0901600010872      09 Ciudad de México     016      09016
#> 2235 0901600010887      09 Ciudad de México     016      09016
#> 2236 0901600010891      09 Ciudad de México     016      09016
#> 2237 0901600010904      09 Ciudad de México     016      09016
#> 2238 0901600010919      09 Ciudad de México     016      09016
#> 2239 0901600010923      09 Ciudad de México     016      09016
#> 2240 0901600010942      09 Ciudad de México     016      09016
#> 2241 0901600010957      09 Ciudad de México     016      09016
#> 2242 0901600010961      09 Ciudad de México     016      09016
#> 2243 0901600010976      09 Ciudad de México     016      09016
#> 2244 0901600010980      09 Ciudad de México     016      09016
#> 2245 0901600010995      09 Ciudad de México     016      09016
#> 2246 090160001100A      09 Ciudad de México     016      09016
#> 2247 0901600011014      09 Ciudad de México     016      09016
#> 2248 0901600011029      09 Ciudad de México     016      09016
#> 2249 0901600011033      09 Ciudad de México     016      09016
#> 2250 0901600011048      09 Ciudad de México     016      09016
#> 2251 0901600011052      09 Ciudad de México     016      09016
#> 2252 0901600011067      09 Ciudad de México     016      09016
#> 2253 0901600011071      09 Ciudad de México     016      09016
#> 2254 0901600011086      09 Ciudad de México     016      09016
#> 2255 0901600011090      09 Ciudad de México     016      09016
#> 2256 0901600011103      09 Ciudad de México     016      09016
#> 2257 0901600011118      09 Ciudad de México     016      09016
#> 2258 0901600011122      09 Ciudad de México     016      09016
#> 2259 0901600011137      09 Ciudad de México     016      09016
#> 2260 0901600011141      09 Ciudad de México     016      09016
#> 2261 0901600011156      09 Ciudad de México     016      09016
#> 2262 0901600011160      09 Ciudad de México     016      09016
#> 2263 0901600011175      09 Ciudad de México     016      09016
#> 2264 090160001118A      09 Ciudad de México     016      09016
#> 2265 0901600011194      09 Ciudad de México     016      09016
#> 2266 0901600011207      09 Ciudad de México     016      09016
#> 2267 0901600011211      09 Ciudad de México     016      09016
#> 2268 0901600011226      09 Ciudad de México     016      09016
#> 2269 0901600011230      09 Ciudad de México     016      09016
#> 2270 0901600011245      09 Ciudad de México     016      09016
#> 2271 090160001125A      09 Ciudad de México     016      09016
#> 2272 0901600011264      09 Ciudad de México     016      09016
#> 2273 0901600011279      09 Ciudad de México     016      09016
#> 2274 0901600011283      09 Ciudad de México     016      09016
#> 2275 0901600011298      09 Ciudad de México     016      09016
#> 2276 0901600011300      09 Ciudad de México     016      09016
#> 2277 0901600011315      09 Ciudad de México     016      09016
#> 2278 090160001132A      09 Ciudad de México     016      09016
#> 2279 0901600011334      09 Ciudad de México     016      09016
#> 2280 0901600011349      09 Ciudad de México     016      09016
#> 2281 0901600011353      09 Ciudad de México     016      09016
#> 2282 0901600011368      09 Ciudad de México     016      09016
#> 2283 0901700010013      09 Ciudad de México     017      09017
#> 2284 0901700010028      09 Ciudad de México     017      09017
#> 2285 0901700010032      09 Ciudad de México     017      09017
#> 2286 0901700010047      09 Ciudad de México     017      09017
#> 2287 0901700010051      09 Ciudad de México     017      09017
#> 2288 0901700010066      09 Ciudad de México     017      09017
#> 2289 0901700010070      09 Ciudad de México     017      09017
#> 2290 0901700010085      09 Ciudad de México     017      09017
#> 2291 090170001009A      09 Ciudad de México     017      09017
#> 2292 0901700010102      09 Ciudad de México     017      09017
#> 2293 0901700010117      09 Ciudad de México     017      09017
#> 2294 0901700010121      09 Ciudad de México     017      09017
#> 2295 0901700010136      09 Ciudad de México     017      09017
#> 2296 0901700010140      09 Ciudad de México     017      09017
#> 2297 0901700010155      09 Ciudad de México     017      09017
#> 2298 090170001016A      09 Ciudad de México     017      09017
#> 2299 0901700010174      09 Ciudad de México     017      09017
#> 2300 0901700010189      09 Ciudad de México     017      09017
#> 2301 0901700010193      09 Ciudad de México     017      09017
#> 2302 0901700010206      09 Ciudad de México     017      09017
#> 2303 0901700010210      09 Ciudad de México     017      09017
#> 2304 0901700010225      09 Ciudad de México     017      09017
#> 2305 090170001023A      09 Ciudad de México     017      09017
#> 2306 0901700010244      09 Ciudad de México     017      09017
#> 2307 0901700010259      09 Ciudad de México     017      09017
#> 2308 0901700010263      09 Ciudad de México     017      09017
#> 2309 0901700010278      09 Ciudad de México     017      09017
#> 2310 0901700010282      09 Ciudad de México     017      09017
#> 2311 0901700010297      09 Ciudad de México     017      09017
#> 2312 090170001030A      09 Ciudad de México     017      09017
#> 2313 0901700010314      09 Ciudad de México     017      09017
#> 2314 0901700010329      09 Ciudad de México     017      09017
#> 2315 0901700010333      09 Ciudad de México     017      09017
#> 2316 0901700010348      09 Ciudad de México     017      09017
#> 2317 0901700010352      09 Ciudad de México     017      09017
#> 2318 0901700010367      09 Ciudad de México     017      09017
#> 2319 0901700010371      09 Ciudad de México     017      09017
#> 2320 0901700010386      09 Ciudad de México     017      09017
#> 2321 0901700010390      09 Ciudad de México     017      09017
#> 2322 0901700010403      09 Ciudad de México     017      09017
#> 2323 0901700010418      09 Ciudad de México     017      09017
#> 2324 0901700010422      09 Ciudad de México     017      09017
#> 2325 0901700010437      09 Ciudad de México     017      09017
#> 2326 0901700010441      09 Ciudad de México     017      09017
#> 2327 0901700010456      09 Ciudad de México     017      09017
#> 2328 0901700010460      09 Ciudad de México     017      09017
#> 2329 0901700010475      09 Ciudad de México     017      09017
#> 2330 090170001048A      09 Ciudad de México     017      09017
#> 2331 0901700010494      09 Ciudad de México     017      09017
#> 2332 0901700010507      09 Ciudad de México     017      09017
#> 2333 0901700010511      09 Ciudad de México     017      09017
#> 2334 0901700010526      09 Ciudad de México     017      09017
#> 2335 0901700010530      09 Ciudad de México     017      09017
#> 2336 0901700010545      09 Ciudad de México     017      09017
#> 2337 090170001055A      09 Ciudad de México     017      09017
#> 2338 0901700010564      09 Ciudad de México     017      09017
#> 2339 0901700010579      09 Ciudad de México     017      09017
#> 2340 0901700010583      09 Ciudad de México     017      09017
#> 2341 0901700010598      09 Ciudad de México     017      09017
#> 2342 0901700010600      09 Ciudad de México     017      09017
#> 2343 0901700010615      09 Ciudad de México     017      09017
#> 2344 090170001062A      09 Ciudad de México     017      09017
#> 2345 0901700010634      09 Ciudad de México     017      09017
#> 2346 0901700010649      09 Ciudad de México     017      09017
#> 2347 0901700010653      09 Ciudad de México     017      09017
#> 2348 0901700010668      09 Ciudad de México     017      09017
#> 2349 0901700010672      09 Ciudad de México     017      09017
#> 2350 0901700010687      09 Ciudad de México     017      09017
#> 2351 0901700010691      09 Ciudad de México     017      09017
#> 2352 0901700010704      09 Ciudad de México     017      09017
#> 2353 0901700010719      09 Ciudad de México     017      09017
#> 2354 0901700010723      09 Ciudad de México     017      09017
#> 2355 0901700010738      09 Ciudad de México     017      09017
#> 2356 0901700010742      09 Ciudad de México     017      09017
#> 2357 0901700010757      09 Ciudad de México     017      09017
#> 2358 0901700010761      09 Ciudad de México     017      09017
#> 2359 0901700010776      09 Ciudad de México     017      09017
#> 2360 0901700010780      09 Ciudad de México     017      09017
#> 2361 0901700010795      09 Ciudad de México     017      09017
#> 2362 0901700010808      09 Ciudad de México     017      09017
#> 2363 0901700010812      09 Ciudad de México     017      09017
#> 2364 0901700010827      09 Ciudad de México     017      09017
#> 2365 0901700010831      09 Ciudad de México     017      09017
#> 2366 0901700010846      09 Ciudad de México     017      09017
#> 2367 0901700010865      09 Ciudad de México     017      09017
#> 2368 090170001087A      09 Ciudad de México     017      09017
#> 2369 0901700010884      09 Ciudad de México     017      09017
#> 2370 0901700010899      09 Ciudad de México     017      09017
#> 2371 0901700010901      09 Ciudad de México     017      09017
#> 2372 0901700010916      09 Ciudad de México     017      09017
#> 2373 0901700010920      09 Ciudad de México     017      09017
#> 2374 0901700010935      09 Ciudad de México     017      09017
#> 2375 090170001094A      09 Ciudad de México     017      09017
#> 2376 0901700010954      09 Ciudad de México     017      09017
#> 2377 0901700010969      09 Ciudad de México     017      09017
#> 2378 0901700010973      09 Ciudad de México     017      09017
#> 2379 0901700010988      09 Ciudad de México     017      09017
#> 2380 0901700010992      09 Ciudad de México     017      09017
#> 2381 0901700011007      09 Ciudad de México     017      09017
#> 2382 0901700011011      09 Ciudad de México     017      09017
#> 2383 0901700011026      09 Ciudad de México     017      09017
#> 2384 0901700011030      09 Ciudad de México     017      09017
#> 2385 0901700011045      09 Ciudad de México     017      09017
#> 2386 090170001105A      09 Ciudad de México     017      09017
#> 2387 0901700011064      09 Ciudad de México     017      09017
#> 2388 0901700011079      09 Ciudad de México     017      09017
#> 2389 0901700011083      09 Ciudad de México     017      09017
#> 2390 0901700011098      09 Ciudad de México     017      09017
#> 2391 0901700011100      09 Ciudad de México     017      09017
#> 2392 0901700011115      09 Ciudad de México     017      09017
#> 2393 090170001112A      09 Ciudad de México     017      09017
#> 2394 0901700011134      09 Ciudad de México     017      09017
#> 2395 0901700011149      09 Ciudad de México     017      09017
#> 2396 0901700011153      09 Ciudad de México     017      09017
#> 2397 0901700011168      09 Ciudad de México     017      09017
#> 2398 0901700011172      09 Ciudad de México     017      09017
#> 2399 0901700011187      09 Ciudad de México     017      09017
#> 2400 0901700011191      09 Ciudad de México     017      09017
#> 2401 0901700011204      09 Ciudad de México     017      09017
#> 2402 0901700011219      09 Ciudad de México     017      09017
#> 2403 0901700011223      09 Ciudad de México     017      09017
#> 2404 0901700011238      09 Ciudad de México     017      09017
#> 2405 0901700011242      09 Ciudad de México     017      09017
#> 2406 0901700011257      09 Ciudad de México     017      09017
#> 2407 0901700011261      09 Ciudad de México     017      09017
#> 2408 0901700011276      09 Ciudad de México     017      09017
#> 2409 0901700011280      09 Ciudad de México     017      09017
#> 2410 0901700011295      09 Ciudad de México     017      09017
#> 2411 0901700011308      09 Ciudad de México     017      09017
#> 2412 0901700011312      09 Ciudad de México     017      09017
#> 2413 0901700011327      09 Ciudad de México     017      09017
#> 2414 0901700011331      09 Ciudad de México     017      09017
#> 2415 0901700011346      09 Ciudad de México     017      09017
#> 2416 0901700011350      09 Ciudad de México     017      09017
#> 2417 0901700011365      09 Ciudad de México     017      09017
#> 2418 090170001137A      09 Ciudad de México     017      09017
#> 2419 0901700011384      09 Ciudad de México     017      09017
#> 2420 0901700011399      09 Ciudad de México     017      09017
#> 2421 0901700011401      09 Ciudad de México     017      09017
#> 2422 0901700011416      09 Ciudad de México     017      09017
#> 2423 0901700011420      09 Ciudad de México     017      09017
#> 2424 0901700011435      09 Ciudad de México     017      09017
#> 2425 090170001144A      09 Ciudad de México     017      09017
#> 2426 0901700011454      09 Ciudad de México     017      09017
#> 2427 0901700011469      09 Ciudad de México     017      09017
#> 2428 0901700011473      09 Ciudad de México     017      09017
#> 2429 0901700011488      09 Ciudad de México     017      09017
#> 2430 0901700011492      09 Ciudad de México     017      09017
#> 2431 0901700011505      09 Ciudad de México     017      09017
#> 2432 090170001151A      09 Ciudad de México     017      09017
#> 2433 0901700011524      09 Ciudad de México     017      09017
#>            nombre_municipio pct_pob_arboles pct_pob_banqueta pct_pob_alumbrado
#> 1              Azcapotzalco            2.10            88.66             30.38
#> 2              Azcapotzalco           85.71            57.14             42.86
#> 3              Azcapotzalco           19.61            99.66              0.00
#> 4              Azcapotzalco            0.16            65.07              0.49
#> 5              Azcapotzalco            0.41            24.33              3.64
#> 6              Azcapotzalco           20.07            18.05             12.74
#> 7              Azcapotzalco            1.68            12.79              0.18
#> 8              Azcapotzalco            1.21            47.56              0.08
#> 9              Azcapotzalco            5.30            17.64             17.64
#> 10             Azcapotzalco           60.51            82.38             34.88
#> 11             Azcapotzalco           31.19            42.51             11.94
#> 12             Azcapotzalco          100.00           100.00              0.00
#> 13             Azcapotzalco           16.50            16.52              2.29
#> 14             Azcapotzalco           25.50            45.63              7.00
#> 15             Azcapotzalco           26.84            38.17             24.88
#> 16             Azcapotzalco           40.57            78.68             34.02
#> 17             Azcapotzalco            3.15            16.88              6.37
#> 18             Azcapotzalco           41.07            71.76             28.87
#> 19             Azcapotzalco            9.76             5.98              3.68
#> 20             Azcapotzalco           44.66            24.03             37.96
#> 21             Azcapotzalco           41.01            84.37              3.11
#> 22             Azcapotzalco           33.71            64.15             39.06
#> 23             Azcapotzalco           25.54            42.05             12.93
#> 24             Azcapotzalco           32.39            93.76             45.82
#> 25             Azcapotzalco           45.34            69.31             26.12
#> 26             Azcapotzalco            0.00             0.00              0.00
#> 27             Azcapotzalco            0.00             0.00              5.19
#> 28             Azcapotzalco            0.54             0.54             11.21
#> 29             Azcapotzalco            9.56            23.82              5.01
#> 30             Azcapotzalco           75.55           100.00              8.13
#> 31             Azcapotzalco           90.96           100.00             32.88
#> 32             Azcapotzalco           70.17            95.59              7.45
#> 33             Azcapotzalco           88.77            94.28              9.20
#> 34             Azcapotzalco           78.23           100.00             17.26
#> 35             Azcapotzalco           56.04           100.00              8.14
#> 36             Azcapotzalco           91.38           100.00             50.72
#> 37             Azcapotzalco           48.66            57.76              3.21
#> 38             Azcapotzalco           54.17            73.57             42.88
#> 39             Azcapotzalco           12.55            26.84             14.57
#> 40             Azcapotzalco           44.50            53.22             92.35
#> 41             Azcapotzalco           32.49            44.02             12.94
#> 42             Azcapotzalco           53.11            72.99             38.77
#> 43             Azcapotzalco           22.57            80.40             11.77
#> 44             Azcapotzalco           57.67            93.91             40.91
#> 45             Azcapotzalco           75.62           100.00             24.89
#> 46             Azcapotzalco           87.98            96.32             74.23
#> 47             Azcapotzalco           74.72            91.35             69.03
#> 48             Azcapotzalco           55.26            74.26             21.00
#> 49             Azcapotzalco           69.97            83.20             42.26
#> 50             Azcapotzalco           85.76            89.46             30.61
#> 51             Azcapotzalco           88.23           100.00              4.45
#> 52             Azcapotzalco           73.84            82.08              6.76
#> 53             Azcapotzalco           47.56            51.47             35.66
#> 54             Azcapotzalco           30.10            38.36              3.66
#> 55             Azcapotzalco           32.26            44.42             20.82
#> 56             Azcapotzalco           31.36            70.37              4.26
#> 57             Azcapotzalco           57.99            75.01             24.65
#> 58             Azcapotzalco           93.66           100.00             20.43
#> 59             Azcapotzalco           83.29           100.00             20.54
#> 60             Azcapotzalco           47.60            54.55             19.08
#> 61             Azcapotzalco           84.88            94.66             19.45
#> 62             Azcapotzalco           85.16           100.00             21.19
#> 63             Azcapotzalco           70.68            85.76              0.00
#> 64             Azcapotzalco           30.45            62.55             15.45
#> 65             Azcapotzalco           75.80           100.00             26.75
#> 66             Azcapotzalco           81.27           100.00             60.33
#> 67             Azcapotzalco           39.02            52.44             14.03
#> 68             Azcapotzalco           69.94           100.00              8.62
#> 69             Azcapotzalco           87.98            91.49              3.86
#> 70             Azcapotzalco           60.50            76.25             32.73
#> 71             Azcapotzalco           82.56           100.00             10.05
#> 72             Azcapotzalco           82.65            89.11             41.47
#> 73             Azcapotzalco           96.93            99.81             13.48
#> 74             Azcapotzalco            1.95            22.17              2.19
#> 75             Azcapotzalco           21.24             9.69             13.03
#> 76             Azcapotzalco              NA               NA                NA
#> 77             Azcapotzalco              NA               NA                NA
#> 78             Azcapotzalco              NA               NA                NA
#> 79             Azcapotzalco            5.15             5.15              5.15
#> 80             Azcapotzalco            0.00            46.15              0.00
#> 81             Azcapotzalco              NA               NA                NA
#> 82             Azcapotzalco           50.07           100.00             13.73
#> 83             Azcapotzalco            0.00           100.00              0.41
#> 84             Azcapotzalco           59.17           100.00             59.17
#> 85             Azcapotzalco            0.00            57.24              0.00
#> 86             Azcapotzalco           41.11            24.77             14.98
#> 87             Azcapotzalco            9.70             0.00              0.00
#> 88             Azcapotzalco           49.66            65.51             29.95
#> 89             Azcapotzalco           10.53            14.46             11.43
#> 90             Azcapotzalco            0.00             0.00              1.80
#> 91             Azcapotzalco           61.79            97.39              5.21
#> 92             Azcapotzalco            0.00            15.07             15.07
#> 93             Azcapotzalco          100.00           100.00              0.00
#> 94             Azcapotzalco            0.86             0.86              0.00
#> 95             Azcapotzalco            0.19             0.19             17.57
#> 96             Azcapotzalco          100.00           100.00            100.00
#> 97             Azcapotzalco            0.00           100.00              0.00
#> 98             Azcapotzalco              NA               NA                NA
#> 99             Azcapotzalco              NA               NA                NA
#> 100            Azcapotzalco           70.25           100.00              0.19
#> 101            Azcapotzalco           55.00            60.50             60.50
#> 102            Azcapotzalco              NA               NA                NA
#> 103            Azcapotzalco              NA               NA                NA
#> 104                Coyoacán           67.25           100.00             79.15
#> 105                Coyoacán           97.26           100.00             78.65
#> 106                Coyoacán           90.48            90.48             20.17
#> 107                Coyoacán           89.49            93.86             57.04
#> 108                Coyoacán           21.59            42.59             38.25
#> 109                Coyoacán           23.26            27.42             22.75
#> 110                Coyoacán           59.50            72.25             69.77
#> 111                Coyoacán           68.39           100.00             40.40
#> 112                Coyoacán           36.45           100.00             20.90
#> 113                Coyoacán           18.05            75.09             10.47
#> 114                Coyoacán           23.41             9.42             26.09
#> 115                Coyoacán           24.85            44.76             40.65
#> 116                Coyoacán           27.96            37.86             24.87
#> 117                Coyoacán           36.56            76.65             28.71
#> 118                Coyoacán           34.85            44.80             16.49
#> 119                Coyoacán           74.94            83.79             34.89
#> 120                Coyoacán           91.26           100.00              8.92
#> 121                Coyoacán           77.20           100.00             38.94
#> 122                Coyoacán           46.57            94.30             28.14
#> 123                Coyoacán           95.08            96.87             10.99
#> 124                Coyoacán           96.59            53.41              1.48
#> 125                Coyoacán            3.98             3.98              0.48
#> 126                Coyoacán           30.28            57.89             27.61
#> 127                Coyoacán              NA               NA                NA
#> 128                Coyoacán          100.00            94.30             60.19
#> 129                Coyoacán           92.67            82.69             34.86
#> 130                Coyoacán            7.55             8.81              4.50
#> 131                Coyoacán           14.37            13.65             15.28
#> 132                Coyoacán           48.68            80.13             54.12
#> 133                Coyoacán           83.62           100.00              0.28
#> 134                Coyoacán           10.70             9.44              0.00
#> 135                Coyoacán           66.23            71.01             19.54
#> 136                Coyoacán            0.00             0.00              8.27
#> 137                Coyoacán            2.18            33.25              2.96
#> 138                Coyoacán              NA               NA                NA
#> 139                Coyoacán            3.60           100.00            100.00
#> 140                Coyoacán              NA               NA                NA
#> 141                Coyoacán          100.00           100.00            100.00
#> 142                Coyoacán           13.42            34.78             25.52
#> 143                Coyoacán           49.34            64.51             39.98
#> 144                Coyoacán           31.70            56.68             29.79
#> 145                Coyoacán            0.00             0.00              3.98
#> 146                Coyoacán            1.08             4.69              1.01
#> 147                Coyoacán           69.04           100.00             24.80
#> 148                Coyoacán            0.00            44.97              7.88
#> 149                Coyoacán           37.85            57.19              2.92
#> 150                Coyoacán           59.19            89.85             10.24
#> 151                Coyoacán           31.13            99.03             15.53
#> 152                Coyoacán           57.97            96.56              7.19
#> 153                Coyoacán            0.00             0.00              0.00
#> 154                Coyoacán           34.18            65.56             55.61
#> 155                Coyoacán           10.84            64.93             30.64
#> 156                Coyoacán            4.82            10.07              5.25
#> 157                Coyoacán           38.36            97.60              3.74
#> 158                Coyoacán            0.00             0.00              3.20
#> 159                Coyoacán           22.51            35.03             34.63
#> 160                Coyoacán           38.55            77.74             62.00
#> 161                Coyoacán            6.36            44.86              2.76
#> 162                Coyoacán           80.68            85.21             53.71
#> 163                Coyoacán           69.96            83.86             66.70
#> 164                Coyoacán           22.34            52.33             17.64
#> 165                Coyoacán            0.00             0.00             10.88
#> 166                Coyoacán            0.00            10.83             24.42
#> 167                Coyoacán           47.94            80.06             38.25
#> 168                Coyoacán           52.84            73.50             11.36
#> 169                Coyoacán           27.92            68.31             29.93
#> 170                Coyoacán            1.49            27.95             10.40
#> 171                Coyoacán            0.00            71.17             45.40
#> 172                Coyoacán           17.33            63.20             20.00
#> 173                Coyoacán           20.78            50.36             19.46
#> 174                Coyoacán           46.56            79.32             11.40
#> 175                Coyoacán           98.65            94.30             43.53
#> 176                Coyoacán           86.46            98.18             27.08
#> 177                Coyoacán           61.23            80.36             38.93
#> 178                Coyoacán           64.78           100.00             57.41
#> 179                Coyoacán           10.31            50.15              9.76
#> 180                Coyoacán           43.07            86.44             64.27
#> 181                Coyoacán           84.28           100.00             57.76
#> 182                Coyoacán           94.45           100.00             91.82
#> 183                Coyoacán            8.77           100.00            100.00
#> 184                Coyoacán           22.36            39.12              0.00
#> 185                Coyoacán            2.98            38.78             41.48
#> 186                Coyoacán           70.07            95.95             16.24
#> 187                Coyoacán           69.16            93.45             59.91
#> 188                Coyoacán           81.30            96.61             47.83
#> 189                Coyoacán           43.90            89.73             44.73
#> 190                Coyoacán           46.33            58.86             47.68
#> 191                Coyoacán           42.40            42.40             50.39
#> 192                Coyoacán            0.00            27.31              7.64
#> 193                Coyoacán           60.38           100.00             40.72
#> 194                Coyoacán           90.35           100.00             49.94
#> 195                Coyoacán           74.31           100.00             15.85
#> 196                Coyoacán           11.06            76.17             27.37
#> 197                Coyoacán            9.36            24.20              9.79
#> 198                Coyoacán            2.03            10.85              1.45
#> 199                Coyoacán            6.30            12.41              0.00
#> 200                Coyoacán            5.95            31.72             11.58
#> 201                Coyoacán           30.04            59.41             19.76
#> 202                Coyoacán           70.35            91.18             11.29
#> 203                Coyoacán           32.58            96.03             20.76
#> 204                Coyoacán            4.00            29.19              3.95
#> 205                Coyoacán           45.16            55.77              4.78
#> 206                Coyoacán           19.24            30.61             52.04
#> 207                Coyoacán            6.07            34.42             44.24
#> 208                Coyoacán            0.04            12.14             15.38
#> 209                Coyoacán           65.43            55.72             79.67
#> 210                Coyoacán           44.17             8.62             68.06
#> 211                Coyoacán           39.99            64.54             17.40
#> 212                Coyoacán           56.58            16.67             25.75
#> 213                Coyoacán            0.00             0.00             28.59
#> 214                Coyoacán           16.87            26.93             32.12
#> 215                Coyoacán           69.26            53.89             57.54
#> 216                Coyoacán            0.00             0.00              0.00
#> 217                Coyoacán           44.76             0.00              0.00
#> 218                Coyoacán            0.00            62.38             25.92
#> 219                Coyoacán            7.42            82.79             41.10
#> 220                Coyoacán            0.03             0.03             31.47
#> 221                Coyoacán            0.00             0.00             68.00
#> 222                Coyoacán            0.00             0.37             70.06
#> 223                Coyoacán           15.53            15.53             19.80
#> 224                Coyoacán           17.05            25.76             10.68
#> 225                Coyoacán           54.74            90.09             49.84
#> 226                Coyoacán            4.35            63.09              4.59
#> 227                Coyoacán            0.00            19.82             19.82
#> 228                Coyoacán              NA               NA                NA
#> 229                Coyoacán            0.00            99.20              8.07
#> 230                Coyoacán            0.00            76.01             13.87
#> 231                Coyoacán            0.00            62.07              0.00
#> 232                Coyoacán           39.07            64.93              9.62
#> 233                Coyoacán           20.60             0.00             46.64
#> 234                Coyoacán            0.00            96.91              3.18
#> 235                Coyoacán          100.00             0.00              0.00
#> 236                Coyoacán              NA               NA                NA
#> 237                Coyoacán          100.00           100.00            100.00
#> 238                Coyoacán            0.00             0.00            100.00
#> 239                Coyoacán          100.00           100.00            100.00
#> 240                Coyoacán          100.00           100.00            100.00
#> 241                Coyoacán            0.00           100.00             92.06
#> 242                Coyoacán           60.30           100.00             43.79
#> 243                Coyoacán              NA               NA                NA
#> 244                Coyoacán           73.57           100.00            100.00
#> 245                Coyoacán           47.71           100.00             56.21
#> 246                Coyoacán            0.00           100.00             80.62
#> 247                Coyoacán           25.15            90.35             56.97
#> 248                Coyoacán           33.64            52.77             10.51
#> 249                Coyoacán            0.00           100.00              0.00
#> 250                Coyoacán            0.00           100.00              0.00
#> 251                Coyoacán           35.90           100.00             24.26
#> 252                Coyoacán           77.48           100.00             31.33
#> 253                Coyoacán              NA               NA                NA
#> 254                Coyoacán           22.34           100.00             66.84
#> 255                Coyoacán           24.84            64.51             78.71
#> 256                Coyoacán            2.34            57.02             45.32
#> 257                Coyoacán          100.00            39.47             60.53
#> 258                Coyoacán            0.00            85.03             85.03
#> 259                Coyoacán            0.00           100.00            100.00
#> 260   Cuajimalpa de Morelos           37.60            70.08             42.87
#> 261   Cuajimalpa de Morelos           24.83            42.57              1.80
#> 262   Cuajimalpa de Morelos           25.30            79.43             66.69
#> 263   Cuajimalpa de Morelos           37.70            60.27             33.49
#> 264   Cuajimalpa de Morelos            0.00             1.16             13.61
#> 265   Cuajimalpa de Morelos            2.31            10.75             38.89
#> 266   Cuajimalpa de Morelos            0.00             1.90              8.78
#> 267   Cuajimalpa de Morelos            8.90            14.29             34.37
#> 268   Cuajimalpa de Morelos            0.00             1.65              2.76
#> 269   Cuajimalpa de Morelos            5.11            68.07              9.56
#> 270   Cuajimalpa de Morelos            8.99            20.81              8.51
#> 271   Cuajimalpa de Morelos           32.48            21.92             22.55
#> 272   Cuajimalpa de Morelos            0.00             0.00              1.23
#> 273   Cuajimalpa de Morelos            4.17             7.14             13.44
#> 274   Cuajimalpa de Morelos            1.35             0.00             20.28
#> 275   Cuajimalpa de Morelos            6.87             3.60             14.68
#> 276   Cuajimalpa de Morelos            4.05             0.00             10.88
#> 277   Cuajimalpa de Morelos           44.52            71.35             34.53
#> 278   Cuajimalpa de Morelos            2.85             9.79             15.87
#> 279   Cuajimalpa de Morelos            0.00            24.79             14.81
#> 280   Cuajimalpa de Morelos           16.77             0.00             22.92
#> 281   Cuajimalpa de Morelos           14.22            34.49             32.88
#> 282   Cuajimalpa de Morelos            7.51            13.77             60.97
#> 283   Cuajimalpa de Morelos            0.02            28.36             83.80
#> 284   Cuajimalpa de Morelos            0.22             2.39             10.55
#> 285   Cuajimalpa de Morelos            2.84             0.00             42.07
#> 286   Cuajimalpa de Morelos           45.07            57.95             35.81
#> 287   Cuajimalpa de Morelos           14.72            32.88             42.22
#> 288   Cuajimalpa de Morelos            0.00             0.00              7.51
#> 289   Cuajimalpa de Morelos           15.49             2.42             30.72
#> 290   Cuajimalpa de Morelos            0.64             0.00              2.05
#> 291       Gustavo A. Madero           53.27            79.56              7.47
#> 292       Gustavo A. Madero           13.67            60.63              8.26
#> 293       Gustavo A. Madero            3.57             8.75              5.36
#> 294       Gustavo A. Madero           57.69            64.46             13.96
#> 295       Gustavo A. Madero           52.92            96.38              5.90
#> 296       Gustavo A. Madero           26.72            50.97             11.05
#> 297       Gustavo A. Madero           68.70           100.00              0.00
#> 298       Gustavo A. Madero           40.84            56.53             16.79
#> 299       Gustavo A. Madero            0.00             0.00              0.00
#> 300       Gustavo A. Madero            0.00             5.87              4.19
#> 301       Gustavo A. Madero           17.83            83.56              1.92
#> 302       Gustavo A. Madero           44.13            78.13              0.00
#> 303       Gustavo A. Madero           28.85            59.42             12.57
#> 304       Gustavo A. Madero            0.00            25.91              0.00
#> 305       Gustavo A. Madero           28.41            87.44             14.78
#> 306       Gustavo A. Madero            0.00             8.47              8.63
#> 307       Gustavo A. Madero            0.00            17.60              4.12
#> 308       Gustavo A. Madero            0.00            32.52             26.70
#> 309       Gustavo A. Madero            0.00             0.00            100.00
#> 310       Gustavo A. Madero           85.71           100.00             85.71
#> 311       Gustavo A. Madero              NA               NA                NA
#> 312       Gustavo A. Madero            0.00             0.00              0.00
#> 313       Gustavo A. Madero           18.49            53.69              5.53
#> 314       Gustavo A. Madero            0.00            10.31              6.16
#> 315       Gustavo A. Madero            4.58             4.86             21.30
#> 316       Gustavo A. Madero            0.00             0.00             17.92
#> 317       Gustavo A. Madero           58.46            92.11              9.00
#> 318       Gustavo A. Madero           83.09           100.00              0.00
#> 319       Gustavo A. Madero           31.06            48.93              0.99
#> 320       Gustavo A. Madero           71.35           100.00              4.24
#> 321       Gustavo A. Madero           39.88            92.96              4.47
#> 322       Gustavo A. Madero           21.69            31.29             29.85
#> 323       Gustavo A. Madero           66.07           100.00             23.52
#> 324       Gustavo A. Madero           70.73            99.51              6.35
#> 325       Gustavo A. Madero           48.71           100.00              5.99
#> 326       Gustavo A. Madero           59.44            99.90             12.10
#> 327       Gustavo A. Madero           79.05            98.55              5.25
#> 328       Gustavo A. Madero          100.00           100.00             92.92
#> 329       Gustavo A. Madero           60.00           100.00             60.00
#> 330       Gustavo A. Madero          100.00           100.00            100.00
#> 331       Gustavo A. Madero          100.00           100.00            100.00
#> 332       Gustavo A. Madero           99.68            99.68             99.68
#> 333       Gustavo A. Madero           42.41            76.28              9.89
#> 334       Gustavo A. Madero           50.64            86.69             14.84
#> 335       Gustavo A. Madero           23.74            68.48             48.44
#> 336       Gustavo A. Madero            1.21            15.97             10.76
#> 337       Gustavo A. Madero           69.45            84.40             71.37
#> 338       Gustavo A. Madero              NA               NA                NA
#> 339       Gustavo A. Madero          100.00           100.00            100.00
#> 340       Gustavo A. Madero           56.38            66.69              0.00
#> 341       Gustavo A. Madero            1.99             8.65             55.15
#> 342       Gustavo A. Madero           11.84            23.89             16.90
#> 343       Gustavo A. Madero           50.37            99.68              0.00
#> 344       Gustavo A. Madero              NA               NA                NA
#> 345       Gustavo A. Madero           69.98           100.00             34.08
#> 346       Gustavo A. Madero           79.08           100.00              4.86
#> 347       Gustavo A. Madero           76.64           100.00             70.69
#> 348       Gustavo A. Madero            0.00             0.00             85.71
#> 349       Gustavo A. Madero           48.58            54.19              3.69
#> 350       Gustavo A. Madero           68.55            94.21             85.06
#> 351       Gustavo A. Madero           48.45            92.99             50.21
#> 352       Gustavo A. Madero           72.53            94.36             47.01
#> 353       Gustavo A. Madero           10.10             0.00             12.65
#> 354       Gustavo A. Madero           17.36            41.41             27.00
#> 355       Gustavo A. Madero           35.72            67.39              6.89
#> 356       Gustavo A. Madero           81.80            90.24              1.36
#> 357       Gustavo A. Madero           58.28           100.00             12.87
#> 358       Gustavo A. Madero           24.65           100.00              3.28
#> 359       Gustavo A. Madero           34.12            97.09             15.59
#> 360       Gustavo A. Madero              NA               NA                NA
#> 361       Gustavo A. Madero          100.00           100.00             23.63
#> 362       Gustavo A. Madero              NA               NA                NA
#> 363       Gustavo A. Madero              NA               NA                NA
#> 364       Gustavo A. Madero              NA               NA                NA
#> 365       Gustavo A. Madero           44.15            54.27              4.03
#> 366       Gustavo A. Madero           40.18            59.08             10.25
#> 367       Gustavo A. Madero           57.55           100.00              8.20
#> 368       Gustavo A. Madero           86.85           100.00             97.03
#> 369       Gustavo A. Madero           93.49           100.00             61.68
#> 370       Gustavo A. Madero           55.60            76.95             17.43
#> 371       Gustavo A. Madero           23.01            66.86              9.56
#> 372       Gustavo A. Madero           73.94            41.07             22.39
#> 373       Gustavo A. Madero           56.58            80.98              9.06
#> 374       Gustavo A. Madero           70.58           100.00             36.17
#> 375       Gustavo A. Madero           82.30           100.00             98.42
#> 376       Gustavo A. Madero           51.13           100.00             83.99
#> 377       Gustavo A. Madero           48.65           100.00             19.40
#> 378       Gustavo A. Madero              NA               NA                NA
#> 379       Gustavo A. Madero              NA               NA                NA
#> 380       Gustavo A. Madero           88.63           100.00             33.84
#> 381       Gustavo A. Madero           63.95            94.08              0.00
#> 382       Gustavo A. Madero           90.35           100.00             19.79
#> 383       Gustavo A. Madero           91.00           100.00             59.38
#> 384       Gustavo A. Madero           40.97            93.01             17.77
#> 385       Gustavo A. Madero           37.18            79.84             19.82
#> 386       Gustavo A. Madero           51.05            81.53             33.26
#> 387       Gustavo A. Madero           37.55            55.85             52.15
#> 388       Gustavo A. Madero           11.84            15.05             42.33
#> 389       Gustavo A. Madero           64.26            88.21              2.98
#> 390       Gustavo A. Madero           67.62           100.00              9.61
#> 391       Gustavo A. Madero           80.42           100.00             83.50
#> 392       Gustavo A. Madero           48.60            98.63             98.63
#> 393       Gustavo A. Madero           69.99           100.00              8.69
#> 394       Gustavo A. Madero           74.50            94.08             27.48
#> 395       Gustavo A. Madero           84.80           100.00             91.05
#> 396       Gustavo A. Madero           91.80           100.00             91.80
#> 397       Gustavo A. Madero            0.00            91.59             91.59
#> 398       Gustavo A. Madero           58.35           100.00              9.82
#> 399       Gustavo A. Madero           69.75            92.73             76.72
#> 400       Gustavo A. Madero           27.57            79.90             29.11
#> 401       Gustavo A. Madero           43.91            91.73             18.20
#> 402       Gustavo A. Madero           60.32            80.03             19.19
#> 403       Gustavo A. Madero           20.57           100.00             20.84
#> 404       Gustavo A. Madero            0.00           100.00             80.60
#> 405       Gustavo A. Madero           58.41            89.25              9.68
#> 406       Gustavo A. Madero           65.88           100.00             53.14
#> 407       Gustavo A. Madero           31.16            96.82             46.31
#> 408       Gustavo A. Madero           42.28           100.00            100.00
#> 409       Gustavo A. Madero           39.52            75.10              3.08
#> 410       Gustavo A. Madero           39.93            84.60             15.86
#> 411       Gustavo A. Madero           18.18            46.29             23.68
#> 412       Gustavo A. Madero           61.50            40.77             15.04
#> 413       Gustavo A. Madero           47.54           100.00             15.86
#> 414       Gustavo A. Madero           45.89            88.39             13.48
#> 415       Gustavo A. Madero           75.19            86.58             68.77
#> 416       Gustavo A. Madero           52.69           100.00             65.48
#> 417       Gustavo A. Madero           49.09            91.95             47.06
#> 418       Gustavo A. Madero          100.00           100.00            100.00
#> 419       Gustavo A. Madero           61.76           100.00              0.00
#> 420       Gustavo A. Madero           62.66           100.00              7.54
#> 421       Gustavo A. Madero           12.46           100.00              0.00
#> 422       Gustavo A. Madero           43.39            99.38              3.95
#> 423       Gustavo A. Madero           61.81            98.22             47.79
#> 424       Gustavo A. Madero           47.15            96.72             78.83
#> 425       Gustavo A. Madero           57.49            97.30              5.00
#> 426       Gustavo A. Madero           50.65           100.00             26.04
#> 427       Gustavo A. Madero           76.82            93.39              8.31
#> 428       Gustavo A. Madero           54.45           100.00             30.79
#> 429       Gustavo A. Madero           65.47           100.00             15.39
#> 430       Gustavo A. Madero           41.02           100.00             12.16
#> 431       Gustavo A. Madero           74.83           100.00             78.28
#> 432       Gustavo A. Madero           94.03            99.69             94.03
#> 433       Gustavo A. Madero           22.64            69.52              3.49
#> 434       Gustavo A. Madero           14.29            14.29             14.29
#> 435       Gustavo A. Madero           99.78           100.00              0.22
#> 436       Gustavo A. Madero           53.75           100.00              0.00
#> 437       Gustavo A. Madero           40.80            82.75              7.81
#> 438       Gustavo A. Madero           42.52           100.00             79.64
#> 439       Gustavo A. Madero           20.99           100.00             12.56
#> 440       Gustavo A. Madero           25.11            93.54              6.26
#> 441       Gustavo A. Madero           66.45            96.52              0.00
#> 442       Gustavo A. Madero           70.23            99.30             40.49
#> 443       Gustavo A. Madero           30.41            78.30             24.86
#> 444       Gustavo A. Madero           46.17            98.25             58.58
#> 445       Gustavo A. Madero           46.76            95.17             27.83
#> 446       Gustavo A. Madero           59.63            98.87             12.22
#> 447       Gustavo A. Madero           49.34           100.00             14.42
#> 448       Gustavo A. Madero           88.61           100.00             52.76
#> 449       Gustavo A. Madero           95.93           100.00             67.30
#> 450       Gustavo A. Madero           97.15            99.97             64.13
#> 451       Gustavo A. Madero           90.23           100.00              8.48
#> 452       Gustavo A. Madero           87.63           100.00             25.49
#> 453       Gustavo A. Madero           84.77           100.00             28.57
#> 454       Gustavo A. Madero           74.56           100.00             15.25
#> 455       Gustavo A. Madero           72.81           100.00             19.35
#> 456       Gustavo A. Madero           77.38            92.70             26.83
#> 457       Gustavo A. Madero           57.75           100.00             14.29
#> 458       Gustavo A. Madero           90.06           100.00             10.02
#> 459       Gustavo A. Madero           89.10           100.00             16.16
#> 460       Gustavo A. Madero           17.46           100.00              4.20
#> 461       Gustavo A. Madero           29.42           100.00              4.11
#> 462       Gustavo A. Madero          100.00           100.00            100.00
#> 463       Gustavo A. Madero           34.82            92.86              6.99
#> 464       Gustavo A. Madero           29.05            60.90             28.03
#> 465       Gustavo A. Madero           54.10            99.81             85.76
#> 466       Gustavo A. Madero           62.38            99.91             73.46
#> 467       Gustavo A. Madero           62.89            84.71             30.56
#> 468       Gustavo A. Madero           79.75            91.44             21.69
#> 469       Gustavo A. Madero           18.06            40.24              9.98
#> 470       Gustavo A. Madero           20.17            64.10              6.33
#> 471       Gustavo A. Madero           77.00           100.00             14.90
#> 472       Gustavo A. Madero           31.75            92.08              3.41
#> 473       Gustavo A. Madero           64.03           100.00             15.78
#> 474       Gustavo A. Madero           97.84           100.00             10.28
#> 475       Gustavo A. Madero           72.13           100.00              8.45
#> 476       Gustavo A. Madero           81.07            99.31              5.47
#> 477       Gustavo A. Madero           46.63            95.94              6.89
#> 478       Gustavo A. Madero           34.40           100.00             28.50
#> 479       Gustavo A. Madero            0.00             7.29              7.29
#> 480       Gustavo A. Madero           23.03            56.36              0.00
#> 481       Gustavo A. Madero           26.14            35.73             16.58
#> 482       Gustavo A. Madero           24.16            95.34             16.30
#> 483       Gustavo A. Madero           49.94            85.80             19.38
#> 484       Gustavo A. Madero           13.61            38.74             38.74
#> 485       Gustavo A. Madero           62.38           100.00             26.49
#> 486       Gustavo A. Madero           68.01           100.00             35.92
#> 487       Gustavo A. Madero           74.81           100.00             10.88
#> 488       Gustavo A. Madero           37.97            96.47              5.68
#> 489       Gustavo A. Madero           59.37           100.00             14.29
#> 490       Gustavo A. Madero           43.41            99.94             21.32
#> 491       Gustavo A. Madero           64.02            85.41             18.06
#> 492       Gustavo A. Madero           54.71            84.73             15.18
#> 493       Gustavo A. Madero           59.90           100.00             15.06
#> 494       Gustavo A. Madero           49.22            87.81             36.28
#> 495       Gustavo A. Madero           68.66            89.73             14.15
#> 496       Gustavo A. Madero           68.77           100.00             16.91
#> 497       Gustavo A. Madero           46.31            91.90              5.30
#> 498       Gustavo A. Madero           67.49            99.94              2.74
#> 499       Gustavo A. Madero           76.07           100.00             10.07
#> 500       Gustavo A. Madero           91.83           100.00             82.92
#> 501       Gustavo A. Madero           88.55           100.00             35.69
#> 502       Gustavo A. Madero           55.04           100.00             29.21
#> 503       Gustavo A. Madero           90.72            98.08             83.87
#> 504       Gustavo A. Madero           77.42            81.50             55.78
#> 505       Gustavo A. Madero           51.88           100.00             87.51
#> 506       Gustavo A. Madero           58.53            58.53             42.25
#> 507       Gustavo A. Madero           47.51            59.35             11.02
#> 508       Gustavo A. Madero           36.37            65.75             16.66
#> 509       Gustavo A. Madero           47.24            55.80             26.09
#> 510       Gustavo A. Madero           30.30            93.81              6.82
#> 511       Gustavo A. Madero           14.35            76.53              6.40
#> 512       Gustavo A. Madero            0.00             0.86             42.54
#> 513       Gustavo A. Madero            1.61            12.33             25.29
#> 514       Gustavo A. Madero           14.18            95.87             23.26
#> 515       Gustavo A. Madero           19.85            84.94              4.37
#> 516       Gustavo A. Madero           19.87             9.86             11.19
#> 517       Gustavo A. Madero            0.00             7.56             17.22
#> 518       Gustavo A. Madero            7.14            23.37              4.02
#> 519       Gustavo A. Madero           21.36            34.35              6.11
#> 520       Gustavo A. Madero            6.65            32.96              0.00
#> 521       Gustavo A. Madero            3.47            19.86              0.00
#> 522       Gustavo A. Madero            3.25            25.35             15.82
#> 523       Gustavo A. Madero           10.30             0.00             38.85
#> 524       Gustavo A. Madero            7.36             0.00             31.19
#> 525       Gustavo A. Madero            0.19             0.00              9.83
#> 526       Gustavo A. Madero            0.00            15.74             23.05
#> 527       Gustavo A. Madero           58.67            99.92              2.82
#> 528       Gustavo A. Madero           29.14            50.48             20.19
#> 529       Gustavo A. Madero            9.80            11.84              9.65
#> 530       Gustavo A. Madero            3.92            29.81             20.76
#> 531       Gustavo A. Madero            5.03            16.36              9.75
#> 532       Gustavo A. Madero            6.01            71.91             50.77
#> 533       Gustavo A. Madero            4.75             9.99              3.35
#> 534       Gustavo A. Madero           12.34            40.56             13.44
#> 535       Gustavo A. Madero            5.90            16.87              3.11
#> 536       Gustavo A. Madero            0.00            19.24             10.85
#> 537       Gustavo A. Madero           82.54            82.26             12.86
#> 538       Gustavo A. Madero           50.67            44.37             20.02
#> 539       Gustavo A. Madero           15.45             3.89             17.55
#> 540       Gustavo A. Madero           17.41            79.30              9.60
#> 541       Gustavo A. Madero            3.05             4.83             12.25
#> 542       Gustavo A. Madero            0.00             0.00              3.81
#> 543       Gustavo A. Madero            0.00            35.86             27.26
#> 544       Gustavo A. Madero           17.20            27.91             13.78
#> 545       Gustavo A. Madero           94.92            84.19             32.68
#> 546       Gustavo A. Madero            2.64             2.64             16.57
#> 547       Gustavo A. Madero            3.60            13.64             14.58
#> 548       Gustavo A. Madero           53.53           100.00              0.00
#> 549       Gustavo A. Madero           31.52            86.05             36.61
#> 550       Gustavo A. Madero            0.22            45.67              8.85
#> 551       Gustavo A. Madero            0.00             0.00              0.00
#> 552       Gustavo A. Madero            4.58            31.75              8.53
#> 553       Gustavo A. Madero            6.49            85.39              3.17
#> 554       Gustavo A. Madero           24.43            45.63              9.80
#> 555       Gustavo A. Madero            3.56            39.57              8.46
#> 556       Gustavo A. Madero           11.74            16.00              8.68
#> 557       Gustavo A. Madero           36.70            57.40             61.38
#> 558       Gustavo A. Madero            2.67            28.97             20.47
#> 559       Gustavo A. Madero            0.00             3.77              0.00
#> 560       Gustavo A. Madero           12.74            27.90              5.34
#> 561       Gustavo A. Madero            0.92            14.93              0.34
#> 562       Gustavo A. Madero            0.00           100.00              0.00
#> 563       Gustavo A. Madero            0.00             0.00             27.58
#> 564       Gustavo A. Madero              NA               NA                NA
#> 565       Gustavo A. Madero           56.82            92.54             19.99
#> 566       Gustavo A. Madero           41.89            94.70              4.76
#> 567       Gustavo A. Madero           27.28            47.18             23.08
#> 568       Gustavo A. Madero           45.83           100.00             23.49
#> 569       Gustavo A. Madero            0.00           100.00              0.00
#> 570       Gustavo A. Madero              NA               NA                NA
#> 571       Gustavo A. Madero              NA               NA                NA
#> 572       Gustavo A. Madero            0.00            26.99             21.53
#> 573       Gustavo A. Madero            0.00            12.25             15.18
#> 574       Gustavo A. Madero           11.04            16.68             36.12
#> 575       Gustavo A. Madero            7.01            17.94              7.22
#> 576       Gustavo A. Madero           23.14            63.08             20.93
#> 577       Gustavo A. Madero           35.81            76.78             20.06
#> 578       Gustavo A. Madero           59.73            65.10              0.00
#> 579       Gustavo A. Madero            3.77            86.40             26.48
#> 580       Gustavo A. Madero           73.21            84.04             16.33
#> 581       Gustavo A. Madero            0.00             3.54              0.00
#> 582       Gustavo A. Madero            1.61            17.11              0.00
#> 583       Gustavo A. Madero            0.00            17.35              8.05
#> 584       Gustavo A. Madero              NA               NA                NA
#> 585       Gustavo A. Madero           79.59            96.95             28.94
#> 586       Gustavo A. Madero            0.00            19.39             80.61
#> 587       Gustavo A. Madero            0.17            21.30             21.35
#> 588       Gustavo A. Madero           33.47            55.04             33.47
#> 589       Gustavo A. Madero           88.73            88.73             62.17
#> 590       Gustavo A. Madero           53.79           100.00             26.34
#> 591       Gustavo A. Madero            0.00             0.00              0.00
#> 592       Gustavo A. Madero            0.00            19.88             17.10
#> 593       Gustavo A. Madero            0.00             0.00             11.30
#> 594       Gustavo A. Madero            0.00             6.33              0.00
#> 595       Gustavo A. Madero            1.53             1.07              1.62
#> 596               Iztacalco           37.46            55.96             44.31
#> 597               Iztacalco           32.86            32.86             32.86
#> 598               Iztacalco           14.09            43.64             26.30
#> 599               Iztacalco           16.07            54.55             22.41
#> 600               Iztacalco            9.46            46.25             16.55
#> 601               Iztacalco           41.91            41.91             14.52
#> 602               Iztacalco            2.95             2.95              2.95
#> 603               Iztacalco            0.00             0.00              0.00
#> 604               Iztacalco           14.86            55.95             24.25
#> 605               Iztacalco            6.29            51.46             13.35
#> 606               Iztacalco           23.66            65.45             28.79
#> 607               Iztacalco              NA               NA                NA
#> 608               Iztacalco              NA               NA                NA
#> 609               Iztacalco           42.18            79.54             20.14
#> 610               Iztacalco           81.93           100.00             31.53
#> 611               Iztacalco           32.89            93.50             55.55
#> 612               Iztacalco           48.47            87.41             19.04
#> 613               Iztacalco           18.26            39.82              9.63
#> 614               Iztacalco           17.63            39.87             50.60
#> 615               Iztacalco           88.15           100.00             95.92
#> 616               Iztacalco           91.87           100.00            100.00
#> 617               Iztacalco           68.03           100.00             58.46
#> 618               Iztacalco           10.04            14.80              0.00
#> 619               Iztacalco           31.77            52.50              3.83
#> 620               Iztacalco           21.84            94.91             73.09
#> 621               Iztacalco            0.00           100.00             32.76
#> 622               Iztacalco           34.64            37.12              7.80
#> 623               Iztacalco           35.19            47.77             15.60
#> 624               Iztacalco           21.80            61.26             29.70
#> 625               Iztacalco           76.39           100.00             29.89
#> 626               Iztacalco           55.09            80.69             33.43
#> 627               Iztacalco           80.81            83.49             15.91
#> 628               Iztacalco           46.26            70.18             29.61
#> 629               Iztacalco           76.86           100.00             68.81
#> 630               Iztacalco           66.99            80.26             57.46
#> 631               Iztacalco            1.35             8.56             10.52
#> 632               Iztacalco            9.84            29.75             33.45
#> 633               Iztacalco            5.36           100.00             14.00
#> 634               Iztacalco            0.00           100.00              0.00
#> 635               Iztacalco           25.36           100.00             15.39
#> 636               Iztacalco           19.59            94.06              0.00
#> 637               Iztacalco          100.00           100.00            100.00
#> 638               Iztacalco           27.47           100.00             14.38
#> 639               Iztacalco            6.93            64.26             85.53
#> 640               Iztacalco           16.39           100.00             13.95
#> 641               Iztacalco           41.68            96.02             32.63
#> 642               Iztacalco           76.18           100.00             29.32
#> 643               Iztacalco           64.80           100.00             35.23
#> 644               Iztacalco           58.39            87.57              4.59
#> 645               Iztacalco           91.88            95.29             26.14
#> 646               Iztacalco           73.23            97.42             35.71
#> 647               Iztacalco            0.98            16.91              6.86
#> 648               Iztacalco            0.00             0.00             33.56
#> 649               Iztacalco           36.49            51.55             57.90
#> 650               Iztacalco           75.44            90.99              5.84
#> 651               Iztacalco           63.07            81.13             36.61
#> 652               Iztacalco           30.55            69.50             84.11
#> 653               Iztacalco            6.98           100.00             26.12
#> 654               Iztacalco           27.97            95.16             25.43
#> 655               Iztacalco           20.99            75.43             22.83
#> 656               Iztacalco           13.27            39.43             11.88
#> 657               Iztacalco           11.26           100.00             11.96
#> 658               Iztacalco           23.72           100.00             12.87
#> 659               Iztacalco            0.00            98.91             16.32
#> 660               Iztacalco            0.00            80.48             19.42
#> 661               Iztacalco            0.40           100.00             23.30
#> 662               Iztacalco            0.00           100.00             34.44
#> 663               Iztacalco            3.02            73.56             19.83
#> 664               Iztacalco           68.39           100.00             31.39
#> 665               Iztacalco           11.07            39.74             45.98
#> 666               Iztacalco            0.00            49.60             55.79
#> 667               Iztacalco            0.00            21.36              0.00
#> 668               Iztacalco            0.00            15.96             20.62
#> 669               Iztacalco           43.51            43.51             43.51
#> 670               Iztacalco            4.83            81.78             48.16
#> 671               Iztacalco           32.95            82.88             59.31
#> 672               Iztacalco            6.98            58.91             29.03
#> 673               Iztacalco            0.00            55.13             54.62
#> 674               Iztacalco           90.21            83.92             57.99
#> 675               Iztacalco           87.27            79.19             63.88
#> 676               Iztacalco           54.49            55.52             22.45
#> 677               Iztacalco            0.00             0.00              0.00
#> 678               Iztacalco            0.00            90.95             15.38
#> 679               Iztacalco           13.41            54.07             26.81
#> 680               Iztacalco            0.00             0.00              3.73
#> 681               Iztacalco           88.02            58.89             90.46
#> 682               Iztacalco           43.89            92.82             42.79
#> 683               Iztacalco           75.92            90.05             66.10
#> 684               Iztacalco           90.36           100.00             79.67
#> 685               Iztacalco            0.00             0.00             24.08
#> 686               Iztacalco           66.47            69.22             72.82
#> 687               Iztacalco            0.00             4.14              9.99
#> 688               Iztacalco           78.70            69.73             73.65
#> 689               Iztacalco            5.15             6.60             30.79
#> 690               Iztacalco            0.00             0.00              7.57
#> 691               Iztacalco            4.28             1.55             12.22
#> 692               Iztacalco            9.04             0.00             17.20
#> 693               Iztacalco            3.64           100.00             58.09
#> 694               Iztacalco            0.00             0.00             16.96
#> 695               Iztacalco           17.30            76.14              7.91
#> 696               Iztacalco            5.29            24.40             14.73
#> 697               Iztacalco            4.04             4.04              4.04
#> 698               Iztacalco            0.00             1.18              6.23
#> 699               Iztacalco           24.80            58.93             33.01
#> 700               Iztacalco            0.00             7.51             34.71
#> 701               Iztacalco            0.00             0.00              0.00
#> 702               Iztacalco            0.00             0.00              2.49
#> 703               Iztacalco           40.49            40.49             40.49
#> 704               Iztacalco           85.10           100.00             62.53
#> 705               Iztacalco           47.95            28.96             47.95
#> 706              Iztapalapa           31.27            82.14             21.35
#> 707              Iztapalapa            0.00             8.26              0.00
#> 708              Iztapalapa           27.78            44.04             28.33
#> 709              Iztapalapa           31.24            91.11             20.41
#> 710              Iztapalapa           51.53            84.27             71.66
#> 711              Iztapalapa            0.00             0.10              0.10
#> 712              Iztapalapa            0.00            91.61              0.00
#> 713              Iztapalapa           58.68           100.00             11.24
#> 714              Iztapalapa           52.65            90.58             56.89
#> 715              Iztapalapa           27.10           100.00             88.71
#> 716              Iztapalapa           31.52            90.17             73.81
#> 717              Iztapalapa            2.51           100.00             13.71
#> 718              Iztapalapa            0.00            83.85              0.00
#> 719              Iztapalapa           77.58            96.81             55.19
#> 720              Iztapalapa           56.58            80.89             54.02
#> 721              Iztapalapa           45.49            90.06             64.33
#> 722              Iztapalapa           98.98            95.03             67.59
#> 723              Iztapalapa              NA               NA                NA
#> 724              Iztapalapa            0.00            53.75             19.04
#> 725              Iztapalapa            0.00            96.02             15.73
#> 726              Iztapalapa            0.00           100.00              0.00
#> 727              Iztapalapa           79.08           100.00             10.84
#> 728              Iztapalapa              NA               NA                NA
#> 729              Iztapalapa            0.00             0.00              0.00
#> 730              Iztapalapa            0.00             0.00              0.65
#> 731              Iztapalapa           30.87            67.12              4.42
#> 732              Iztapalapa           52.31            69.87             24.25
#> 733              Iztapalapa           10.36            14.44             20.63
#> 734              Iztapalapa           29.03            47.87             21.30
#> 735              Iztapalapa            5.65            18.21              5.37
#> 736              Iztapalapa           11.96            41.01             50.49
#> 737              Iztapalapa            6.87            39.49             23.74
#> 738              Iztapalapa           88.96           100.00              0.00
#> 739              Iztapalapa           84.90           100.00             19.46
#> 740              Iztapalapa           72.27           100.00             13.14
#> 741              Iztapalapa           18.13            41.96             12.95
#> 742              Iztapalapa            3.16            35.13             23.26
#> 743              Iztapalapa           55.88            88.45             11.68
#> 744              Iztapalapa           44.39            48.32              7.41
#> 745              Iztapalapa            7.85            18.58              1.61
#> 746              Iztapalapa           28.04            35.52             14.11
#> 747              Iztapalapa           27.11            45.56             22.95
#> 748              Iztapalapa           38.68            51.99              8.89
#> 749              Iztapalapa           52.32            93.81             11.22
#> 750              Iztapalapa           30.55            86.62             20.98
#> 751              Iztapalapa           69.28            94.95             16.04
#> 752              Iztapalapa            0.00             0.00              0.00
#> 753              Iztapalapa            4.33            39.95             20.20
#> 754              Iztapalapa            0.00            82.10             46.10
#> 755              Iztapalapa           37.29            90.11             75.47
#> 756              Iztapalapa           38.05            61.59              2.15
#> 757              Iztapalapa           41.04            78.18             23.35
#> 758              Iztapalapa           79.88            89.94             37.26
#> 759              Iztapalapa           85.80            93.32             19.62
#> 760              Iztapalapa           42.09            94.29              0.37
#> 761              Iztapalapa           67.17            93.89              6.46
#> 762              Iztapalapa           85.08           100.00             10.90
#> 763              Iztapalapa           63.62           100.00             33.17
#> 764              Iztapalapa           60.11            99.60             50.88
#> 765              Iztapalapa            0.00             2.65              2.98
#> 766              Iztapalapa            0.06             0.06              0.56
#> 767              Iztapalapa            0.24             8.86              7.93
#> 768              Iztapalapa           13.56            60.98             33.66
#> 769              Iztapalapa            0.00            92.15             16.55
#> 770              Iztapalapa           14.09            55.15             13.28
#> 771              Iztapalapa           90.90            88.60             57.58
#> 772              Iztapalapa           61.81            69.84             73.57
#> 773              Iztapalapa           53.96            42.00             48.20
#> 774              Iztapalapa           20.39            64.00             28.98
#> 775              Iztapalapa            2.36            22.77              3.61
#> 776              Iztapalapa           59.30            67.20             12.06
#> 777              Iztapalapa            8.56             0.00             24.76
#> 778              Iztapalapa            8.29             0.00             39.91
#> 779              Iztapalapa          100.00           100.00             92.87
#> 780              Iztapalapa           21.40            31.37             24.24
#> 781              Iztapalapa            9.17            91.44             86.14
#> 782              Iztapalapa           67.33            76.43             13.37
#> 783              Iztapalapa           63.42            82.76             21.81
#> 784              Iztapalapa           49.04           100.00             16.77
#> 785              Iztapalapa            0.00             0.00              6.85
#> 786              Iztapalapa            0.00            10.27             19.24
#> 787              Iztapalapa            0.00            11.30             16.71
#> 788              Iztapalapa           69.27            95.54             51.12
#> 789              Iztapalapa           42.55            74.66              6.78
#> 790              Iztapalapa            9.49            83.82             21.59
#> 791              Iztapalapa            5.31            94.62              8.61
#> 792              Iztapalapa           21.46            95.83             15.18
#> 793              Iztapalapa           37.38            85.97              0.33
#> 794              Iztapalapa           20.25            37.80              0.00
#> 795              Iztapalapa           17.47            51.12              3.44
#> 796              Iztapalapa            4.49             0.00              0.00
#> 797              Iztapalapa           22.86            40.65              7.31
#> 798              Iztapalapa           11.84             5.28             66.16
#> 799              Iztapalapa            8.53             0.00             39.74
#> 800              Iztapalapa           50.14            67.39             58.24
#> 801              Iztapalapa           89.18           100.00              1.66
#> 802              Iztapalapa           83.35           100.00             68.94
#> 803              Iztapalapa           54.99            95.06             20.99
#> 804              Iztapalapa            5.59            67.11             33.86
#> 805              Iztapalapa            2.95            37.88             23.60
#> 806              Iztapalapa           48.41            74.66             13.18
#> 807              Iztapalapa           52.48            84.45             14.41
#> 808              Iztapalapa           58.37            94.39             47.24
#> 809              Iztapalapa           65.19           100.00             57.94
#> 810              Iztapalapa           51.20           100.00             32.94
#> 811              Iztapalapa           36.64            98.17             16.49
#> 812              Iztapalapa           59.73           100.00             24.17
#> 813              Iztapalapa              NA               NA                NA
#> 814              Iztapalapa            0.00            49.18              6.74
#> 815              Iztapalapa           26.33            37.71             20.19
#> 816              Iztapalapa            6.07            11.40             10.44
#> 817              Iztapalapa           50.73            74.91             41.83
#> 818              Iztapalapa           44.31            84.32             27.70
#> 819              Iztapalapa           36.65            51.48              6.91
#> 820              Iztapalapa           85.03           100.00              6.69
#> 821              Iztapalapa           65.85           100.00              0.00
#> 822              Iztapalapa           68.19           100.00             11.01
#> 823              Iztapalapa           75.51           100.00             67.64
#> 824              Iztapalapa           94.49           100.00             25.85
#> 825              Iztapalapa           84.23           100.00             70.74
#> 826              Iztapalapa           33.27            45.31             11.64
#> 827              Iztapalapa           50.56            58.72             27.63
#> 828              Iztapalapa           19.63            88.65             10.55
#> 829              Iztapalapa            2.39             5.57              0.42
#> 830              Iztapalapa              NA               NA                NA
#> 831              Iztapalapa           33.09            58.42             21.03
#> 832              Iztapalapa           17.11            41.46             14.38
#> 833              Iztapalapa           27.28            77.49             11.28
#> 834              Iztapalapa           31.03            58.72             24.47
#> 835              Iztapalapa           38.35            72.02              0.00
#> 836              Iztapalapa           20.13             2.97             12.92
#> 837              Iztapalapa           38.31            41.15             15.14
#> 838              Iztapalapa           27.12            16.46              4.77
#> 839              Iztapalapa            5.02             0.00             13.37
#> 840              Iztapalapa           39.95            81.06             31.52
#> 841              Iztapalapa           14.91            27.12              1.29
#> 842              Iztapalapa           17.38            31.57              1.46
#> 843              Iztapalapa            0.20            24.39              0.00
#> 844              Iztapalapa            4.78            12.56              2.85
#> 845              Iztapalapa           18.73            66.65              6.82
#> 846              Iztapalapa            2.08            52.08              5.22
#> 847              Iztapalapa            7.53            47.13             19.09
#> 848              Iztapalapa            0.00            18.82              1.18
#> 849              Iztapalapa            2.59             3.38              0.83
#> 850              Iztapalapa           16.85           100.00             53.72
#> 851              Iztapalapa            7.25            94.14             25.48
#> 852              Iztapalapa           88.56           100.00             36.49
#> 853              Iztapalapa            3.11            74.38              8.78
#> 854              Iztapalapa            0.00           100.00              0.00
#> 855              Iztapalapa           21.40            77.77              9.27
#> 856              Iztapalapa            0.88            82.00             77.95
#> 857              Iztapalapa           40.11            61.13             42.77
#> 858              Iztapalapa           21.51            34.76             23.37
#> 859              Iztapalapa           24.47            99.68              0.00
#> 860              Iztapalapa           40.08           100.00              0.00
#> 861              Iztapalapa           18.53            87.31              0.00
#> 862              Iztapalapa            0.00            28.29              6.29
#> 863              Iztapalapa           23.94            79.12             18.08
#> 864              Iztapalapa            0.00             0.00              0.00
#> 865              Iztapalapa           36.21            71.37              9.63
#> 866              Iztapalapa           69.81            96.37             20.38
#> 867              Iztapalapa           62.05            78.00             37.95
#> 868              Iztapalapa           30.91            94.72             15.62
#> 869              Iztapalapa           48.40            91.83             11.24
#> 870              Iztapalapa           45.55            95.73             20.39
#> 871              Iztapalapa           20.51           100.00             19.05
#> 872              Iztapalapa            0.00             3.75              0.00
#> 873              Iztapalapa           63.85            80.03             21.61
#> 874              Iztapalapa           75.06            89.10             80.55
#> 875              Iztapalapa            6.83            97.95             63.14
#> 876              Iztapalapa            0.00             0.14              1.20
#> 877              Iztapalapa            1.12            36.46             29.08
#> 878              Iztapalapa            6.64            30.33              9.10
#> 879              Iztapalapa            6.22            35.97              3.06
#> 880              Iztapalapa            0.00            72.31             58.46
#> 881              Iztapalapa           20.30             5.98             28.75
#> 882              Iztapalapa           15.54             2.29             28.11
#> 883              Iztapalapa            6.32             3.79             21.87
#> 884              Iztapalapa            2.70             0.00             13.48
#> 885              Iztapalapa            9.85            41.31             12.77
#> 886              Iztapalapa            0.65            12.84             16.64
#> 887              Iztapalapa           19.12            81.22              5.44
#> 888              Iztapalapa            6.79            13.96              3.37
#> 889              Iztapalapa            0.00            47.16              8.56
#> 890              Iztapalapa           18.77            59.22             27.51
#> 891              Iztapalapa           12.57            26.62              7.09
#> 892              Iztapalapa            4.49            42.88              0.00
#> 893              Iztapalapa            4.29            38.14              0.00
#> 894              Iztapalapa           15.15            82.76              0.00
#> 895              Iztapalapa           26.67            78.67              0.00
#> 896              Iztapalapa           27.28            57.89             14.36
#> 897              Iztapalapa           30.27             3.77              8.61
#> 898              Iztapalapa           21.61            45.60             10.31
#> 899              Iztapalapa            1.40            33.67              3.45
#> 900              Iztapalapa            5.08            55.08             13.22
#> 901              Iztapalapa           39.23            70.11             49.81
#> 902              Iztapalapa            0.00            48.65             16.85
#> 903              Iztapalapa            7.11            71.25              1.48
#> 904              Iztapalapa           10.40            74.41              6.93
#> 905              Iztapalapa            4.51            23.44              0.00
#> 906              Iztapalapa           11.35            47.60              0.10
#> 907              Iztapalapa            3.66            61.68              3.95
#> 908              Iztapalapa           36.32            90.00             25.77
#> 909              Iztapalapa           39.83            80.83             47.44
#> 910              Iztapalapa            9.28            93.93             27.49
#> 911              Iztapalapa           35.88            83.10             44.06
#> 912              Iztapalapa           11.57            76.11             10.45
#> 913              Iztapalapa           13.03            56.72              2.54
#> 914              Iztapalapa           21.88            74.97             22.04
#> 915              Iztapalapa            6.97            36.21              2.26
#> 916              Iztapalapa            4.70            37.86              2.43
#> 917              Iztapalapa            0.00            44.29              4.37
#> 918              Iztapalapa           38.41            80.22             43.23
#> 919              Iztapalapa           34.33            86.59             55.15
#> 920              Iztapalapa            0.00            73.35              0.00
#> 921              Iztapalapa           11.17            88.83              7.40
#> 922              Iztapalapa           24.04            81.29              0.00
#> 923              Iztapalapa            2.00            53.49             57.62
#> 924              Iztapalapa            6.68            69.40             24.50
#> 925              Iztapalapa           13.96            36.18              3.34
#> 926              Iztapalapa           24.36            55.00             18.90
#> 927              Iztapalapa           21.07            43.33              2.00
#> 928              Iztapalapa           13.37            64.24              1.76
#> 929              Iztapalapa           16.73            78.02             10.77
#> 930              Iztapalapa            2.56            40.05              2.03
#> 931              Iztapalapa            9.30            49.53              0.00
#> 932              Iztapalapa            5.05            38.56              6.97
#> 933              Iztapalapa           10.69            41.88             10.02
#> 934              Iztapalapa           25.12            81.23              7.90
#> 935              Iztapalapa            5.08            50.98              6.52
#> 936              Iztapalapa            5.55            34.10              2.96
#> 937              Iztapalapa           10.32            51.14              4.78
#> 938              Iztapalapa           17.74            51.69             19.35
#> 939              Iztapalapa            4.77            66.30              3.92
#> 940              Iztapalapa           11.70            35.70              3.68
#> 941              Iztapalapa            0.00            36.60              0.00
#> 942              Iztapalapa           24.51            48.75              6.62
#> 943              Iztapalapa           47.98            93.33             30.00
#> 944              Iztapalapa           21.75            86.63              8.07
#> 945              Iztapalapa            7.72            44.16             15.27
#> 946              Iztapalapa           36.04            81.11              0.00
#> 947              Iztapalapa           12.96            67.15              9.77
#> 948              Iztapalapa            9.93            75.99              0.00
#> 949              Iztapalapa           46.89            80.22             12.65
#> 950              Iztapalapa           17.46           100.00              0.00
#> 951              Iztapalapa           36.75           100.00              7.95
#> 952              Iztapalapa           19.04            88.67              9.21
#> 953              Iztapalapa           39.09            92.64             11.03
#> 954              Iztapalapa           52.65            90.85             35.05
#> 955              Iztapalapa            0.00           100.00              0.00
#> 956              Iztapalapa           29.91            29.91             29.91
#> 957              Iztapalapa            0.90             0.00              2.15
#> 958              Iztapalapa            0.00             0.00              0.00
#> 959              Iztapalapa            0.13             0.13              0.13
#> 960              Iztapalapa           78.65           100.00             78.01
#> 961              Iztapalapa            0.00           100.00              0.00
#> 962              Iztapalapa           37.04            40.96             12.57
#> 963              Iztapalapa            0.00            34.59              5.91
#> 964              Iztapalapa           11.50             0.11              0.37
#> 965              Iztapalapa              NA               NA                NA
#> 966              Iztapalapa            0.00            19.06             19.06
#> 967              Iztapalapa           19.98             7.80             24.28
#> 968              Iztapalapa           31.82             0.00             62.67
#> 969              Iztapalapa            2.57             0.00             63.47
#> 970              Iztapalapa           26.04           100.00              9.15
#> 971              Iztapalapa            3.97            31.96              3.38
#> 972              Iztapalapa           23.31            14.36             13.34
#> 973              Iztapalapa            0.00             0.00              0.00
#> 974              Iztapalapa            5.36            10.87              0.28
#> 975              Iztapalapa           12.08            35.54             11.29
#> 976              Iztapalapa           26.09            52.14              1.26
#> 977              Iztapalapa           30.24            84.76             13.94
#> 978              Iztapalapa            0.00             0.00              0.00
#> 979              Iztapalapa           27.53            69.73             61.25
#> 980              Iztapalapa           49.49           100.00             24.15
#> 981              Iztapalapa          100.00           100.00              0.00
#> 982              Iztapalapa           21.51            75.62              0.00
#> 983              Iztapalapa           12.41            32.06              5.03
#> 984              Iztapalapa           86.11            98.81              8.36
#> 985              Iztapalapa          100.00           100.00              5.67
#> 986              Iztapalapa           77.25            96.84             97.95
#> 987              Iztapalapa           20.47            51.25             15.26
#> 988              Iztapalapa            0.00            46.82             28.82
#> 989              Iztapalapa            0.00           100.00            100.00
#> 990              Iztapalapa           15.04            56.19             15.04
#> 991              Iztapalapa           10.64             0.00              0.00
#> 992              Iztapalapa            3.78            21.00             12.56
#> 993              Iztapalapa           19.55            64.43             10.85
#> 994              Iztapalapa            5.25            36.02              2.58
#> 995              Iztapalapa           32.17           100.00              7.16
#> 996              Iztapalapa            0.84            49.18             16.97
#> 997              Iztapalapa           23.28            54.75              1.98
#> 998              Iztapalapa            4.08            42.76              1.43
#> 999              Iztapalapa           14.79            25.67              0.00
#> 1000             Iztapalapa           14.14            45.64             17.18
#> 1001             Iztapalapa           25.62           100.00             74.38
#> 1002             Iztapalapa          100.00             0.00            100.00
#> 1003             Iztapalapa            0.00           100.00              0.00
#> 1004             Iztapalapa            0.00             0.00              0.00
#> 1005             Iztapalapa            0.00             0.00             34.01
#> 1006             Iztapalapa            0.00            58.06             26.44
#> 1007             Iztapalapa           12.53           100.00              0.00
#> 1008             Iztapalapa            0.00           100.00              0.00
#> 1009             Iztapalapa            5.92            11.50             22.52
#> 1010             Iztapalapa            0.00             1.28              6.61
#> 1011             Iztapalapa           12.63            54.10              3.46
#> 1012             Iztapalapa            3.77            43.98              5.57
#> 1013             Iztapalapa            7.75            50.05              2.10
#> 1014             Iztapalapa           15.57            61.74              7.60
#> 1015             Iztapalapa           19.13            64.56              5.68
#> 1016             Iztapalapa           13.96            56.70              7.61
#> 1017             Iztapalapa           31.50            84.05             70.39
#> 1018             Iztapalapa           23.12            86.62             49.76
#> 1019             Iztapalapa           71.54            97.37             47.86
#> 1020             Iztapalapa           45.01            82.53             20.08
#> 1021             Iztapalapa              NA               NA                NA
#> 1022             Iztapalapa            0.00           100.00              0.00
#> 1023             Iztapalapa            8.96            19.87             17.57
#> 1024             Iztapalapa            3.41             3.41              3.41
#> 1025             Iztapalapa            0.00            64.75              1.15
#> 1026             Iztapalapa            0.00             0.00              6.44
#> 1027             Iztapalapa           59.82            79.25             60.94
#> 1028             Iztapalapa           28.95            28.95             28.95
#> 1029             Iztapalapa            0.73             6.29              0.73
#> 1030             Iztapalapa           71.18            81.43              0.00
#> 1031             Iztapalapa           34.54           100.00              0.00
#> 1032             Iztapalapa            6.09            25.48              6.09
#> 1033             Iztapalapa            0.00           100.00              0.00
#> 1034             Iztapalapa              NA               NA                NA
#> 1035             Iztapalapa          100.00           100.00            100.00
#> 1036             Iztapalapa              NA               NA                NA
#> 1037             Iztapalapa              NA               NA                NA
#> 1038             Iztapalapa              NA               NA                NA
#> 1039             Iztapalapa              NA               NA                NA
#> 1040             Iztapalapa            0.00           100.00              0.00
#> 1041             Iztapalapa            0.00            93.88              0.00
#> 1042             Iztapalapa              NA               NA                NA
#> 1043             Iztapalapa              NA               NA                NA
#> 1044             Iztapalapa           12.17           100.00              9.31
#> 1045             Iztapalapa           25.19            38.52             17.98
#> 1046             Iztapalapa              NA               NA                NA
#> 1047             Iztapalapa              NA               NA                NA
#> 1048             Iztapalapa           10.12            20.51              9.46
#> 1049             Iztapalapa            0.00           100.00            100.00
#> 1050             Iztapalapa           19.58            74.38             11.09
#> 1051             Iztapalapa           15.38            61.34             18.91
#> 1052             Iztapalapa            9.64            63.59              7.25
#> 1053             Iztapalapa           14.24            46.25             15.01
#> 1054             Iztapalapa            8.23            84.51             15.71
#> 1055             Iztapalapa              NA               NA                NA
#> 1056             Iztapalapa           63.13            63.13             21.53
#> 1057             Iztapalapa            6.79            72.63              0.00
#> 1058             Iztapalapa           19.49            22.19              8.48
#> 1059             Iztapalapa            9.17            29.99             14.05
#> 1060             Iztapalapa            4.38            45.09             10.63
#> 1061             Iztapalapa            2.53            42.17              1.01
#> 1062             Iztapalapa            9.08            46.94              0.50
#> 1063             Iztapalapa              NA               NA                NA
#> 1064             Iztapalapa           84.86           100.00             44.11
#> 1065             Iztapalapa            7.42            14.00              6.38
#> 1066             Iztapalapa            0.00            51.35             51.35
#> 1067             Iztapalapa            6.31            48.97              4.76
#> 1068             Iztapalapa            0.00            56.55              4.70
#> 1069             Iztapalapa           18.25            58.89             10.94
#> 1070             Iztapalapa            7.65            11.88              4.03
#> 1071             Iztapalapa           13.84            63.92              7.42
#> 1072             Iztapalapa           29.15            35.12             29.79
#> 1073             Iztapalapa           13.88            49.21             11.97
#> 1074             Iztapalapa           46.00           100.00             13.62
#> 1075             Iztapalapa            9.11            65.65              2.72
#> 1076             Iztapalapa           11.46            76.60              8.63
#> 1077             Iztapalapa          100.00           100.00              0.00
#> 1078             Iztapalapa           25.97            81.43             14.53
#> 1079             Iztapalapa           16.35            52.19              5.96
#> 1080             Iztapalapa            0.00            47.71              0.00
#> 1081             Iztapalapa              NA               NA                NA
#> 1082             Iztapalapa            2.72             2.78              0.06
#> 1083             Iztapalapa              NA               NA                NA
#> 1084             Iztapalapa              NA               NA                NA
#> 1085             Iztapalapa           15.67            71.96             53.39
#> 1086             Iztapalapa            3.50            79.18             19.53
#> 1087             Iztapalapa            0.00           100.00              0.00
#> 1088             Iztapalapa            0.00            78.12              0.48
#> 1089             Iztapalapa            6.89            64.25              6.89
#> 1090             Iztapalapa            8.54            86.23              7.70
#> 1091             Iztapalapa            9.62            76.21              1.02
#> 1092             Iztapalapa           56.48            69.22             33.90
#> 1093             Iztapalapa           43.73            69.32             43.73
#> 1094             Iztapalapa           35.98            64.02             35.98
#> 1095             Iztapalapa           12.59             0.00             45.32
#> 1096             Iztapalapa            1.61             8.01             15.62
#> 1097             Iztapalapa           20.59            53.30             49.30
#> 1098             Iztapalapa            7.43             7.43              7.43
#> 1099             Iztapalapa            0.00            52.68              4.75
#> 1100             Iztapalapa            2.19            56.92              0.00
#> 1101             Iztapalapa           10.49            40.86              4.60
#> 1102             Iztapalapa           12.69            40.37              4.04
#> 1103             Iztapalapa           40.03            27.22             41.67
#> 1104             Iztapalapa            1.86            15.51              4.70
#> 1105             Iztapalapa           57.45            85.17              0.00
#> 1106             Iztapalapa              NA               NA                NA
#> 1107             Iztapalapa              NA               NA                NA
#> 1108             Iztapalapa            4.30            67.00             19.37
#> 1109             Iztapalapa           45.13            46.84             42.86
#> 1110             Iztapalapa          100.00           100.00            100.00
#> 1111             Iztapalapa              NA               NA                NA
#> 1112             Iztapalapa           76.24            82.34              6.68
#> 1113             Iztapalapa            6.94            55.01             34.87
#> 1114             Iztapalapa           76.04           100.00             19.06
#> 1115             Iztapalapa           20.99            87.80              0.00
#> 1116             Iztapalapa            0.00           100.00              0.00
#> 1117             Iztapalapa            0.00             0.00              0.00
#> 1118             Iztapalapa          100.00           100.00            100.00
#> 1119             Iztapalapa           20.76            82.05             21.17
#> 1120             Iztapalapa            0.00            10.31             12.40
#> 1121             Iztapalapa            3.15            41.58              7.78
#> 1122             Iztapalapa            0.00             0.00              0.00
#> 1123             Iztapalapa            0.00             0.00              0.00
#> 1124             Iztapalapa            0.00           100.00              0.00
#> 1125             Iztapalapa            4.41            17.62              0.00
#> 1126             Iztapalapa            0.00            71.76              0.00
#> 1127             Iztapalapa            0.00            32.72              2.81
#> 1128             Iztapalapa            1.85            36.20             11.98
#> 1129             Iztapalapa            0.00            55.09             12.45
#> 1130             Iztapalapa            0.00            22.22             22.22
#> 1131             Iztapalapa              NA               NA                NA
#> 1132             Iztapalapa            0.00             0.00              0.00
#> 1133             Iztapalapa            0.00           100.00              0.00
#> 1134             Iztapalapa              NA               NA                NA
#> 1135             Iztapalapa            0.00             0.00             60.42
#> 1136             Iztapalapa            0.00            81.88              0.00
#> 1137             Iztapalapa              NA               NA                NA
#> 1138             Iztapalapa              NA               NA                NA
#> 1139             Iztapalapa           94.44           100.00             90.92
#> 1140             Iztapalapa            3.99           100.00             15.38
#> 1141             Iztapalapa           75.28           100.00             75.18
#> 1142             Iztapalapa           17.60            31.36              0.00
#> 1143             Iztapalapa            4.41             4.41              0.00
#> 1144             Iztapalapa              NA               NA                NA
#> 1145             Iztapalapa              NA               NA                NA
#> 1146             Iztapalapa              NA               NA                NA
#> 1147             Iztapalapa          100.00           100.00            100.00
#> 1148             Iztapalapa              NA               NA                NA
#> 1149             Iztapalapa              NA               NA                NA
#> 1150             Iztapalapa              NA               NA                NA
#> 1151             Iztapalapa              NA               NA                NA
#> 1152             Iztapalapa              NA               NA                NA
#> 1153             Iztapalapa              NA               NA                NA
#> 1154             Iztapalapa              NA               NA                NA
#> 1155             Iztapalapa              NA               NA                NA
#> 1156             Iztapalapa              NA               NA                NA
#> 1157             Iztapalapa            0.00           100.00              0.00
#> 1158             Iztapalapa            0.00             0.00              0.00
#> 1159             Iztapalapa           31.41            77.14              8.42
#> 1160             Iztapalapa           36.63            71.37              9.47
#> 1161             Iztapalapa           85.00            26.70              0.00
#> 1162             Iztapalapa            0.00             0.00              0.00
#> 1163             Iztapalapa          100.00           100.00            100.00
#> 1164 La Magdalena Contreras          100.00           100.00              0.00
#> 1165 La Magdalena Contreras           83.16             0.00              0.00
#> 1166 La Magdalena Contreras              NA               NA                NA
#> 1167 La Magdalena Contreras           36.40            36.40             36.40
#> 1168 La Magdalena Contreras           11.80             0.00              3.69
#> 1169 La Magdalena Contreras           94.64             0.00             79.02
#> 1170 La Magdalena Contreras           80.36             0.00             80.36
#> 1171 La Magdalena Contreras            5.04             7.11             35.72
#> 1172 La Magdalena Contreras            0.31             3.19              1.80
#> 1173 La Magdalena Contreras            0.00             0.00             17.56
#> 1174 La Magdalena Contreras            2.45             0.00              0.39
#> 1175 La Magdalena Contreras            0.00             8.59              2.39
#> 1176 La Magdalena Contreras            0.42             0.00              9.33
#> 1177 La Magdalena Contreras            1.05            11.32              9.89
#> 1178 La Magdalena Contreras            2.83             0.00             14.95
#> 1179 La Magdalena Contreras            7.66             0.00             12.26
#> 1180 La Magdalena Contreras           35.12             6.36             46.08
#> 1181 La Magdalena Contreras           43.69            39.72              6.94
#> 1182 La Magdalena Contreras           63.84            46.97             27.52
#> 1183 La Magdalena Contreras            9.02            14.84             25.75
#> 1184 La Magdalena Contreras            4.64             7.80             13.18
#> 1185 La Magdalena Contreras           13.15            38.93              9.04
#> 1186 La Magdalena Contreras           29.93            41.86              0.79
#> 1187 La Magdalena Contreras           38.18            74.11             31.30
#> 1188 La Magdalena Contreras           27.13             2.49              2.49
#> 1189 La Magdalena Contreras            5.77             8.67              5.08
#> 1190 La Magdalena Contreras           45.74            47.92             24.03
#> 1191 La Magdalena Contreras            0.00             7.60             21.75
#> 1192 La Magdalena Contreras            0.00            20.38             54.74
#> 1193 La Magdalena Contreras            0.00             0.00             18.70
#> 1194 La Magdalena Contreras            0.00             0.02              8.01
#> 1195 La Magdalena Contreras           47.23            46.56             61.20
#> 1196 La Magdalena Contreras            2.39             1.80             12.53
#> 1197 La Magdalena Contreras            6.70            18.09             29.95
#> 1198 La Magdalena Contreras            0.00             0.00             35.86
#> 1199 La Magdalena Contreras            0.00             0.00              9.15
#> 1200 La Magdalena Contreras            1.33             0.00              5.15
#> 1201 La Magdalena Contreras            0.42             0.00              5.02
#> 1202 La Magdalena Contreras            2.95             0.00              6.40
#> 1203 La Magdalena Contreras            0.00             0.00             10.16
#> 1204 La Magdalena Contreras            0.00             0.00              8.61
#> 1205 La Magdalena Contreras           23.27            40.03             58.56
#> 1206 La Magdalena Contreras            0.00           100.00              0.00
#> 1207 La Magdalena Contreras            0.00             0.00             24.87
#> 1208 La Magdalena Contreras            0.00             0.00              5.92
#> 1209 La Magdalena Contreras            0.00             2.24             13.60
#> 1210 La Magdalena Contreras            1.26            19.37              6.51
#> 1211 La Magdalena Contreras            0.00             9.74              5.58
#> 1212 La Magdalena Contreras           13.40            21.47              9.78
#> 1213 La Magdalena Contreras            0.00             0.00              7.70
#> 1214 La Magdalena Contreras            6.08            54.08             11.86
#> 1215 La Magdalena Contreras            0.00             0.00              0.00
#> 1216             Milpa Alta            0.00             0.03             20.19
#> 1217             Milpa Alta            0.00             7.23              6.47
#> 1218             Milpa Alta            0.00             0.00             11.42
#> 1219             Milpa Alta            2.50             3.27              8.35
#> 1220             Milpa Alta            0.00             0.00              4.89
#> 1221             Milpa Alta            0.00             0.00              0.00
#> 1222             Milpa Alta            0.00             0.00              0.00
#> 1223             Milpa Alta            0.00             0.00              0.00
#> 1224             Milpa Alta            0.52             0.00              2.05
#> 1225             Milpa Alta            0.00             0.07              5.98
#> 1226             Milpa Alta            0.00             1.21              4.57
#> 1227             Milpa Alta            0.00             0.00              2.98
#> 1228             Milpa Alta            0.00             0.00              0.00
#> 1229             Milpa Alta            0.00             0.00              0.00
#> 1230             Milpa Alta            4.89             0.00              1.34
#> 1231             Milpa Alta            0.00             0.06              1.80
#> 1232             Milpa Alta            0.00             0.83              7.84
#> 1233             Milpa Alta            0.00             0.00              1.65
#> 1234             Milpa Alta           10.34             3.67              3.49
#> 1235             Milpa Alta            0.00             0.00              0.00
#> 1236             Milpa Alta            0.00             0.00              2.42
#> 1237             Milpa Alta            0.00             0.00              1.77
#> 1238             Milpa Alta            0.00             0.00              4.78
#> 1239             Milpa Alta            0.00             0.00              0.00
#> 1240             Milpa Alta            0.00             0.00              0.00
#> 1241             Milpa Alta            0.00             0.00              0.00
#> 1242             Milpa Alta            0.00             0.00              0.00
#> 1243             Milpa Alta            5.23             6.99              6.36
#> 1244             Milpa Alta            0.00             0.00              0.00
#> 1245             Milpa Alta            0.00             5.30              0.00
#> 1246             Milpa Alta            0.00             2.32              0.52
#> 1247             Milpa Alta           22.01             0.00              0.00
#> 1248             Milpa Alta            1.48             0.00              1.96
#> 1249             Milpa Alta            0.94             0.50              1.28
#> 1250             Milpa Alta            0.00             0.00              0.00
#> 1251             Milpa Alta            0.06             5.85              9.93
#> 1252             Milpa Alta            0.60             3.72              4.05
#> 1253             Milpa Alta            5.49             9.52              9.94
#> 1254             Milpa Alta            0.00             0.00             10.77
#> 1255             Milpa Alta           11.38            15.74              1.38
#> 1256             Milpa Alta           15.08            24.66             13.80
#> 1257             Milpa Alta           43.22            29.76             17.88
#> 1258         Álvaro Obregón           76.92            85.58             21.34
#> 1259         Álvaro Obregón           40.45            40.63             14.54
#> 1260         Álvaro Obregón           38.05            57.33             20.06
#> 1261         Álvaro Obregón           20.83            16.90             30.49
#> 1262         Álvaro Obregón           61.51            62.72             79.05
#> 1263         Álvaro Obregón           31.83            79.97             15.43
#> 1264         Álvaro Obregón           93.25            94.86             94.59
#> 1265         Álvaro Obregón           53.27            63.15             23.84
#> 1266         Álvaro Obregón            0.00            55.33             36.96
#> 1267         Álvaro Obregón           54.42            46.22             66.90
#> 1268         Álvaro Obregón           14.52            13.05             20.77
#> 1269         Álvaro Obregón           68.22            89.07             33.59
#> 1270         Álvaro Obregón           93.32            93.37             93.97
#> 1271         Álvaro Obregón           58.12            63.12             86.15
#> 1272         Álvaro Obregón              NA               NA                NA
#> 1273         Álvaro Obregón              NA               NA                NA
#> 1274         Álvaro Obregón              NA               NA                NA
#> 1275         Álvaro Obregón              NA               NA                NA
#> 1276         Álvaro Obregón              NA               NA                NA
#> 1277         Álvaro Obregón          100.00           100.00            100.00
#> 1278         Álvaro Obregón           30.22            55.70             65.35
#> 1279         Álvaro Obregón              NA               NA                NA
#> 1280         Álvaro Obregón              NA               NA                NA
#> 1281         Álvaro Obregón              NA               NA                NA
#> 1282         Álvaro Obregón            0.00             0.00              0.00
#> 1283         Álvaro Obregón            3.09             9.36              6.27
#> 1284         Álvaro Obregón           29.58            49.64              9.33
#> 1285         Álvaro Obregón            1.05            15.54              0.50
#> 1286         Álvaro Obregón            6.02            27.31             37.13
#> 1287         Álvaro Obregón            2.82            37.08             43.19
#> 1288         Álvaro Obregón           12.95            12.95             68.99
#> 1289         Álvaro Obregón           15.17            29.91             77.79
#> 1290         Álvaro Obregón            0.00             0.00             66.03
#> 1291         Álvaro Obregón            0.00             0.00             24.62
#> 1292         Álvaro Obregón          100.00           100.00            100.00
#> 1293         Álvaro Obregón           12.35            25.88             18.25
#> 1294         Álvaro Obregón           14.85            33.47             64.95
#> 1295         Álvaro Obregón           62.94            54.20             30.28
#> 1296         Álvaro Obregón            0.00             3.30             12.39
#> 1297         Álvaro Obregón           55.59            63.42             94.35
#> 1298         Álvaro Obregón           58.19            86.52             12.23
#> 1299         Álvaro Obregón           37.99            60.90              2.76
#> 1300         Álvaro Obregón           77.83            81.89             49.34
#> 1301         Álvaro Obregón           77.64            86.07             30.15
#> 1302         Álvaro Obregón           28.77            61.74             44.10
#> 1303         Álvaro Obregón           48.03            89.12              5.48
#> 1304         Álvaro Obregón           90.42            93.99              0.00
#> 1305         Álvaro Obregón           48.86            66.91             17.72
#> 1306         Álvaro Obregón           41.74            83.31              1.44
#> 1307         Álvaro Obregón           60.16            68.32             31.03
#> 1308         Álvaro Obregón           96.11            84.58             86.22
#> 1309         Álvaro Obregón           83.45            99.71             94.66
#> 1310         Álvaro Obregón           93.42           100.00             73.00
#> 1311         Álvaro Obregón           50.92            54.01             25.70
#> 1312         Álvaro Obregón              NA               NA                NA
#> 1313         Álvaro Obregón           54.94            50.35             99.66
#> 1314         Álvaro Obregón           33.12            35.91             13.79
#> 1315         Álvaro Obregón           42.00            12.69             15.62
#> 1316         Álvaro Obregón           53.76            60.90             29.79
#> 1317         Álvaro Obregón            0.00           100.00            100.00
#> 1318         Álvaro Obregón              NA               NA                NA
#> 1319         Álvaro Obregón            5.26             5.26              5.26
#> 1320         Álvaro Obregón              NA               NA                NA
#> 1321         Álvaro Obregón           16.22            16.89             41.02
#> 1322         Álvaro Obregón            0.00           100.00             92.45
#> 1323         Álvaro Obregón              NA               NA                NA
#> 1324         Álvaro Obregón          100.00             0.00            100.00
#> 1325         Álvaro Obregón              NA               NA                NA
#> 1326         Álvaro Obregón              NA               NA                NA
#> 1327         Álvaro Obregón              NA               NA                NA
#> 1328         Álvaro Obregón            0.00           100.00              0.00
#> 1329         Álvaro Obregón            0.00           100.00              0.00
#> 1330         Álvaro Obregón            0.00            84.96              0.00
#> 1331         Álvaro Obregón           40.38            90.54              3.63
#> 1332         Álvaro Obregón            1.23            26.99              9.83
#> 1333         Álvaro Obregón           10.66            57.57             24.97
#> 1334         Álvaro Obregón           58.81            80.36             76.55
#> 1335         Álvaro Obregón           64.59           100.00             32.20
#> 1336         Álvaro Obregón           29.43            55.14             23.10
#> 1337         Álvaro Obregón           96.16            99.91              0.00
#> 1338         Álvaro Obregón           54.76            92.59             41.84
#> 1339         Álvaro Obregón           65.29            87.87             16.60
#> 1340         Álvaro Obregón           29.45            63.19              8.82
#> 1341         Álvaro Obregón           92.59           100.00             59.22
#> 1342         Álvaro Obregón           49.20            83.17              8.44
#> 1343         Álvaro Obregón           42.47            61.27              7.73
#> 1344         Álvaro Obregón           49.42            63.98             12.39
#> 1345         Álvaro Obregón           41.41            25.99             25.99
#> 1346         Álvaro Obregón           11.09            35.14             33.20
#> 1347         Álvaro Obregón           92.82            22.79             92.82
#> 1348         Álvaro Obregón           96.38           100.00              9.41
#> 1349         Álvaro Obregón           20.90            37.95              0.00
#> 1350         Álvaro Obregón           30.61            46.23             42.89
#> 1351         Álvaro Obregón           14.44            31.40             13.72
#> 1352         Álvaro Obregón           93.29            66.09            100.00
#> 1353         Álvaro Obregón           74.14            23.32             95.89
#> 1354         Álvaro Obregón           45.67            79.48             15.98
#> 1355         Álvaro Obregón           76.63           100.00             74.38
#> 1356         Álvaro Obregón           78.04            89.81             84.11
#> 1357         Álvaro Obregón           13.44            15.82             21.25
#> 1358         Álvaro Obregón           58.89            78.61             53.80
#> 1359         Álvaro Obregón           46.25            87.01              5.58
#> 1360         Álvaro Obregón           31.20            75.96             32.48
#> 1361         Álvaro Obregón           12.14            31.15             13.39
#> 1362         Álvaro Obregón           21.01            75.66             27.83
#> 1363         Álvaro Obregón           21.06            39.65             16.51
#> 1364         Álvaro Obregón           11.94            33.08             27.12
#> 1365         Álvaro Obregón           22.59            66.82              9.90
#> 1366         Álvaro Obregón            2.22           100.00             11.70
#> 1367         Álvaro Obregón           36.87            47.03             19.06
#> 1368         Álvaro Obregón            3.58            93.59              1.99
#> 1369         Álvaro Obregón           16.23            97.87             27.45
#> 1370         Álvaro Obregón            0.00             0.00              2.55
#> 1371         Álvaro Obregón            0.72             0.72             21.37
#> 1372         Álvaro Obregón            0.00             0.98             18.69
#> 1373         Álvaro Obregón            0.00             0.00              3.71
#> 1374         Álvaro Obregón            3.31             4.79              0.35
#> 1375         Álvaro Obregón           87.46            96.61             93.62
#> 1376         Álvaro Obregón            3.22             3.69             54.84
#> 1377         Álvaro Obregón            0.00             0.00             56.81
#> 1378         Álvaro Obregón            0.00             0.00             28.72
#> 1379         Álvaro Obregón           11.43            53.47             65.15
#> 1380         Álvaro Obregón           14.77            59.87             78.86
#> 1381         Álvaro Obregón           23.55            14.57             72.11
#> 1382         Álvaro Obregón            0.00             0.00             22.22
#> 1383         Álvaro Obregón           43.09            56.67             65.91
#> 1384         Álvaro Obregón           16.01            44.87             78.53
#> 1385         Álvaro Obregón           46.72            41.99             37.66
#> 1386         Álvaro Obregón            6.37            48.81             45.83
#> 1387         Álvaro Obregón           17.95            22.83             13.64
#> 1388         Álvaro Obregón           27.90            51.14             69.09
#> 1389         Álvaro Obregón           26.84            54.45             64.13
#> 1390         Álvaro Obregón           34.01            45.35             92.03
#> 1391         Álvaro Obregón            9.07            35.62             71.55
#> 1392         Álvaro Obregón            0.00             6.22              6.33
#> 1393         Álvaro Obregón            0.00            17.18             66.69
#> 1394         Álvaro Obregón            0.00            15.23             15.43
#> 1395         Álvaro Obregón            1.36             0.00             16.11
#> 1396         Álvaro Obregón            5.33             2.13              2.42
#> 1397         Álvaro Obregón            0.00             0.03             45.68
#> 1398         Álvaro Obregón            0.00             2.74             13.68
#> 1399         Álvaro Obregón            0.00             4.09              5.88
#> 1400         Álvaro Obregón            0.00             0.00              2.43
#> 1401         Álvaro Obregón           36.09            67.44             37.65
#> 1402         Álvaro Obregón            0.00             0.00             60.01
#> 1403         Álvaro Obregón           67.28             0.00             90.92
#> 1404         Álvaro Obregón           25.40            41.99             93.42
#> 1405         Álvaro Obregón           26.33            14.81             14.01
#> 1406         Álvaro Obregón            8.50            17.79             13.53
#> 1407         Álvaro Obregón           24.45            33.44             13.36
#> 1408         Álvaro Obregón            0.33             4.04              2.32
#> 1409         Álvaro Obregón            9.13            12.23              0.00
#> 1410         Álvaro Obregón           27.74            20.70             16.00
#> 1411         Álvaro Obregón            2.73            27.49             91.58
#> 1412         Álvaro Obregón              NA               NA                NA
#> 1413         Álvaro Obregón           17.70            36.41             33.11
#> 1414         Álvaro Obregón           37.55            59.86             34.98
#> 1415         Álvaro Obregón           23.68            72.41             77.68
#> 1416         Álvaro Obregón           53.04            92.40             83.87
#> 1417         Álvaro Obregón            9.19            45.38             84.30
#> 1418         Álvaro Obregón            0.00             3.70              0.73
#> 1419         Álvaro Obregón            5.27            11.85             59.74
#> 1420         Álvaro Obregón              NA               NA                NA
#> 1421         Álvaro Obregón            4.58            71.43              7.91
#> 1422         Álvaro Obregón           21.85            17.13             66.87
#> 1423         Álvaro Obregón           11.48            45.69             40.60
#> 1424         Álvaro Obregón            0.00             0.94             38.58
#> 1425         Álvaro Obregón            4.37            11.07             35.62
#> 1426         Álvaro Obregón            0.04             0.04              5.81
#> 1427         Álvaro Obregón           13.69            21.48             17.13
#> 1428         Álvaro Obregón           21.26            52.13             22.55
#> 1429         Álvaro Obregón           26.65            54.71             49.19
#> 1430         Álvaro Obregón            0.36            61.20             23.22
#> 1431         Álvaro Obregón            0.00            36.81             58.39
#> 1432         Álvaro Obregón            0.80            83.50              0.80
#> 1433         Álvaro Obregón            0.55            39.88             13.68
#> 1434         Álvaro Obregón           38.80            53.07             33.61
#> 1435         Álvaro Obregón           40.89            40.96             24.40
#> 1436         Álvaro Obregón           62.11            24.32             25.21
#> 1437         Álvaro Obregón           32.28            25.65              4.77
#> 1438         Álvaro Obregón           13.05            12.43             34.30
#> 1439         Álvaro Obregón           14.12            19.28              8.44
#> 1440         Álvaro Obregón            0.00            54.76             61.07
#> 1441         Álvaro Obregón            0.00            52.40             62.63
#> 1442         Álvaro Obregón            8.36             7.16             20.57
#> 1443         Álvaro Obregón           28.79            34.60             30.38
#> 1444         Álvaro Obregón           24.20            49.65             24.20
#> 1445         Álvaro Obregón           40.43             0.00            100.00
#> 1446         Álvaro Obregón           90.27            92.42             49.19
#> 1447         Álvaro Obregón           23.90            88.51              8.69
#> 1448         Álvaro Obregón            0.00             0.00             10.34
#> 1449         Álvaro Obregón            2.26             2.07              7.91
#> 1450         Álvaro Obregón            5.62            40.77             15.65
#> 1451         Álvaro Obregón          100.00             0.00             63.79
#> 1452         Álvaro Obregón           10.53            75.57              7.30
#> 1453         Álvaro Obregón           36.43            43.97             13.10
#> 1454         Álvaro Obregón           23.99            23.99              0.69
#> 1455         Álvaro Obregón           43.67            63.70              0.00
#> 1456         Álvaro Obregón              NA               NA                NA
#> 1457                Tláhuac            0.00             4.88              0.00
#> 1458                Tláhuac            0.86             0.95             17.15
#> 1459                Tláhuac            0.00             0.00              3.14
#> 1460                Tláhuac           16.27            58.89             24.31
#> 1461                Tláhuac           13.46            84.44             86.83
#> 1462                Tláhuac           21.72            71.32             29.83
#> 1463                Tláhuac            9.53            37.31             12.11
#> 1464                Tláhuac           16.11            51.79              7.99
#> 1465                Tláhuac           12.41            13.75             13.08
#> 1466                Tláhuac            0.00             0.10              0.00
#> 1467                Tláhuac           43.82            44.65              7.13
#> 1468                Tláhuac           61.97            86.19             10.94
#> 1469                Tláhuac           29.51            60.44             49.78
#> 1470                Tláhuac           52.60            55.68             24.02
#> 1471                Tláhuac           19.59            91.71             16.92
#> 1472                Tláhuac           42.09           100.00              8.89
#> 1473                Tláhuac           32.17            65.88             15.74
#> 1474                Tláhuac           39.62            78.45              0.00
#> 1475                Tláhuac           75.50            98.52              0.00
#> 1476                Tláhuac           56.16            81.48             34.29
#> 1477                Tláhuac           70.43            80.84             20.60
#> 1478                Tláhuac           67.61           100.00             11.60
#> 1479                Tláhuac           38.85            91.02              4.65
#> 1480                Tláhuac           63.95            97.63             28.60
#> 1481                Tláhuac           92.40            89.02             26.18
#> 1482                Tláhuac           41.40            95.74             10.13
#> 1483                Tláhuac           53.50            96.02             16.13
#> 1484                Tláhuac           71.30            89.64              9.31
#> 1485                Tláhuac           55.65           100.00              8.74
#> 1486                Tláhuac          100.00           100.00             23.61
#> 1487                Tláhuac           79.34           100.00             33.66
#> 1488                Tláhuac           55.83            91.61             15.56
#> 1489                Tláhuac           11.25            23.23             11.37
#> 1490                Tláhuac            0.00             0.00             14.07
#> 1491                Tláhuac            2.83             5.32              0.00
#> 1492                Tláhuac           71.73            79.79             57.87
#> 1493                Tláhuac            5.60            78.03             23.03
#> 1494                Tláhuac           42.40           100.00              7.59
#> 1495                Tláhuac            7.68            71.47             17.15
#> 1496                Tláhuac           50.11           100.00             33.40
#> 1497                Tláhuac           50.43            94.45             34.28
#> 1498                Tláhuac           37.29            49.80              2.65
#> 1499                Tláhuac           24.50            95.27             31.23
#> 1500                Tláhuac           30.55            51.85              3.65
#> 1501                Tláhuac            0.00             2.97              0.00
#> 1502                Tláhuac          100.00             0.00            100.00
#> 1503                Tláhuac            4.73             0.00              5.64
#> 1504                Tláhuac            0.00             0.00              0.00
#> 1505                Tláhuac            6.90             0.00              6.90
#> 1506                Tláhuac            0.00             0.00              0.00
#> 1507                Tláhuac           20.50            53.90              0.00
#> 1508                Tláhuac            9.84            31.20              3.24
#> 1509                Tláhuac            6.61             2.42             20.78
#> 1510                Tláhuac           10.76            50.62             30.46
#> 1511                Tláhuac            0.00             1.85             15.98
#> 1512                Tláhuac           25.65            38.55             12.16
#> 1513                Tláhuac              NA               NA                NA
#> 1514                Tláhuac            0.00             0.00              3.12
#> 1515                Tláhuac            0.00             0.00              0.00
#> 1516                Tláhuac            7.12            40.51              7.12
#> 1517                Tláhuac           26.60            60.57              6.68
#> 1518                Tláhuac            0.00             0.00              0.00
#> 1519                Tláhuac           22.47           100.00             49.40
#> 1520                Tláhuac            0.00            82.19              6.08
#> 1521                Tláhuac           17.66            38.64              9.68
#> 1522                Tláhuac           36.94            91.22             50.70
#> 1523                Tláhuac           11.59            31.91              5.74
#> 1524                Tláhuac           54.43           100.00             48.87
#> 1525                Tláhuac           31.24            59.17             16.63
#> 1526                Tláhuac           77.68           100.00              5.53
#> 1527                Tláhuac              NA               NA                NA
#> 1528                Tláhuac              NA               NA                NA
#> 1529                Tláhuac              NA               NA                NA
#> 1530                Tláhuac            0.00             0.00              0.00
#> 1531                Tláhuac            0.00           100.00              0.00
#> 1532                Tláhuac            0.00            14.19             14.19
#> 1533                Tláhuac            0.00             0.00             50.13
#> 1534                Tláhuac            0.00            98.14             37.67
#> 1535                Tláhuac            0.00             0.00              0.00
#> 1536                Tláhuac            0.00             0.00              0.00
#> 1537                Tláhuac            1.35             0.00              3.70
#> 1538                Tláhuac            0.00             3.91              6.31
#> 1539                Tláhuac            0.00             0.00              0.53
#> 1540                Tláhuac            2.89            33.61              0.00
#> 1541                Tláhuac            0.00             0.00              3.35
#> 1542                Tláhuac            0.00             0.00              0.00
#> 1543                Tláhuac            1.71             6.27              1.71
#> 1544                Tláhuac           20.70            46.78             21.43
#> 1545                Tláhuac            3.78             1.35              3.96
#> 1546                Tláhuac            0.00             0.00              5.00
#> 1547                Tláhuac            5.80            49.93              0.00
#> 1548                Tláhuac            0.00             3.51              4.95
#> 1549                Tláhuac            0.00             0.00              0.69
#> 1550                Tláhuac            4.12             1.33              1.13
#> 1551                Tláhuac            0.00             4.48              0.00
#> 1552                Tláhuac            0.00             0.00              0.00
#> 1553                Tláhuac            0.89             1.71              4.96
#> 1554                Tláhuac           15.09            21.37              4.06
#> 1555                Tláhuac            9.96             9.96             12.06
#> 1556                Tláhuac            4.35             3.31              1.54
#> 1557                Tláhuac            0.00             0.00              0.00
#> 1558                Tláhuac            2.79             0.00              6.26
#> 1559                Tláhuac            0.00             0.00              0.00
#> 1560                Tláhuac            0.00             0.00              0.00
#> 1561                Tláhuac            0.00             0.00              0.00
#> 1562                Tláhuac            0.00             0.00              0.00
#> 1563                Tláhuac            6.13            35.44              5.71
#> 1564                Tláhuac           48.24            59.31             31.66
#> 1565                Tláhuac           11.64            29.39             23.46
#> 1566                Tláhuac            0.00             0.00              0.00
#> 1567                Tláhuac              NA               NA                NA
#> 1568                Tlalpan           59.77           100.00            100.00
#> 1569                Tlalpan          100.00            95.53             17.44
#> 1570                Tlalpan           59.55            67.38             62.13
#> 1571                Tlalpan           19.14            47.49              4.19
#> 1572                Tlalpan              NA               NA                NA
#> 1573                Tlalpan              NA               NA                NA
#> 1574                Tlalpan              NA               NA                NA
#> 1575                Tlalpan           29.22            37.48             20.40
#> 1576                Tlalpan           57.97            69.94             45.71
#> 1577                Tlalpan           15.42            32.84              9.59
#> 1578                Tlalpan           74.47            82.08             59.19
#> 1579                Tlalpan           59.00            80.67             63.29
#> 1580                Tlalpan            2.82             2.82              0.07
#> 1581                Tlalpan           49.23            48.48              4.73
#> 1582                Tlalpan           65.34            63.11             28.64
#> 1583                Tlalpan           83.70           100.00             34.61
#> 1584                Tlalpan           88.06           100.00              4.50
#> 1585                Tlalpan          100.00            95.18             10.28
#> 1586                Tlalpan           53.73            66.39             23.71
#> 1587                Tlalpan          100.00           100.00              0.00
#> 1588                Tlalpan           36.92            77.27              6.54
#> 1589                Tlalpan           47.74            28.02             23.57
#> 1590                Tlalpan           85.49            81.12              0.08
#> 1591                Tlalpan           80.40            79.82              0.00
#> 1592                Tlalpan           92.59           100.00              4.56
#> 1593                Tlalpan           77.11            53.30              7.36
#> 1594                Tlalpan            6.72             2.03              4.06
#> 1595                Tlalpan           21.71            56.53              7.54
#> 1596                Tlalpan           42.52            65.93             10.92
#> 1597                Tlalpan           79.36           100.00             19.48
#> 1598                Tlalpan           74.87           100.00             12.51
#> 1599                Tlalpan           87.31            98.90             17.44
#> 1600                Tlalpan           71.72           100.00             25.87
#> 1601                Tlalpan            6.46             0.25              0.00
#> 1602                Tlalpan            2.77             9.58              3.19
#> 1603                Tlalpan           37.30            47.68             18.48
#> 1604                Tlalpan           59.65            74.87             32.89
#> 1605                Tlalpan          100.00           100.00              0.00
#> 1606                Tlalpan           19.06            77.67              0.00
#> 1607                Tlalpan           62.72            86.61             26.87
#> 1608                Tlalpan           39.33            31.14             15.40
#> 1609                Tlalpan           67.92            76.78              2.99
#> 1610                Tlalpan           83.98           100.00             11.68
#> 1611                Tlalpan           50.16            61.74              9.84
#> 1612                Tlalpan           37.30            52.90             19.85
#> 1613                Tlalpan           35.34            25.48              5.12
#> 1614                Tlalpan           32.80            57.77              7.66
#> 1615                Tlalpan           56.21            98.03             98.03
#> 1616                Tlalpan           31.55             2.30             57.21
#> 1617                Tlalpan           63.22           100.00              0.00
#> 1618                Tlalpan           73.16            32.39             28.46
#> 1619                Tlalpan           74.10            60.83             26.51
#> 1620                Tlalpan           86.06            59.01              4.54
#> 1621                Tlalpan           94.04            62.77             13.27
#> 1622                Tlalpan           96.38            70.37             25.38
#> 1623                Tlalpan           82.11            28.70              7.36
#> 1624                Tlalpan           83.25             0.00             11.36
#> 1625                Tlalpan           31.55            41.21              1.94
#> 1626                Tlalpan            2.93             0.00             12.99
#> 1627                Tlalpan            0.00             0.00              0.00
#> 1628                Tlalpan           29.74            29.74              3.88
#> 1629                Tlalpan           20.77             0.00             17.60
#> 1630                Tlalpan           23.87             0.00              0.00
#> 1631                Tlalpan           74.86            88.09             19.32
#> 1632                Tlalpan           30.21             0.00              3.50
#> 1633                Tlalpan           57.90             0.00             19.85
#> 1634                Tlalpan           54.51             0.00              8.46
#> 1635                Tlalpan           53.88            15.47             27.78
#> 1636                Tlalpan           88.05            35.47             21.83
#> 1637                Tlalpan           68.08            41.21              9.55
#> 1638                Tlalpan           71.56            12.50              3.72
#> 1639                Tlalpan           65.65            68.51             15.94
#> 1640                Tlalpan           84.91            46.13             10.77
#> 1641                Tlalpan           74.38            31.68             18.72
#> 1642                Tlalpan           86.75             0.38             39.93
#> 1643                Tlalpan           68.28             0.44             11.16
#> 1644                Tlalpan           54.57            32.92              8.26
#> 1645                Tlalpan           51.99            46.28             10.03
#> 1646                Tlalpan           30.66            25.82              9.15
#> 1647                Tlalpan           24.35            38.09             16.12
#> 1648                Tlalpan           23.87            32.03              6.91
#> 1649                Tlalpan           28.49            25.63             38.47
#> 1650                Tlalpan            7.03            32.71              4.40
#> 1651                Tlalpan            2.59            19.13             12.50
#> 1652                Tlalpan           82.01            73.32             16.68
#> 1653                Tlalpan           29.17            29.17              5.76
#> 1654                Tlalpan            0.00             0.00              0.00
#> 1655                Tlalpan            0.00             0.40              1.07
#> 1656                Tlalpan           12.09             1.87             17.41
#> 1657                Tlalpan           23.69            66.37              0.00
#> 1658                Tlalpan            0.25             0.80              6.25
#> 1659                Tlalpan           47.82            25.31             31.37
#> 1660                Tlalpan            5.35             5.78              5.35
#> 1661                Tlalpan            0.00             0.00              0.00
#> 1662                Tlalpan            5.62             0.00              0.00
#> 1663                Tlalpan            0.00            12.75              0.31
#> 1664                Tlalpan            5.80            34.28              0.00
#> 1665                Tlalpan              NA               NA                NA
#> 1666                Tlalpan              NA               NA                NA
#> 1667                Tlalpan           12.25            24.83             23.72
#> 1668                Tlalpan           23.00            76.18             23.33
#> 1669                Tlalpan            1.07             5.24              0.15
#> 1670                Tlalpan           25.98            35.22             15.11
#> 1671                Tlalpan            1.99            17.84              1.05
#> 1672                Tlalpan           32.30            58.55             16.13
#> 1673                Tlalpan           10.54            32.94              3.66
#> 1674                Tlalpan            2.46             1.34              9.22
#> 1675                Tlalpan            0.00             0.00              3.44
#> 1676                Tlalpan           66.57            30.74             21.06
#> 1677                Tlalpan           19.88             7.10              0.00
#> 1678                Tlalpan           83.79            96.30             66.13
#> 1679                Tlalpan           40.71            56.51             39.29
#> 1680                Tlalpan           10.01            53.07             21.45
#> 1681                Tlalpan           58.18             5.52              7.40
#> 1682                Tlalpan           78.45            41.03             16.40
#> 1683                Tlalpan           58.79            55.78             24.96
#> 1684                Tlalpan           14.34            16.32              4.11
#> 1685                Tlalpan           85.48            67.55             22.88
#> 1686                Tlalpan           53.58            54.69             16.90
#> 1687                Tlalpan           41.44            38.94             15.97
#> 1688                Tlalpan           41.62            36.92             13.05
#> 1689                Tlalpan           81.54            42.76              9.91
#> 1690                Tlalpan            0.00             0.00              0.00
#> 1691                Tlalpan            0.00             0.00              0.00
#> 1692                Tlalpan           27.86            23.87              3.37
#> 1693                Tlalpan            9.47             0.00              0.00
#> 1694                Tlalpan            0.00             0.00              1.87
#> 1695                Tlalpan            0.00             0.50              3.15
#> 1696                Tlalpan            0.00             0.00              0.00
#> 1697                Tlalpan            0.00             0.00              1.90
#> 1698                Tlalpan            0.35             2.19              0.00
#> 1699                Tlalpan            0.00             1.44              0.74
#> 1700                Tlalpan            0.00             0.00              0.00
#> 1701                Tlalpan            9.93             0.00              9.93
#> 1702                Tlalpan           17.39            32.80              4.39
#> 1703                Tlalpan            0.00             0.00              0.00
#> 1704                Tlalpan           10.37            25.12             27.19
#> 1705                Tlalpan            0.00             0.00              0.00
#> 1706                Tlalpan           81.41            93.94             56.12
#> 1707                Tlalpan            0.00           100.00              0.00
#> 1708                Tlalpan           13.94           100.00             72.73
#> 1709                Tlalpan            3.67            82.26              0.00
#> 1710                Tlalpan           87.15           100.00             58.51
#> 1711                Tlalpan           97.67            97.26             86.81
#> 1712                Tlalpan           25.78            35.13             10.69
#> 1713                Tlalpan            0.00           100.00            100.00
#> 1714                Tlalpan          100.00           100.00            100.00
#> 1715                Tlalpan            7.36             7.06             10.88
#> 1716                Tlalpan            0.00             0.92             12.69
#> 1717                Tlalpan           13.91            18.75             12.22
#> 1718                Tlalpan           72.62            57.02              9.34
#> 1719                Tlalpan           11.50             2.75             13.22
#> 1720                Tlalpan              NA               NA                NA
#> 1721                Tlalpan            0.00             0.00              0.00
#> 1722                Tlalpan           15.48            11.95              0.27
#> 1723                Tlalpan            5.31             5.35              1.03
#> 1724                Tlalpan           36.24            81.79             80.49
#> 1725                Tlalpan           10.14            21.42              0.00
#> 1726                Tlalpan            0.00             0.00              0.00
#> 1727                Tlalpan           27.10            49.60              8.00
#> 1728                Tlalpan          100.00           100.00            100.00
#> 1729                Tlalpan           47.02            34.31             14.83
#> 1730                Tlalpan           22.59             7.60              6.62
#> 1731                Tlalpan           16.86             0.63              1.41
#> 1732                Tlalpan           16.52             4.29             10.89
#> 1733                Tlalpan            0.00             0.00              0.31
#> 1734                Tlalpan            1.25            18.30              8.32
#> 1735                Tlalpan            5.73             8.26              8.26
#> 1736                Tlalpan            5.45            36.44             39.48
#> 1737                Tlalpan           15.13            16.40             11.85
#> 1738                Tlalpan           12.94             2.15             11.91
#> 1739                Tlalpan           10.23            22.84              5.61
#> 1740                Tlalpan            0.00             0.00              0.00
#> 1741                Tlalpan            0.00             0.00              0.00
#> 1742                Tlalpan            0.00             0.00              0.00
#> 1743                Tlalpan            0.00             0.00              0.00
#> 1744                Tlalpan          100.00             0.00              0.00
#> 1745                Tlalpan            0.00             0.00              0.00
#> 1746                Tlalpan            4.35             2.68              1.74
#> 1747                Tlalpan           14.75            21.89              6.58
#> 1748                Tlalpan            6.98            12.27             13.77
#> 1749                Tlalpan            0.00            20.36             16.88
#> 1750                Tlalpan            0.00             0.00             10.67
#> 1751                Tlalpan            0.00             0.00             12.13
#> 1752                Tlalpan            0.00             0.00              0.00
#> 1753                Tlalpan            0.00             0.00              0.00
#> 1754                Tlalpan            0.00             0.00              1.20
#> 1755                Tlalpan            3.78             0.00              0.00
#> 1756                Tlalpan            0.00             0.00              0.00
#> 1757                Tlalpan            0.00             0.00             11.59
#> 1758                Tlalpan            0.23             0.00              0.00
#> 1759                Tlalpan            0.00             0.00              0.00
#> 1760                Tlalpan           20.17             0.00              0.00
#> 1761                Tlalpan            0.00             0.00              0.00
#> 1762                Tlalpan            0.00             0.00              0.00
#> 1763                Tlalpan            0.00             0.00              0.00
#> 1764                Tlalpan            0.00             0.00              0.00
#> 1765                Tlalpan            0.00             0.00              0.00
#> 1766                Tlalpan            0.00             3.12              0.00
#> 1767                Tlalpan            0.00             0.00              0.00
#> 1768                Tlalpan            0.00             0.00              8.35
#> 1769                Tlalpan            0.97             0.97              2.57
#> 1770                Tlalpan            0.00             0.00              0.00
#> 1771                Tlalpan            0.00             0.72              3.85
#> 1772                Tlalpan            0.00             0.00              0.87
#> 1773                Tlalpan            3.79             0.00              6.08
#> 1774                Tlalpan            0.00             0.00              0.00
#> 1775                Tlalpan              NA               NA                NA
#> 1776             Xochimilco            0.00             8.69              5.59
#> 1777             Xochimilco           74.42            74.42             56.01
#> 1778             Xochimilco           51.56            48.91              4.26
#> 1779             Xochimilco            0.00             0.00              0.00
#> 1780             Xochimilco            6.11             5.27              5.79
#> 1781             Xochimilco           37.01            29.04             24.13
#> 1782             Xochimilco            1.28             0.00              1.28
#> 1783             Xochimilco            0.00             0.00              7.85
#> 1784             Xochimilco            3.25            12.96              2.40
#> 1785             Xochimilco            8.25            15.94             19.66
#> 1786             Xochimilco            0.00             0.00             93.81
#> 1787             Xochimilco           48.65           100.00             48.65
#> 1788             Xochimilco              NA               NA                NA
#> 1789             Xochimilco           87.49           100.00             20.57
#> 1790             Xochimilco           15.91            22.31             41.84
#> 1791             Xochimilco            0.21            17.89             39.23
#> 1792             Xochimilco           14.29            16.03             30.42
#> 1793             Xochimilco            0.00             1.18              9.76
#> 1794             Xochimilco            9.40             5.79             12.79
#> 1795             Xochimilco            7.00             2.52              0.00
#> 1796             Xochimilco           14.83            12.73              2.99
#> 1797             Xochimilco            2.04             0.00              1.01
#> 1798             Xochimilco            0.00             0.00              0.00
#> 1799             Xochimilco           54.77            74.72             25.97
#> 1800             Xochimilco          100.00           100.00            100.00
#> 1801             Xochimilco            7.39             7.39             12.33
#> 1802             Xochimilco            0.00             0.00              2.01
#> 1803             Xochimilco            0.00             0.00              5.34
#> 1804             Xochimilco            3.08             5.66              4.23
#> 1805             Xochimilco            0.17             8.76              2.85
#> 1806             Xochimilco            0.48             0.00              0.24
#> 1807             Xochimilco           18.90            12.00             18.90
#> 1808             Xochimilco           23.22             0.00              8.98
#> 1809             Xochimilco           31.74             0.00             31.74
#> 1810             Xochimilco            0.00             1.50              3.97
#> 1811             Xochimilco            4.55             0.99             12.70
#> 1812             Xochimilco            0.76             0.87              1.49
#> 1813             Xochimilco            0.00             0.00              3.02
#> 1814             Xochimilco            0.00             0.19              0.00
#> 1815             Xochimilco            0.82             0.00              2.06
#> 1816             Xochimilco            0.61             0.47              6.31
#> 1817             Xochimilco            0.00             0.00             11.83
#> 1818             Xochimilco            0.00             0.54              6.82
#> 1819             Xochimilco            0.00             0.00              0.00
#> 1820             Xochimilco           75.12            75.12             75.12
#> 1821             Xochimilco            1.30             0.09              0.00
#> 1822             Xochimilco            0.00             4.54              0.00
#> 1823             Xochimilco            3.60             1.74              1.61
#> 1824             Xochimilco            2.25             0.00              2.98
#> 1825             Xochimilco            0.00             4.42              2.40
#> 1826             Xochimilco            2.80             2.94              2.01
#> 1827             Xochimilco            0.00             0.00              0.00
#> 1828             Xochimilco            0.00             0.00              8.97
#> 1829             Xochimilco            2.25             0.00              0.00
#> 1830             Xochimilco            0.00             0.00              1.62
#> 1831             Xochimilco            0.00             0.00              1.03
#> 1832             Xochimilco            0.11             0.00              0.00
#> 1833             Xochimilco            0.00             0.00              0.00
#> 1834             Xochimilco            0.00             0.00              0.00
#> 1835             Xochimilco            0.00             0.00              0.00
#> 1836             Xochimilco           10.55             1.80              0.67
#> 1837             Xochimilco            5.50             0.00              4.83
#> 1838             Xochimilco            0.00             0.00              0.00
#> 1839             Xochimilco            0.00             0.00              0.00
#> 1840             Xochimilco            0.00             0.00              0.00
#> 1841             Xochimilco            0.00             0.00              0.00
#> 1842             Xochimilco            0.00             0.00              0.00
#> 1843             Xochimilco            0.00             0.00              1.47
#> 1844             Xochimilco           26.30             0.00              0.00
#> 1845             Xochimilco            0.00             2.74              0.00
#> 1846             Xochimilco            0.00             0.02              1.11
#> 1847             Xochimilco            0.00             0.00              0.00
#> 1848             Xochimilco            0.00             0.00             39.46
#> 1849             Xochimilco            5.58            10.42             27.43
#> 1850             Xochimilco           23.89            29.49              8.67
#> 1851             Xochimilco           10.77            20.45              0.00
#> 1852             Xochimilco            0.00             0.00              0.78
#> 1853             Xochimilco            0.00             0.00              0.78
#> 1854             Xochimilco            0.00             0.00              5.14
#> 1855             Xochimilco            0.00             1.41              5.59
#> 1856             Xochimilco            0.00             0.00              3.90
#> 1857             Xochimilco            4.52             0.00              4.40
#> 1858             Xochimilco            0.57             0.00              3.98
#> 1859             Xochimilco            0.00             0.00              0.74
#> 1860             Xochimilco            0.00             0.00              1.77
#> 1861             Xochimilco           33.34            21.26             17.30
#> 1862             Xochimilco            0.66             0.00              4.34
#> 1863             Xochimilco            0.16             3.70              0.90
#> 1864             Xochimilco            0.00             0.00              0.00
#> 1865             Xochimilco           13.08            38.28             21.05
#> 1866             Xochimilco           17.37            44.85             10.98
#> 1867             Xochimilco           27.52            68.63             13.25
#> 1868             Xochimilco            0.00           100.00            100.00
#> 1869             Xochimilco            7.87            53.72              7.84
#> 1870             Xochimilco           54.55            54.55             54.55
#> 1871             Xochimilco            0.00             7.08              0.00
#> 1872             Xochimilco            0.00             0.00              2.23
#> 1873             Xochimilco            0.00             0.00              1.34
#> 1874             Xochimilco            4.36             0.91              3.28
#> 1875             Xochimilco           28.70            28.08             11.74
#> 1876             Xochimilco           95.18           100.00              4.82
#> 1877             Xochimilco            0.00             0.00              0.31
#> 1878             Xochimilco            0.00             0.00              0.34
#> 1879             Xochimilco           38.01            91.05             19.39
#> 1880             Xochimilco           21.58            75.97              2.21
#> 1881             Xochimilco            0.00             0.00              0.00
#> 1882             Xochimilco            0.00             0.00              0.00
#> 1883             Xochimilco            0.00             0.00              0.00
#> 1884             Xochimilco            0.00             0.00              0.00
#> 1885             Xochimilco            3.93             0.00              0.00
#> 1886             Xochimilco            0.00             0.00             13.94
#> 1887             Xochimilco            2.46             0.00              2.46
#> 1888             Xochimilco            0.49             0.00              0.49
#> 1889             Xochimilco            0.00             0.00              0.00
#> 1890             Xochimilco            0.00             0.00              0.00
#> 1891             Xochimilco            0.00             0.00              0.00
#> 1892             Xochimilco            0.00             0.00              0.00
#> 1893             Xochimilco            1.82             0.00              0.00
#> 1894             Xochimilco            0.00             0.00              0.00
#> 1895             Xochimilco            0.00             0.00              0.00
#> 1896             Xochimilco            0.00             0.00              0.00
#> 1897             Xochimilco            0.00             0.00              0.00
#> 1898          Benito Juárez           70.04           100.00             70.15
#> 1899          Benito Juárez           60.97           100.00             37.11
#> 1900          Benito Juárez           82.89           100.00             32.15
#> 1901          Benito Juárez           66.46            87.19             23.62
#> 1902          Benito Juárez           52.30           100.00             17.39
#> 1903          Benito Juárez           60.31            89.99             59.60
#> 1904          Benito Juárez           74.62           100.00             87.29
#> 1905          Benito Juárez           72.70           100.00            100.00
#> 1906          Benito Juárez           73.25           100.00             96.12
#> 1907          Benito Juárez            5.26           100.00             42.40
#> 1908          Benito Juárez           94.62           100.00             82.65
#> 1909          Benito Juárez          100.00           100.00             88.86
#> 1910          Benito Juárez           91.88            94.66             95.84
#> 1911          Benito Juárez           84.87           100.00             39.32
#> 1912          Benito Juárez           54.95           100.00              0.00
#> 1913          Benito Juárez           90.12           100.00             84.67
#> 1914          Benito Juárez           75.98           100.00             45.95
#> 1915          Benito Juárez           27.93            65.98             14.75
#> 1916          Benito Juárez           91.64            93.38             18.18
#> 1917          Benito Juárez           86.55            84.56             11.04
#> 1918          Benito Juárez           89.48           100.00              3.80
#> 1919          Benito Juárez           94.50           100.00             15.71
#> 1920          Benito Juárez           82.94            76.89              9.05
#> 1921          Benito Juárez           48.42            78.62             54.70
#> 1922          Benito Juárez           41.56            75.08             27.27
#> 1923          Benito Juárez           91.77            96.76             53.55
#> 1924          Benito Juárez           86.02            96.20             42.94
#> 1925          Benito Juárez           87.88            94.70             78.49
#> 1926          Benito Juárez           92.66           100.00              4.48
#> 1927          Benito Juárez           70.86            84.51             94.18
#> 1928          Benito Juárez           81.26           100.00             48.45
#> 1929          Benito Juárez           77.32           100.00             44.68
#> 1930          Benito Juárez           64.72            91.18              9.97
#> 1931          Benito Juárez           93.44            75.39             96.99
#> 1932          Benito Juárez           86.41           100.00             17.83
#> 1933          Benito Juárez          100.00           100.00             31.06
#> 1934          Benito Juárez           90.36           100.00             47.06
#> 1935          Benito Juárez           83.65           100.00              7.56
#> 1936          Benito Juárez           77.63            79.73              9.66
#> 1937          Benito Juárez           71.45            93.46             47.55
#> 1938          Benito Juárez           82.86            82.86             71.57
#> 1939          Benito Juárez           85.26           100.00             97.24
#> 1940          Benito Juárez           63.77            99.43             28.51
#> 1941          Benito Juárez           80.29           100.00             69.85
#> 1942          Benito Juárez          100.00           100.00            100.00
#> 1943          Benito Juárez           97.82           100.00            100.00
#> 1944          Benito Juárez           71.23           100.00             70.08
#> 1945          Benito Juárez           65.43            75.34             13.65
#> 1946          Benito Juárez           46.87            79.56             55.60
#> 1947          Benito Juárez           64.17            73.22             72.16
#> 1948          Benito Juárez           74.51           100.00             22.09
#> 1949          Benito Juárez           83.93            95.62             18.10
#> 1950          Benito Juárez           89.14           100.00             23.96
#> 1951          Benito Juárez           43.60            63.98             38.13
#> 1952          Benito Juárez           55.30           100.00             72.99
#> 1953          Benito Juárez           49.75            61.59             33.02
#> 1954          Benito Juárez           68.13           100.00             36.95
#> 1955          Benito Juárez          100.00           100.00              5.37
#> 1956          Benito Juárez           65.37            88.69             75.51
#> 1957          Benito Juárez           75.84            91.21             24.98
#> 1958          Benito Juárez           83.28            85.78             19.12
#> 1959          Benito Juárez           95.23           100.00             65.70
#> 1960          Benito Juárez           82.20            95.34             48.51
#> 1961          Benito Juárez           65.68            93.00             17.18
#> 1962          Benito Juárez           28.37            67.97             39.06
#> 1963          Benito Juárez           87.18           100.00              0.00
#> 1964          Benito Juárez           67.61            78.73             42.06
#> 1965          Benito Juárez           28.86            68.19             21.79
#> 1966          Benito Juárez           68.78            81.44             53.67
#> 1967          Benito Juárez           37.02            72.95             33.82
#> 1968          Benito Juárez           57.31           100.00             49.41
#> 1969          Benito Juárez           70.57           100.00             36.64
#> 1970          Benito Juárez           85.10           100.00             33.54
#> 1971          Benito Juárez           80.78            86.09             15.24
#> 1972          Benito Juárez           96.29           100.00             38.72
#> 1973          Benito Juárez           64.99            77.14             11.80
#> 1974          Benito Juárez           74.27            92.21             23.48
#> 1975          Benito Juárez           87.90           100.00             20.82
#> 1976          Benito Juárez           67.15            78.44             27.41
#> 1977          Benito Juárez           76.54            83.56              5.60
#> 1978          Benito Juárez           64.80            66.49             45.08
#> 1979          Benito Juárez           97.54           100.00              0.00
#> 1980          Benito Juárez           21.22            29.52             26.56
#> 1981          Benito Juárez           38.87            98.11             45.77
#> 1982          Benito Juárez           95.65           100.00             14.25
#> 1983          Benito Juárez           77.79            83.19             40.75
#> 1984          Benito Juárez           97.59            85.39             15.26
#> 1985          Benito Juárez           68.99            78.68             43.82
#> 1986          Benito Juárez           96.61           100.00             86.05
#> 1987          Benito Juárez           71.16            91.47             47.19
#> 1988          Benito Juárez           92.62            95.07             28.04
#> 1989          Benito Juárez           47.33            74.86             20.26
#> 1990          Benito Juárez           66.60            67.55             24.64
#> 1991          Benito Juárez           62.79           100.00             40.36
#> 1992          Benito Juárez           35.68             1.88             42.07
#> 1993          Benito Juárez            0.00           100.00             40.43
#> 1994          Benito Juárez           54.36           100.00             11.50
#> 1995          Benito Juárez           59.66            93.63             30.62
#> 1996          Benito Juárez           79.89            90.08             88.16
#> 1997          Benito Juárez           78.57           100.00             26.88
#> 1998          Benito Juárez           92.82           100.00             21.02
#> 1999          Benito Juárez           92.25            95.70             23.78
#> 2000             Cuauhtémoc          100.00           100.00             47.43
#> 2001             Cuauhtémoc           57.19            82.03            100.00
#> 2002             Cuauhtémoc          100.00           100.00             24.54
#> 2003             Cuauhtémoc           18.12            31.98             31.41
#> 2004             Cuauhtémoc           83.33           100.00             37.50
#> 2005             Cuauhtémoc           80.11           100.00             80.78
#> 2006             Cuauhtémoc           69.12            97.30             41.02
#> 2007             Cuauhtémoc           71.32            78.24             44.65
#> 2008             Cuauhtémoc          100.00           100.00            100.00
#> 2009             Cuauhtémoc           87.09            91.75             41.84
#> 2010             Cuauhtémoc          100.00           100.00             59.00
#> 2011             Cuauhtémoc           63.73            95.21             45.10
#> 2012             Cuauhtémoc          100.00           100.00            100.00
#> 2013             Cuauhtémoc           97.76           100.00             13.80
#> 2014             Cuauhtémoc           77.76            77.76             55.14
#> 2015             Cuauhtémoc           31.36            71.63             42.56
#> 2016             Cuauhtémoc           75.28            86.09             63.08
#> 2017             Cuauhtémoc           34.50            81.26             70.13
#> 2018             Cuauhtémoc              NA               NA                NA
#> 2019             Cuauhtémoc              NA               NA                NA
#> 2020             Cuauhtémoc              NA               NA                NA
#> 2021             Cuauhtémoc              NA               NA                NA
#> 2022             Cuauhtémoc              NA               NA                NA
#> 2023             Cuauhtémoc            0.00             0.00              0.00
#> 2024             Cuauhtémoc            0.00             0.00              0.00
#> 2025             Cuauhtémoc            0.00             0.00              0.00
#> 2026             Cuauhtémoc              NA               NA                NA
#> 2027             Cuauhtémoc              NA               NA                NA
#> 2028             Cuauhtémoc              NA               NA                NA
#> 2029             Cuauhtémoc              NA               NA                NA
#> 2030             Cuauhtémoc              NA               NA                NA
#> 2031             Cuauhtémoc              NA               NA                NA
#> 2032             Cuauhtémoc           53.60           100.00             71.77
#> 2033             Cuauhtémoc           22.34           100.00             66.90
#> 2034             Cuauhtémoc            9.43            98.89             40.19
#> 2035             Cuauhtémoc              NA               NA                NA
#> 2036             Cuauhtémoc              NA               NA                NA
#> 2037             Cuauhtémoc              NA               NA                NA
#> 2038             Cuauhtémoc          100.00             0.00            100.00
#> 2039             Cuauhtémoc            0.00             0.00            100.00
#> 2040             Cuauhtémoc              NA               NA                NA
#> 2041             Cuauhtémoc          100.00             0.00            100.00
#> 2042             Cuauhtémoc              NA               NA                NA
#> 2043             Cuauhtémoc              NA               NA                NA
#> 2044             Cuauhtémoc              NA               NA                NA
#> 2045             Cuauhtémoc           44.68            70.10             84.99
#> 2046             Cuauhtémoc           41.21            89.95            100.00
#> 2047             Cuauhtémoc           81.48            89.72             63.34
#> 2048             Cuauhtémoc           91.90           100.00             34.12
#> 2049             Cuauhtémoc          100.00            98.82             71.97
#> 2050             Cuauhtémoc           66.51           100.00             22.67
#> 2051             Cuauhtémoc           38.61            87.67             55.62
#> 2052             Cuauhtémoc           43.74            73.14             81.66
#> 2053             Cuauhtémoc           27.83            97.20             64.96
#> 2054             Cuauhtémoc           72.23            95.52             48.74
#> 2055             Cuauhtémoc           84.45           100.00             62.84
#> 2056             Cuauhtémoc           66.72           100.00             47.26
#> 2057             Cuauhtémoc           34.28           100.00             45.42
#> 2058             Cuauhtémoc           79.77            84.97             70.52
#> 2059             Cuauhtémoc           76.49           100.00             61.43
#> 2060             Cuauhtémoc           63.50            95.19             43.82
#> 2061             Cuauhtémoc            0.00           100.00             13.89
#> 2062             Cuauhtémoc           51.47            95.22             72.18
#> 2063             Cuauhtémoc           28.66            89.46             85.84
#> 2064             Cuauhtémoc            8.85           100.00             67.13
#> 2065             Cuauhtémoc            0.00            96.03             27.75
#> 2066             Cuauhtémoc           94.53           100.00             82.20
#> 2067             Cuauhtémoc          100.00           100.00             73.00
#> 2068             Cuauhtémoc           66.17            81.15             67.59
#> 2069             Cuauhtémoc           70.95            76.65             49.29
#> 2070             Cuauhtémoc           51.68            70.10             67.50
#> 2071             Cuauhtémoc           96.38            98.05             56.82
#> 2072             Cuauhtémoc           88.62           100.00             49.86
#> 2073             Cuauhtémoc           19.10            96.13             42.31
#> 2074             Cuauhtémoc           49.77            65.81             91.10
#> 2075             Cuauhtémoc            8.08            41.15            100.00
#> 2076             Cuauhtémoc           26.93            79.41             68.22
#> 2077             Cuauhtémoc            3.49           100.00             91.77
#> 2078             Cuauhtémoc           88.30           100.00             88.34
#> 2079             Cuauhtémoc           91.79           100.00             91.79
#> 2080             Cuauhtémoc           23.42            49.37            100.00
#> 2081             Cuauhtémoc           83.82            96.51             72.65
#> 2082             Cuauhtémoc           63.52           100.00             56.97
#> 2083             Cuauhtémoc          100.00            92.12             74.54
#> 2084             Cuauhtémoc           82.99           100.00             77.16
#> 2085             Cuauhtémoc           67.22           100.00             30.08
#> 2086             Cuauhtémoc           36.40            98.90             89.08
#> 2087             Cuauhtémoc           64.40            58.53             91.20
#> 2088             Cuauhtémoc          100.00            26.66             98.54
#> 2089             Cuauhtémoc           25.59            94.40             76.91
#> 2090             Cuauhtémoc           17.34            88.45             98.77
#> 2091             Cuauhtémoc          100.00           100.00             35.85
#> 2092             Cuauhtémoc           85.78            97.28             27.48
#> 2093             Cuauhtémoc           79.30            81.24             98.06
#> 2094             Cuauhtémoc           86.72            68.56            100.00
#> 2095             Cuauhtémoc           35.87            81.60             81.60
#> 2096             Cuauhtémoc           94.47            98.45            100.00
#> 2097             Cuauhtémoc           67.90            71.85            100.00
#> 2098             Cuauhtémoc           93.42           100.00            100.00
#> 2099             Cuauhtémoc           53.94            86.86             80.19
#> 2100             Cuauhtémoc           59.12            94.89             48.37
#> 2101             Cuauhtémoc          100.00           100.00            100.00
#> 2102             Cuauhtémoc           18.93            89.98             92.13
#> 2103             Cuauhtémoc           93.09           100.00             89.76
#> 2104             Cuauhtémoc           76.72           100.00             77.81
#> 2105             Cuauhtémoc           73.04            73.04             73.04
#> 2106             Cuauhtémoc           89.97            96.46             79.49
#> 2107             Cuauhtémoc          100.00           100.00            100.00
#> 2108             Cuauhtémoc           97.36           100.00             90.08
#> 2109             Cuauhtémoc           99.57            93.82             70.94
#> 2110             Cuauhtémoc           89.17            95.70             95.70
#> 2111             Cuauhtémoc           95.22           100.00             98.16
#> 2112             Cuauhtémoc           55.83            72.10             72.85
#> 2113             Cuauhtémoc           86.71           100.00             41.57
#> 2114             Cuauhtémoc           70.03            76.15             53.20
#> 2115             Cuauhtémoc           92.76            90.03             44.05
#> 2116             Cuauhtémoc           89.65            91.18             77.40
#> 2117             Cuauhtémoc          100.00           100.00             72.06
#> 2118             Cuauhtémoc          100.00           100.00             92.62
#> 2119             Cuauhtémoc           91.52           100.00             96.96
#> 2120             Cuauhtémoc           26.19            26.19             26.19
#> 2121             Cuauhtémoc           48.16            78.59             79.12
#> 2122             Cuauhtémoc           67.61           100.00             93.56
#> 2123             Cuauhtémoc           85.88            91.85             71.43
#> 2124             Cuauhtémoc           59.97           100.00             10.06
#> 2125             Cuauhtémoc           65.89           100.00             39.24
#> 2126             Cuauhtémoc           78.16           100.00             30.68
#> 2127             Cuauhtémoc           79.86            95.76             62.31
#> 2128             Cuauhtémoc           95.81            95.01            100.00
#> 2129             Cuauhtémoc           97.73           100.00             89.66
#> 2130             Cuauhtémoc          100.00           100.00             92.49
#> 2131             Cuauhtémoc          100.00            93.70             80.43
#> 2132             Cuauhtémoc           70.89            80.67             62.14
#> 2133             Cuauhtémoc           81.96           100.00             63.83
#> 2134             Cuauhtémoc           81.35           100.00             95.96
#> 2135             Cuauhtémoc           82.08            92.53             99.18
#> 2136             Cuauhtémoc            0.00             0.00            100.00
#> 2137             Cuauhtémoc           31.59            53.94             43.39
#> 2138             Cuauhtémoc           36.27           100.00             64.65
#> 2139             Cuauhtémoc           94.08           100.00             80.46
#> 2140             Cuauhtémoc           92.51           100.00             93.79
#> 2141             Cuauhtémoc          100.00            95.02            100.00
#> 2142             Cuauhtémoc           85.19           100.00             99.16
#> 2143             Cuauhtémoc           41.22           100.00             89.59
#> 2144             Cuauhtémoc           68.69            93.86             67.30
#> 2145             Cuauhtémoc           94.99           100.00            100.00
#> 2146             Cuauhtémoc           58.21            79.37             81.64
#> 2147             Cuauhtémoc           90.01           100.00             55.08
#> 2148             Cuauhtémoc           93.04            97.74             59.17
#> 2149             Cuauhtémoc           87.36           100.00             49.92
#> 2150             Cuauhtémoc           66.54            98.09             39.83
#> 2151             Cuauhtémoc           48.46           100.00             95.65
#> 2152             Cuauhtémoc           92.86           100.00            100.00
#> 2153         Miguel Hidalgo          100.00             0.00            100.00
#> 2154         Miguel Hidalgo            0.00             2.24             60.24
#> 2155         Miguel Hidalgo            0.00           100.00              0.00
#> 2156         Miguel Hidalgo           39.77            78.01             29.76
#> 2157         Miguel Hidalgo           45.33            87.23             54.69
#> 2158         Miguel Hidalgo           65.47            76.38             34.98
#> 2159         Miguel Hidalgo           58.78            63.53             54.37
#> 2160         Miguel Hidalgo            4.49           100.00            100.00
#> 2161         Miguel Hidalgo              NA               NA                NA
#> 2162         Miguel Hidalgo           32.26            32.73              9.74
#> 2163         Miguel Hidalgo           55.54            60.82             28.46
#> 2164         Miguel Hidalgo           71.40            75.54             28.94
#> 2165         Miguel Hidalgo           70.38            75.20             51.61
#> 2166         Miguel Hidalgo           15.62            41.50             30.72
#> 2167         Miguel Hidalgo           48.61           100.00             60.97
#> 2168         Miguel Hidalgo           54.94            62.97             22.24
#> 2169         Miguel Hidalgo           89.21            93.72             23.69
#> 2170         Miguel Hidalgo           56.02            86.76             11.20
#> 2171         Miguel Hidalgo              NA               NA                NA
#> 2172         Miguel Hidalgo           74.86           100.00             66.49
#> 2173         Miguel Hidalgo           63.20            85.72             44.76
#> 2174         Miguel Hidalgo            0.00             0.00              0.00
#> 2175         Miguel Hidalgo           46.43           100.00              0.00
#> 2176         Miguel Hidalgo           28.79            29.20              7.06
#> 2177         Miguel Hidalgo           23.22            20.91             38.13
#> 2178         Miguel Hidalgo           41.72            34.07             19.04
#> 2179         Miguel Hidalgo           78.12           100.00              0.67
#> 2180         Miguel Hidalgo           83.49            89.31             34.66
#> 2181         Miguel Hidalgo              NA               NA                NA
#> 2182         Miguel Hidalgo              NA               NA                NA
#> 2183         Miguel Hidalgo            0.00           100.00              0.00
#> 2184         Miguel Hidalgo           15.43            85.43             38.29
#> 2185         Miguel Hidalgo           20.00            64.29             20.00
#> 2186         Miguel Hidalgo           58.50            69.54             36.96
#> 2187         Miguel Hidalgo           36.19            41.32             19.39
#> 2188         Miguel Hidalgo           37.80            87.29             37.41
#> 2189         Miguel Hidalgo           59.62            67.07             68.37
#> 2190         Miguel Hidalgo           85.26           100.00             57.95
#> 2191         Miguel Hidalgo            0.00           100.00             99.03
#> 2192         Miguel Hidalgo              NA               NA                NA
#> 2193         Miguel Hidalgo           12.22            45.37             26.00
#> 2194         Miguel Hidalgo           96.00            91.89             33.86
#> 2195         Miguel Hidalgo           70.92            84.92             42.19
#> 2196         Miguel Hidalgo           83.92            75.17             40.91
#> 2197         Miguel Hidalgo           81.73            94.65             67.17
#> 2198         Miguel Hidalgo           50.93            93.53             21.37
#> 2199         Miguel Hidalgo           54.53            75.97             89.33
#> 2200         Miguel Hidalgo           14.52            14.52              9.90
#> 2201         Miguel Hidalgo              NA               NA                NA
#> 2202         Miguel Hidalgo            0.00           100.00            100.00
#> 2203         Miguel Hidalgo           59.71           100.00             32.40
#> 2204         Miguel Hidalgo          100.00           100.00            100.00
#> 2205         Miguel Hidalgo           81.85            93.18             57.08
#> 2206         Miguel Hidalgo          100.00           100.00              0.00
#> 2207         Miguel Hidalgo          100.00           100.00             47.83
#> 2208         Miguel Hidalgo           80.26           100.00             35.27
#> 2209         Miguel Hidalgo          100.00           100.00            100.00
#> 2210         Miguel Hidalgo           68.50           100.00             53.63
#> 2211         Miguel Hidalgo           73.88           100.00             60.87
#> 2212         Miguel Hidalgo           88.45           100.00             44.95
#> 2213         Miguel Hidalgo           94.63           100.00             24.45
#> 2214         Miguel Hidalgo          100.00           100.00             62.54
#> 2215         Miguel Hidalgo           89.05           100.00             37.33
#> 2216         Miguel Hidalgo           65.10           100.00             74.07
#> 2217         Miguel Hidalgo           89.85           100.00              8.06
#> 2218         Miguel Hidalgo           55.01           100.00              9.28
#> 2219         Miguel Hidalgo           59.45           100.00             45.29
#> 2220         Miguel Hidalgo           20.19            88.85              6.77
#> 2221         Miguel Hidalgo          100.00           100.00             67.79
#> 2222         Miguel Hidalgo           92.78           100.00             21.20
#> 2223         Miguel Hidalgo          100.00           100.00             59.31
#> 2224         Miguel Hidalgo           87.35           100.00             21.76
#> 2225         Miguel Hidalgo           97.33           100.00             30.60
#> 2226         Miguel Hidalgo           96.12            96.12             31.39
#> 2227         Miguel Hidalgo            0.00            44.14             39.34
#> 2228         Miguel Hidalgo           10.91            77.89              0.00
#> 2229         Miguel Hidalgo           33.62            91.10             26.39
#> 2230         Miguel Hidalgo          100.00           100.00              6.67
#> 2231         Miguel Hidalgo           17.09           100.00             80.14
#> 2232         Miguel Hidalgo          100.00           100.00              0.00
#> 2233         Miguel Hidalgo           90.89            99.83              7.29
#> 2234         Miguel Hidalgo           52.80            77.73             44.45
#> 2235         Miguel Hidalgo           85.41            87.03             59.46
#> 2236         Miguel Hidalgo           85.55            85.55             56.94
#> 2237         Miguel Hidalgo           58.57           100.00             15.64
#> 2238         Miguel Hidalgo           90.03            84.35              5.40
#> 2239         Miguel Hidalgo           57.73            86.26             19.00
#> 2240         Miguel Hidalgo           84.57           100.00             73.55
#> 2241         Miguel Hidalgo          100.00           100.00              0.00
#> 2242         Miguel Hidalgo           88.14           100.00             84.49
#> 2243         Miguel Hidalgo          100.00           100.00             52.56
#> 2244         Miguel Hidalgo           77.27            92.67             27.45
#> 2245         Miguel Hidalgo           39.16            92.81             87.75
#> 2246         Miguel Hidalgo          100.00           100.00              0.00
#> 2247         Miguel Hidalgo            0.00             3.40             34.72
#> 2248         Miguel Hidalgo           82.79            82.91             31.90
#> 2249         Miguel Hidalgo           38.27            56.03              9.41
#> 2250         Miguel Hidalgo           75.14           100.00             16.27
#> 2251         Miguel Hidalgo           68.04           100.00             24.29
#> 2252         Miguel Hidalgo           63.95           100.00             13.54
#> 2253         Miguel Hidalgo          100.00           100.00            100.00
#> 2254         Miguel Hidalgo              NA               NA                NA
#> 2255         Miguel Hidalgo           72.33            61.97             16.94
#> 2256         Miguel Hidalgo           51.45            46.67             13.29
#> 2257         Miguel Hidalgo           36.18            78.42             43.19
#> 2258         Miguel Hidalgo           60.89            71.88             23.07
#> 2259         Miguel Hidalgo           56.41            70.47             27.83
#> 2260         Miguel Hidalgo           83.73            89.72             41.18
#> 2261         Miguel Hidalgo           31.69            70.91             36.10
#> 2262         Miguel Hidalgo           45.43            70.51             10.57
#> 2263         Miguel Hidalgo           27.98            76.41             49.53
#> 2264         Miguel Hidalgo           94.01           100.00             65.76
#> 2265         Miguel Hidalgo           60.29           100.00             25.41
#> 2266         Miguel Hidalgo           77.84            85.20             60.57
#> 2267         Miguel Hidalgo           29.53            73.12             12.48
#> 2268         Miguel Hidalgo           30.74           100.00             34.75
#> 2269         Miguel Hidalgo           27.57            31.96             14.22
#> 2270         Miguel Hidalgo              NA               NA                NA
#> 2271         Miguel Hidalgo           53.16            54.59              0.00
#> 2272         Miguel Hidalgo           51.51            33.14              2.82
#> 2273         Miguel Hidalgo           39.69            42.59             15.63
#> 2274         Miguel Hidalgo            4.37            14.32              2.19
#> 2275         Miguel Hidalgo           56.38            60.30             11.03
#> 2276         Miguel Hidalgo           27.18            15.85              5.61
#> 2277         Miguel Hidalgo           24.41            46.02             24.41
#> 2278         Miguel Hidalgo           40.21            40.21              2.36
#> 2279         Miguel Hidalgo           24.91            45.36             18.92
#> 2280         Miguel Hidalgo           83.06            86.68             77.67
#> 2281         Miguel Hidalgo              NA               NA                NA
#> 2282         Miguel Hidalgo              NA               NA                NA
#> 2283    Venustiano Carranza           38.08            97.63             61.78
#> 2284    Venustiano Carranza           27.97            67.19             39.59
#> 2285    Venustiano Carranza           76.74           100.00             58.72
#> 2286    Venustiano Carranza           71.22            86.83             24.65
#> 2287    Venustiano Carranza           72.99           100.00             52.16
#> 2288    Venustiano Carranza           97.48           100.00             50.74
#> 2289    Venustiano Carranza           85.32            95.01             22.71
#> 2290    Venustiano Carranza           92.75           100.00              5.94
#> 2291    Venustiano Carranza           84.29           100.00             42.81
#> 2292    Venustiano Carranza           98.17           100.00             22.35
#> 2293    Venustiano Carranza           92.80            98.73             19.36
#> 2294    Venustiano Carranza           59.68            92.93              9.64
#> 2295    Venustiano Carranza              NA               NA                NA
#> 2296    Venustiano Carranza              NA               NA                NA
#> 2297    Venustiano Carranza           64.79           100.00             45.29
#> 2298    Venustiano Carranza           85.06            86.10             58.18
#> 2299    Venustiano Carranza           92.13           100.00             72.89
#> 2300    Venustiano Carranza           63.14            98.00             36.99
#> 2301    Venustiano Carranza           85.41            88.97             56.42
#> 2302    Venustiano Carranza           82.05           100.00             54.77
#> 2303    Venustiano Carranza           62.29            93.17             32.79
#> 2304    Venustiano Carranza           44.34            85.75             66.95
#> 2305    Venustiano Carranza           75.86            98.06             32.88
#> 2306    Venustiano Carranza           84.51           100.00             62.33
#> 2307    Venustiano Carranza          100.00           100.00            100.00
#> 2308    Venustiano Carranza          100.00           100.00             77.82
#> 2309    Venustiano Carranza           92.04           100.00             92.77
#> 2310    Venustiano Carranza           71.64            97.63             54.21
#> 2311    Venustiano Carranza           99.16           100.00             11.29
#> 2312    Venustiano Carranza           52.80            79.82             58.47
#> 2313    Venustiano Carranza           67.58           100.00             37.90
#> 2314    Venustiano Carranza           85.52            94.47             27.04
#> 2315    Venustiano Carranza           64.99            91.93             35.44
#> 2316    Venustiano Carranza           51.86            53.31              1.46
#> 2317    Venustiano Carranza           69.12            84.82             21.12
#> 2318    Venustiano Carranza           95.18           100.00             51.35
#> 2319    Venustiano Carranza           30.47            92.36             40.61
#> 2320    Venustiano Carranza           49.53            92.12              6.17
#> 2321    Venustiano Carranza           42.10            93.35             56.13
#> 2322    Venustiano Carranza           59.80           100.00             50.36
#> 2323    Venustiano Carranza            8.77           100.00             22.09
#> 2324    Venustiano Carranza           74.81            97.66             68.74
#> 2325    Venustiano Carranza           75.75            88.09             76.67
#> 2326    Venustiano Carranza           89.10           100.00             56.54
#> 2327    Venustiano Carranza           78.33           100.00              0.91
#> 2328    Venustiano Carranza           78.76            94.40             53.07
#> 2329    Venustiano Carranza           61.31            90.20              9.37
#> 2330    Venustiano Carranza           33.61            99.93              2.39
#> 2331    Venustiano Carranza            9.10           100.00             48.29
#> 2332    Venustiano Carranza           29.50           100.00             76.29
#> 2333    Venustiano Carranza            0.00             0.00              0.00
#> 2334    Venustiano Carranza           56.55            72.54              4.45
#> 2335    Venustiano Carranza           88.52            91.06             12.18
#> 2336    Venustiano Carranza           84.48           100.00             10.67
#> 2337    Venustiano Carranza           82.12            96.42             38.27
#> 2338    Venustiano Carranza           76.59            86.32              0.11
#> 2339    Venustiano Carranza            0.00            88.89             37.07
#> 2340    Venustiano Carranza           17.34            65.50             51.48
#> 2341    Venustiano Carranza          100.00           100.00            100.00
#> 2342    Venustiano Carranza              NA               NA                NA
#> 2343    Venustiano Carranza           20.28            58.55             33.16
#> 2344    Venustiano Carranza           77.44            95.15             10.14
#> 2345    Venustiano Carranza           87.15           100.00             16.40
#> 2346    Venustiano Carranza           96.39            96.39             30.97
#> 2347    Venustiano Carranza           77.75            97.05             29.54
#> 2348    Venustiano Carranza           85.82            91.40             53.37
#> 2349    Venustiano Carranza           75.45           100.00              9.15
#> 2350    Venustiano Carranza            0.00            97.83             15.22
#> 2351    Venustiano Carranza            7.09           100.00             16.82
#> 2352    Venustiano Carranza          100.00           100.00            100.00
#> 2353    Venustiano Carranza           91.84           100.00             79.33
#> 2354    Venustiano Carranza           31.91            82.29             14.66
#> 2355    Venustiano Carranza           19.85            85.39             41.57
#> 2356    Venustiano Carranza              NA               NA                NA
#> 2357    Venustiano Carranza           30.15            48.69             23.97
#> 2358    Venustiano Carranza           11.95            95.60              0.00
#> 2359    Venustiano Carranza           26.17            96.34              8.07
#> 2360    Venustiano Carranza           74.37            94.44             47.21
#> 2361    Venustiano Carranza           97.51           100.00             48.26
#> 2362    Venustiano Carranza           64.98           100.00              8.44
#> 2363    Venustiano Carranza           53.57           100.00             16.91
#> 2364    Venustiano Carranza            1.77           100.00              3.92
#> 2365    Venustiano Carranza           39.92           100.00             12.33
#> 2366    Venustiano Carranza           83.45           100.00             18.09
#> 2367    Venustiano Carranza           38.95            88.30              9.28
#> 2368    Venustiano Carranza           75.12            92.82             17.97
#> 2369    Venustiano Carranza            1.79             9.01              1.56
#> 2370    Venustiano Carranza            4.67            37.43             26.00
#> 2371    Venustiano Carranza           52.96           100.00             12.21
#> 2372    Venustiano Carranza           23.04            26.96             24.15
#> 2373    Venustiano Carranza            7.65           100.00            100.00
#> 2374    Venustiano Carranza            0.00             0.00              0.00
#> 2375    Venustiano Carranza              NA               NA                NA
#> 2376    Venustiano Carranza           11.49            75.00              3.89
#> 2377    Venustiano Carranza           67.49           100.00             71.81
#> 2378    Venustiano Carranza           20.47           100.00             12.31
#> 2379    Venustiano Carranza           52.17            54.48             39.95
#> 2380    Venustiano Carranza           31.39            75.47             12.06
#> 2381    Venustiano Carranza           47.42            75.46             28.04
#> 2382    Venustiano Carranza           77.05           100.00             14.35
#> 2383    Venustiano Carranza           77.43           100.00             14.00
#> 2384    Venustiano Carranza           87.76            99.91             26.46
#> 2385    Venustiano Carranza           88.46            82.28             11.01
#> 2386    Venustiano Carranza           33.83            96.99             11.49
#> 2387    Venustiano Carranza           45.24            78.91             21.56
#> 2388    Venustiano Carranza           69.56            69.08             27.65
#> 2389    Venustiano Carranza            0.00             3.38              8.99
#> 2390    Venustiano Carranza            2.67             0.00              8.02
#> 2391    Venustiano Carranza           21.49            27.74             13.11
#> 2392    Venustiano Carranza           51.69            61.76             39.59
#> 2393    Venustiano Carranza           38.80           100.00             12.30
#> 2394    Venustiano Carranza           23.03           100.00             36.10
#> 2395    Venustiano Carranza           19.87            46.51             31.50
#> 2396    Venustiano Carranza            5.42            27.23              5.42
#> 2397    Venustiano Carranza            0.00             0.00              0.00
#> 2398    Venustiano Carranza           39.71            48.78              6.47
#> 2399    Venustiano Carranza           60.89            96.33              9.34
#> 2400    Venustiano Carranza           90.61           100.00              4.28
#> 2401    Venustiano Carranza          100.00           100.00             14.92
#> 2402    Venustiano Carranza           50.52           100.00              4.88
#> 2403    Venustiano Carranza           89.23           100.00             12.90
#> 2404    Venustiano Carranza           48.16           100.00             17.59
#> 2405    Venustiano Carranza           87.86            96.41             34.42
#> 2406    Venustiano Carranza           76.32           100.00            100.00
#> 2407    Venustiano Carranza           74.02            99.78              4.32
#> 2408    Venustiano Carranza           70.26           100.00              0.25
#> 2409    Venustiano Carranza           75.86            93.88             43.30
#> 2410    Venustiano Carranza           63.18           100.00             39.93
#> 2411    Venustiano Carranza           57.58           100.00              6.13
#> 2412    Venustiano Carranza            0.00             0.00             42.16
#> 2413    Venustiano Carranza           53.67            89.76             57.69
#> 2414    Venustiano Carranza           86.43           100.00             36.35
#> 2415    Venustiano Carranza           40.26            78.43             12.03
#> 2416    Venustiano Carranza           65.24            79.08             37.91
#> 2417    Venustiano Carranza           28.45            46.03              9.45
#> 2418    Venustiano Carranza           29.34            11.63             13.84
#> 2419    Venustiano Carranza           22.95            28.41             46.23
#> 2420    Venustiano Carranza            0.00            34.04             34.04
#> 2421    Venustiano Carranza           44.92            58.33             46.61
#> 2422    Venustiano Carranza           67.31            85.04             83.30
#> 2423    Venustiano Carranza           54.30           100.00             54.30
#> 2424    Venustiano Carranza              NA               NA                NA
#> 2425    Venustiano Carranza           97.30            97.30             97.30
#> 2426    Venustiano Carranza           37.82            75.91             64.43
#> 2427    Venustiano Carranza            0.00             0.00             74.71
#> 2428    Venustiano Carranza            0.00             0.00              0.00
#> 2429    Venustiano Carranza            0.00             0.37              0.37
#> 2430    Venustiano Carranza            0.00             6.22              0.00
#> 2431    Venustiano Carranza              NA               NA                NA
#> 2432    Venustiano Carranza              NA               NA                NA
#> 2433    Venustiano Carranza           50.43            88.96              6.15
#>      pct_pob_transporte_colectivo
#> 1                           49.39
#> 2                           57.14
#> 3                           30.43
#> 4                           12.32
#> 5                            0.26
#> 6                            0.00
#> 7                           85.23
#> 8                           99.88
#> 9                           97.55
#> 10                          28.76
#> 11                          66.38
#> 12                           5.22
#> 13                          44.50
#> 14                          82.28
#> 15                          47.71
#> 16                          81.93
#> 17                          67.48
#> 18                          78.54
#> 19                          74.90
#> 20                           0.87
#> 21                          48.33
#> 22                         100.00
#> 23                          67.68
#> 24                          54.81
#> 25                          80.44
#> 26                          77.96
#> 27                          21.77
#> 28                          34.95
#> 29                          61.46
#> 30                          43.65
#> 31                          68.33
#> 32                          77.35
#> 33                          52.70
#> 34                          56.16
#> 35                          27.47
#> 36                          86.05
#> 37                          88.27
#> 38                          94.73
#> 39                          69.24
#> 40                          78.79
#> 41                          37.43
#> 42                          68.45
#> 43                          85.32
#> 44                          71.99
#> 45                          49.36
#> 46                          94.27
#> 47                          17.33
#> 48                          35.36
#> 49                          64.33
#> 50                          18.60
#> 51                          44.08
#> 52                          57.23
#> 53                          76.29
#> 54                          60.78
#> 55                          50.19
#> 56                          59.87
#> 57                          72.99
#> 58                          75.26
#> 59                          56.25
#> 60                          59.30
#> 61                          31.71
#> 62                          83.72
#> 63                          41.89
#> 64                          88.83
#> 65                          36.60
#> 66                          31.27
#> 67                          49.90
#> 68                          70.89
#> 69                          11.25
#> 70                          72.75
#> 71                          52.73
#> 72                          94.08
#> 73                          84.47
#> 74                          71.62
#> 75                          39.17
#> 76                             NA
#> 77                             NA
#> 78                             NA
#> 79                         100.00
#> 80                          80.77
#> 81                             NA
#> 82                          24.62
#> 83                           1.69
#> 84                          44.50
#> 85                         100.00
#> 86                          68.97
#> 87                          90.30
#> 88                          72.93
#> 89                          22.30
#> 90                          60.01
#> 91                          69.35
#> 92                          70.47
#> 93                         100.00
#> 94                         100.00
#> 95                          63.48
#> 96                         100.00
#> 97                           0.00
#> 98                             NA
#> 99                             NA
#> 100                         52.04
#> 101                        100.00
#> 102                            NA
#> 103                            NA
#> 104                         47.39
#> 105                         44.10
#> 106                         52.80
#> 107                         58.99
#> 108                         59.38
#> 109                         95.12
#> 110                         44.46
#> 111                         11.89
#> 112                         83.74
#> 113                         99.96
#> 114                         57.39
#> 115                         23.13
#> 116                         79.69
#> 117                         67.42
#> 118                         47.82
#> 119                         45.57
#> 120                         49.04
#> 121                         53.64
#> 122                         68.53
#> 123                          2.39
#> 124                          3.38
#> 125                         75.24
#> 126                         57.89
#> 127                            NA
#> 128                         62.72
#> 129                         24.98
#> 130                         70.72
#> 131                         95.21
#> 132                         90.70
#> 133                        100.00
#> 134                         90.87
#> 135                         47.33
#> 136                         24.99
#> 137                          2.96
#> 138                            NA
#> 139                        100.00
#> 140                            NA
#> 141                        100.00
#> 142                         10.40
#> 143                         31.76
#> 144                         63.15
#> 145                         58.83
#> 146                         42.32
#> 147                         23.04
#> 148                         69.99
#> 149                         52.96
#> 150                          0.00
#> 151                         29.39
#> 152                          0.00
#> 153                         43.67
#> 154                         60.71
#> 155                         80.53
#> 156                         71.48
#> 157                         54.68
#> 158                         41.49
#> 159                        100.00
#> 160                         79.38
#> 161                         64.61
#> 162                         74.75
#> 163                         88.48
#> 164                         72.65
#> 165                         82.69
#> 166                         77.61
#> 167                         57.43
#> 168                         52.68
#> 169                         91.84
#> 170                         46.06
#> 171                         71.17
#> 172                         86.31
#> 173                         74.71
#> 174                        100.00
#> 175                         83.89
#> 176                         14.79
#> 177                         25.67
#> 178                         68.14
#> 179                         69.21
#> 180                         57.15
#> 181                         58.48
#> 182                         49.06
#> 183                        100.00
#> 184                         81.34
#> 185                          6.23
#> 186                         95.27
#> 187                         62.13
#> 188                         13.52
#> 189                         40.64
#> 190                         46.40
#> 191                         15.18
#> 192                         45.93
#> 193                         32.88
#> 194                         13.92
#> 195                         68.99
#> 196                         20.89
#> 197                         37.35
#> 198                         28.36
#> 199                          0.00
#> 200                         76.47
#> 201                         78.54
#> 202                         75.60
#> 203                         64.45
#> 204                         29.19
#> 205                         37.25
#> 206                         53.57
#> 207                         41.79
#> 208                         41.05
#> 209                         78.68
#> 210                         90.24
#> 211                         29.02
#> 212                         65.88
#> 213                         81.09
#> 214                         56.91
#> 215                         72.22
#> 216                        100.00
#> 217                         77.14
#> 218                          0.00
#> 219                          0.00
#> 220                         30.08
#> 221                          6.29
#> 222                         60.29
#> 223                        100.00
#> 224                         58.03
#> 225                          9.91
#> 226                         58.82
#> 227                        100.00
#> 228                            NA
#> 229                         99.70
#> 230                         86.13
#> 231                        100.00
#> 232                         17.17
#> 233                         77.68
#> 234                        100.00
#> 235                        100.00
#> 236                            NA
#> 237                        100.00
#> 238                          0.00
#> 239                        100.00
#> 240                          0.00
#> 241                          7.94
#> 242                         34.40
#> 243                            NA
#> 244                        100.00
#> 245                          8.50
#> 246                         79.80
#> 247                         46.00
#> 248                         33.64
#> 249                        100.00
#> 250                        100.00
#> 251                         61.36
#> 252                         36.54
#> 253                            NA
#> 254                         55.50
#> 255                          0.00
#> 256                         57.02
#> 257                         60.53
#> 258                        100.00
#> 259                        100.00
#> 260                         65.89
#> 261                         80.75
#> 262                         67.33
#> 263                         63.71
#> 264                         91.33
#> 265                         79.59
#> 266                         86.07
#> 267                         85.03
#> 268                         53.51
#> 269                         91.72
#> 270                         78.48
#> 271                         81.32
#> 272                         50.19
#> 273                         19.33
#> 274                         64.47
#> 275                         82.48
#> 276                         60.92
#> 277                         93.98
#> 278                         91.18
#> 279                         72.85
#> 280                         26.35
#> 281                         53.29
#> 282                         87.49
#> 283                        100.00
#> 284                         50.03
#> 285                         62.27
#> 286                         87.93
#> 287                         51.70
#> 288                         96.60
#> 289                         66.94
#> 290                         97.95
#> 291                         44.81
#> 292                         69.38
#> 293                         56.10
#> 294                         38.37
#> 295                         86.30
#> 296                         19.45
#> 297                         69.72
#> 298                         49.62
#> 299                        100.00
#> 300                         28.31
#> 301                        100.00
#> 302                         39.12
#> 303                         11.96
#> 304                         22.14
#> 305                         63.24
#> 306                         10.79
#> 307                          9.92
#> 308                         71.13
#> 309                        100.00
#> 310                         85.71
#> 311                            NA
#> 312                          0.00
#> 313                         15.52
#> 314                         57.96
#> 315                         24.96
#> 316                          0.00
#> 317                         59.05
#> 318                         49.67
#> 319                         77.86
#> 320                          2.51
#> 321                          0.00
#> 322                         62.89
#> 323                         90.05
#> 324                         91.07
#> 325                         76.37
#> 326                         85.00
#> 327                         45.52
#> 328                        100.00
#> 329                         60.00
#> 330                          0.00
#> 331                        100.00
#> 332                         53.35
#> 333                         59.29
#> 334                         44.21
#> 335                         66.49
#> 336                         42.23
#> 337                         13.74
#> 338                            NA
#> 339                        100.00
#> 340                         80.45
#> 341                         75.15
#> 342                         50.36
#> 343                         75.40
#> 344                            NA
#> 345                         28.57
#> 346                         11.96
#> 347                         93.75
#> 348                        100.00
#> 349                         33.89
#> 350                          8.92
#> 351                          0.00
#> 352                          5.90
#> 353                          0.00
#> 354                         14.86
#> 355                         77.34
#> 356                         20.50
#> 357                         77.42
#> 358                         44.80
#> 359                         79.35
#> 360                            NA
#> 361                        100.00
#> 362                            NA
#> 363                            NA
#> 364                            NA
#> 365                         62.64
#> 366                         66.13
#> 367                         85.72
#> 368                         90.30
#> 369                         35.26
#> 370                         29.74
#> 371                         51.24
#> 372                          5.48
#> 373                         71.20
#> 374                        100.00
#> 375                         17.44
#> 376                         47.91
#> 377                         10.84
#> 378                            NA
#> 379                            NA
#> 380                         29.87
#> 381                         32.92
#> 382                          0.00
#> 383                         61.60
#> 384                         81.03
#> 385                         52.05
#> 386                         35.75
#> 387                          0.00
#> 388                          0.00
#> 389                         81.75
#> 390                         28.24
#> 391                         46.21
#> 392                         70.30
#> 393                         56.42
#> 394                         62.96
#> 395                          8.23
#> 396                          0.00
#> 397                        100.00
#> 398                         88.04
#> 399                         98.43
#> 400                         58.44
#> 401                         48.11
#> 402                          6.30
#> 403                          0.00
#> 404                         89.55
#> 405                         15.27
#> 406                         34.46
#> 407                         90.19
#> 408                         44.35
#> 409                         54.37
#> 410                         91.84
#> 411                         78.85
#> 412                         78.60
#> 413                        100.00
#> 414                        100.00
#> 415                         77.79
#> 416                         59.96
#> 417                         75.32
#> 418                        100.00
#> 419                          0.78
#> 420                         17.64
#> 421                          2.32
#> 422                         18.26
#> 423                         60.71
#> 424                         56.27
#> 425                         21.46
#> 426                         48.33
#> 427                         88.73
#> 428                         71.58
#> 429                         76.36
#> 430                         84.60
#> 431                        100.00
#> 432                        100.00
#> 433                         37.01
#> 434                         71.43
#> 435                          0.22
#> 436                         30.58
#> 437                         14.48
#> 438                        100.00
#> 439                         81.04
#> 440                         48.48
#> 441                         86.10
#> 442                         67.86
#> 443                         75.71
#> 444                         93.98
#> 445                         29.52
#> 446                         34.63
#> 447                         58.06
#> 448                         45.49
#> 449                         65.55
#> 450                        100.00
#> 451                         67.49
#> 452                         45.00
#> 453                         69.80
#> 454                         80.83
#> 455                         34.21
#> 456                         81.08
#> 457                         74.30
#> 458                         64.15
#> 459                         54.86
#> 460                         88.41
#> 461                        100.00
#> 462                        100.00
#> 463                         54.65
#> 464                         53.08
#> 465                         54.49
#> 466                         54.90
#> 467                         44.00
#> 468                        100.00
#> 469                         57.26
#> 470                         50.84
#> 471                         74.77
#> 472                         85.74
#> 473                         47.62
#> 474                         67.11
#> 475                         76.58
#> 476                         69.64
#> 477                          6.89
#> 478                        100.00
#> 479                        100.00
#> 480                         71.04
#> 481                         62.73
#> 482                         57.58
#> 483                         72.89
#> 484                         25.13
#> 485                         96.56
#> 486                         71.36
#> 487                         51.08
#> 488                         41.77
#> 489                         78.76
#> 490                         58.29
#> 491                         73.13
#> 492                          0.00
#> 493                         45.30
#> 494                         79.44
#> 495                         66.93
#> 496                         16.57
#> 497                         11.02
#> 498                         28.42
#> 499                         77.01
#> 500                         25.63
#> 501                         64.31
#> 502                         24.47
#> 503                         83.59
#> 504                         76.92
#> 505                         77.63
#> 506                         58.50
#> 507                         55.44
#> 508                         66.42
#> 509                         37.56
#> 510                         46.22
#> 511                         36.90
#> 512                         54.56
#> 513                         72.38
#> 514                         36.25
#> 515                         48.35
#> 516                         28.60
#> 517                         15.33
#> 518                          0.00
#> 519                         36.23
#> 520                         41.71
#> 521                         67.05
#> 522                         43.04
#> 523                         57.72
#> 524                         51.50
#> 525                         33.06
#> 526                         70.13
#> 527                          8.55
#> 528                         76.25
#> 529                         35.86
#> 530                         64.98
#> 531                         78.30
#> 532                         88.50
#> 533                         80.36
#> 534                         34.41
#> 535                         21.79
#> 536                         24.81
#> 537                         33.96
#> 538                          0.00
#> 539                          0.00
#> 540                          0.03
#> 541                          0.00
#> 542                          0.00
#> 543                         97.60
#> 544                         27.91
#> 545                         94.92
#> 546                         61.05
#> 547                         63.55
#> 548                         51.44
#> 549                         57.86
#> 550                         29.47
#> 551                        100.00
#> 552                         30.36
#> 553                         62.75
#> 554                         15.01
#> 555                         60.92
#> 556                          0.00
#> 557                         54.70
#> 558                         14.18
#> 559                         56.23
#> 560                         59.04
#> 561                         49.77
#> 562                        100.00
#> 563                          1.27
#> 564                            NA
#> 565                         66.47
#> 566                         60.68
#> 567                         79.28
#> 568                         58.01
#> 569                          0.00
#> 570                            NA
#> 571                            NA
#> 572                         39.89
#> 573                         49.27
#> 574                         68.69
#> 575                         60.67
#> 576                         67.89
#> 577                         10.44
#> 578                         75.05
#> 579                          0.00
#> 580                         37.45
#> 581                         96.46
#> 582                         19.17
#> 583                         24.25
#> 584                            NA
#> 585                          7.90
#> 586                        100.00
#> 587                         53.15
#> 588                         18.98
#> 589                         59.37
#> 590                         17.84
#> 591                        100.00
#> 592                         24.41
#> 593                         13.75
#> 594                         31.25
#> 595                         13.89
#> 596                         82.52
#> 597                         24.71
#> 598                         91.50
#> 599                         94.90
#> 600                         79.97
#> 601                         49.33
#> 602                         97.05
#> 603                        100.00
#> 604                         94.08
#> 605                         58.87
#> 606                         93.37
#> 607                            NA
#> 608                            NA
#> 609                         99.88
#> 610                         83.57
#> 611                        100.00
#> 612                         89.15
#> 613                         95.53
#> 614                         79.75
#> 615                        100.00
#> 616                         99.93
#> 617                         91.54
#> 618                         92.57
#> 619                         88.15
#> 620                         89.69
#> 621                          0.19
#> 622                        100.00
#> 623                         90.73
#> 624                         69.56
#> 625                         96.99
#> 626                         81.18
#> 627                         99.39
#> 628                         58.95
#> 629                         68.43
#> 630                         62.36
#> 631                         85.36
#> 632                         76.99
#> 633                         28.27
#> 634                         61.75
#> 635                         64.09
#> 636                         52.52
#> 637                        100.00
#> 638                        100.00
#> 639                        100.00
#> 640                        100.00
#> 641                         91.89
#> 642                        100.00
#> 643                         72.98
#> 644                         54.12
#> 645                         60.20
#> 646                         45.33
#> 647                         57.92
#> 648                         56.12
#> 649                         31.37
#> 650                         68.84
#> 651                         83.13
#> 652                         12.71
#> 653                         82.76
#> 654                         20.92
#> 655                         38.41
#> 656                         39.04
#> 657                         64.43
#> 658                         22.88
#> 659                         76.92
#> 660                         27.49
#> 661                         86.33
#> 662                         70.67
#> 663                         59.39
#> 664                        100.00
#> 665                         51.54
#> 666                         40.02
#> 667                        100.00
#> 668                         64.83
#> 669                        100.00
#> 670                         55.22
#> 671                         69.70
#> 672                         44.89
#> 673                         81.54
#> 674                         93.65
#> 675                         96.35
#> 676                         84.39
#> 677                        100.00
#> 678                         60.18
#> 679                         30.77
#> 680                          0.00
#> 681                         79.09
#> 682                         83.00
#> 683                         93.19
#> 684                        100.00
#> 685                         33.44
#> 686                          9.06
#> 687                         55.80
#> 688                         54.80
#> 689                         29.25
#> 690                         45.07
#> 691                         81.90
#> 692                         44.84
#> 693                         48.42
#> 694                         62.20
#> 695                         99.15
#> 696                         84.51
#> 697                        100.00
#> 698                         70.41
#> 699                         90.73
#> 700                         29.13
#> 701                        100.00
#> 702                         14.53
#> 703                          0.00
#> 704                         21.90
#> 705                         81.01
#> 706                         75.62
#> 707                         88.83
#> 708                         80.41
#> 709                         74.87
#> 710                         93.60
#> 711                         10.11
#> 712                        100.00
#> 713                         74.63
#> 714                         19.02
#> 715                          6.36
#> 716                         97.05
#> 717                         27.56
#> 718                         88.91
#> 719                         93.42
#> 720                          9.86
#> 721                         29.96
#> 722                         98.98
#> 723                            NA
#> 724                         64.77
#> 725                         87.42
#> 726                        100.00
#> 727                         12.10
#> 728                            NA
#> 729                         20.35
#> 730                         18.30
#> 731                         43.54
#> 732                         93.94
#> 733                         83.64
#> 734                         52.21
#> 735                         48.44
#> 736                         82.55
#> 737                         29.32
#> 738                         79.55
#> 739                        100.00
#> 740                         59.61
#> 741                         43.67
#> 742                         18.62
#> 743                         48.18
#> 744                         54.50
#> 745                         97.79
#> 746                         60.89
#> 747                         44.36
#> 748                         81.81
#> 749                         73.10
#> 750                         97.50
#> 751                         51.72
#> 752                          0.00
#> 753                         70.00
#> 754                         42.38
#> 755                         26.83
#> 756                         55.02
#> 757                         51.80
#> 758                         40.68
#> 759                         34.08
#> 760                        100.00
#> 761                         87.62
#> 762                        100.00
#> 763                         86.65
#> 764                         74.92
#> 765                         77.29
#> 766                         76.28
#> 767                         20.16
#> 768                         43.42
#> 769                         37.80
#> 770                         51.95
#> 771                         71.96
#> 772                          8.62
#> 773                         17.63
#> 774                         90.98
#> 775                         71.07
#> 776                         97.59
#> 777                         45.69
#> 778                         48.69
#> 779                         95.31
#> 780                          6.79
#> 781                        100.00
#> 782                         61.76
#> 783                         40.33
#> 784                         52.06
#> 785                         32.21
#> 786                         94.30
#> 787                         91.96
#> 788                         68.08
#> 789                         54.99
#> 790                         10.88
#> 791                         86.78
#> 792                         39.22
#> 793                          6.52
#> 794                         21.94
#> 795                         17.45
#> 796                         94.89
#> 797                         20.36
#> 798                         25.66
#> 799                         25.54
#> 800                         59.30
#> 801                         89.96
#> 802                          0.00
#> 803                         59.33
#> 804                         74.20
#> 805                        100.00
#> 806                         42.51
#> 807                         32.76
#> 808                         40.52
#> 809                         74.11
#> 810                         47.15
#> 811                         38.71
#> 812                         45.96
#> 813                            NA
#> 814                         69.58
#> 815                         69.72
#> 816                         71.55
#> 817                          3.88
#> 818                         86.24
#> 819                         68.24
#> 820                         16.29
#> 821                         15.55
#> 822                         36.44
#> 823                         53.98
#> 824                          0.00
#> 825                          0.00
#> 826                          0.00
#> 827                         32.28
#> 828                          8.23
#> 829                         65.67
#> 830                            NA
#> 831                         37.94
#> 832                         91.12
#> 833                         72.12
#> 834                         91.57
#> 835                        100.00
#> 836                         56.32
#> 837                         75.90
#> 838                         61.48
#> 839                         30.72
#> 840                         41.39
#> 841                         48.05
#> 842                         97.59
#> 843                         54.17
#> 844                         80.28
#> 845                         66.49
#> 846                         66.24
#> 847                         29.74
#> 848                         36.62
#> 849                         29.26
#> 850                          5.99
#> 851                         76.78
#> 852                         28.25
#> 853                         85.09
#> 854                         74.61
#> 855                         99.10
#> 856                         96.01
#> 857                         71.88
#> 858                         50.37
#> 859                          3.59
#> 860                          6.79
#> 861                         23.17
#> 862                         60.61
#> 863                         61.71
#> 864                        100.00
#> 865                         92.83
#> 866                         62.24
#> 867                         14.29
#> 868                         65.82
#> 869                         21.16
#> 870                         51.88
#> 871                         35.35
#> 872                         11.06
#> 873                         64.68
#> 874                         87.89
#> 875                         97.27
#> 876                          4.91
#> 877                         23.89
#> 878                         64.44
#> 879                         23.36
#> 880                         66.15
#> 881                         21.02
#> 882                         11.78
#> 883                          7.96
#> 884                         22.24
#> 885                         86.73
#> 886                         62.73
#> 887                         26.40
#> 888                         67.49
#> 889                         47.57
#> 890                         44.01
#> 891                         25.60
#> 892                         27.01
#> 893                         24.60
#> 894                         13.18
#> 895                         54.04
#> 896                         15.52
#> 897                          4.55
#> 898                         22.12
#> 899                         55.10
#> 900                         74.84
#> 901                         64.40
#> 902                         12.02
#> 903                         36.34
#> 904                         61.48
#> 905                         73.36
#> 906                         79.96
#> 907                         34.47
#> 908                         53.24
#> 909                          0.00
#> 910                         82.67
#> 911                          0.00
#> 912                         67.18
#> 913                         76.57
#> 914                         80.65
#> 915                         73.96
#> 916                         71.75
#> 917                         68.47
#> 918                         82.15
#> 919                         56.81
#> 920                         29.48
#> 921                          7.40
#> 922                         47.63
#> 923                         71.11
#> 924                         45.88
#> 925                         51.53
#> 926                         34.68
#> 927                         51.94
#> 928                         42.34
#> 929                         22.09
#> 930                         64.44
#> 931                         57.37
#> 932                         32.32
#> 933                         33.52
#> 934                         45.93
#> 935                          8.01
#> 936                         69.16
#> 937                         90.11
#> 938                         78.38
#> 939                         85.53
#> 940                         43.98
#> 941                         64.81
#> 942                         48.60
#> 943                          7.15
#> 944                         49.94
#> 945                         78.56
#> 946                         50.30
#> 947                         85.20
#> 948                         85.61
#> 949                         34.59
#> 950                         64.67
#> 951                         52.75
#> 952                         59.77
#> 953                         71.67
#> 954                         59.89
#> 955                        100.00
#> 956                        100.00
#> 957                        100.00
#> 958                        100.00
#> 959                         97.37
#> 960                        100.00
#> 961                        100.00
#> 962                         34.74
#> 963                         88.44
#> 964                         92.55
#> 965                            NA
#> 966                         47.16
#> 967                         26.63
#> 968                          0.00
#> 969                          9.11
#> 970                         95.41
#> 971                         70.88
#> 972                         11.19
#> 973                         96.80
#> 974                         39.47
#> 975                         95.58
#> 976                         10.00
#> 977                         20.82
#> 978                         18.73
#> 979                         60.33
#> 980                         71.60
#> 981                        100.00
#> 982                        100.00
#> 983                         86.32
#> 984                         17.22
#> 985                         25.24
#> 986                          9.47
#> 987                         42.27
#> 988                         63.58
#> 989                          0.97
#> 990                         84.96
#> 991                         56.61
#> 992                         76.45
#> 993                         61.03
#> 994                         61.47
#> 995                         48.59
#> 996                         67.14
#> 997                         18.59
#> 998                         59.35
#> 999                         83.60
#> 1000                        37.51
#> 1001                        22.49
#> 1002                       100.00
#> 1003                       100.00
#> 1004                         0.00
#> 1005                         0.00
#> 1006                        24.63
#> 1007                        27.41
#> 1008                       100.00
#> 1009                        19.36
#> 1010                        23.20
#> 1011                        36.88
#> 1012                        69.14
#> 1013                        53.09
#> 1014                        48.77
#> 1015                        54.12
#> 1016                        63.72
#> 1017                       100.00
#> 1018                        59.20
#> 1019                        34.31
#> 1020                        72.98
#> 1021                           NA
#> 1022                       100.00
#> 1023                        38.39
#> 1024                         6.25
#> 1025                        20.74
#> 1026                         1.85
#> 1027                        71.96
#> 1028                       100.00
#> 1029                       100.00
#> 1030                        28.18
#> 1031                       100.00
#> 1032                        37.67
#> 1033                       100.00
#> 1034                           NA
#> 1035                       100.00
#> 1036                           NA
#> 1037                           NA
#> 1038                           NA
#> 1039                           NA
#> 1040                       100.00
#> 1041                         0.00
#> 1042                           NA
#> 1043                           NA
#> 1044                        16.89
#> 1045                         0.00
#> 1046                           NA
#> 1047                           NA
#> 1048                        22.86
#> 1049                       100.00
#> 1050                        13.85
#> 1051                        51.53
#> 1052                        72.86
#> 1053                        67.09
#> 1054                        45.79
#> 1055                           NA
#> 1056                         0.00
#> 1057                        78.97
#> 1058                        11.83
#> 1059                        45.90
#> 1060                        60.77
#> 1061                        33.69
#> 1062                        54.43
#> 1063                           NA
#> 1064                       100.00
#> 1065                        95.71
#> 1066                       100.00
#> 1067                        21.13
#> 1068                        35.17
#> 1069                        39.34
#> 1070                        92.15
#> 1071                        32.58
#> 1072                        48.53
#> 1073                        42.43
#> 1074                        42.96
#> 1075                        34.16
#> 1076                        25.01
#> 1077                       100.00
#> 1078                        44.05
#> 1079                        71.68
#> 1080                        68.21
#> 1081                           NA
#> 1082                         0.06
#> 1083                           NA
#> 1084                           NA
#> 1085                         0.00
#> 1086                        18.08
#> 1087                       100.00
#> 1088                        27.01
#> 1089                        35.75
#> 1090                         4.11
#> 1091                        24.47
#> 1092                        66.61
#> 1093                        46.48
#> 1094                       100.00
#> 1095                         0.00
#> 1096                        33.15
#> 1097                        73.56
#> 1098                       100.00
#> 1099                        15.22
#> 1100                        75.81
#> 1101                        32.69
#> 1102                         8.58
#> 1103                        59.87
#> 1104                        46.28
#> 1105                        25.25
#> 1106                           NA
#> 1107                           NA
#> 1108                        78.17
#> 1109                         8.29
#> 1110                       100.00
#> 1111                           NA
#> 1112                         6.10
#> 1113                        54.91
#> 1114                        60.79
#> 1115                        27.56
#> 1116                         0.00
#> 1117                       100.00
#> 1118                       100.00
#> 1119                        15.24
#> 1120                        11.16
#> 1121                        52.31
#> 1122                        19.65
#> 1123                       100.00
#> 1124                       100.00
#> 1125                        66.98
#> 1126                       100.00
#> 1127                        61.95
#> 1128                        31.42
#> 1129                        30.20
#> 1130                       100.00
#> 1131                           NA
#> 1132                       100.00
#> 1133                        19.15
#> 1134                           NA
#> 1135                        50.06
#> 1136                        62.89
#> 1137                           NA
#> 1138                           NA
#> 1139                        83.82
#> 1140                        86.32
#> 1141                       100.00
#> 1142                        44.56
#> 1143                        66.83
#> 1144                           NA
#> 1145                           NA
#> 1146                           NA
#> 1147                       100.00
#> 1148                           NA
#> 1149                           NA
#> 1150                           NA
#> 1151                           NA
#> 1152                           NA
#> 1153                           NA
#> 1154                           NA
#> 1155                           NA
#> 1156                           NA
#> 1157                        57.43
#> 1158                       100.00
#> 1159                        91.58
#> 1160                        56.21
#> 1161                       100.00
#> 1162                       100.00
#> 1163                       100.00
#> 1164                        19.71
#> 1165                         0.00
#> 1166                           NA
#> 1167                       100.00
#> 1168                        68.98
#> 1169                         0.00
#> 1170                         0.00
#> 1171                        87.12
#> 1172                        39.68
#> 1173                         0.00
#> 1174                        39.69
#> 1175                        51.93
#> 1176                        37.96
#> 1177                        42.81
#> 1178                        15.72
#> 1179                        75.95
#> 1180                        84.45
#> 1181                        40.11
#> 1182                        33.92
#> 1183                        78.53
#> 1184                        77.10
#> 1185                        36.43
#> 1186                        56.88
#> 1187                        51.77
#> 1188                        67.25
#> 1189                        65.99
#> 1190                        49.61
#> 1191                        33.16
#> 1192                        83.78
#> 1193                        61.49
#> 1194                        20.67
#> 1195                        43.57
#> 1196                        59.16
#> 1197                        47.56
#> 1198                        24.38
#> 1199                        48.88
#> 1200                        38.79
#> 1201                        26.97
#> 1202                        42.65
#> 1203                        44.81
#> 1204                        13.79
#> 1205                        33.64
#> 1206                       100.00
#> 1207                        80.89
#> 1208                        24.82
#> 1209                        29.59
#> 1210                        23.44
#> 1211                        70.27
#> 1212                        40.48
#> 1213                        22.57
#> 1214                        25.25
#> 1215                         0.00
#> 1216                        29.48
#> 1217                        22.70
#> 1218                         4.54
#> 1219                        71.94
#> 1220                        38.79
#> 1221                         0.00
#> 1222                         0.00
#> 1223                        85.92
#> 1224                        64.08
#> 1225                        57.12
#> 1226                        65.22
#> 1227                        52.98
#> 1228                        89.39
#> 1229                       100.00
#> 1230                        67.65
#> 1231                        54.58
#> 1232                        56.12
#> 1233                        54.58
#> 1234                        28.26
#> 1235                         0.00
#> 1236                        22.67
#> 1237                        21.85
#> 1238                        41.16
#> 1239                         0.00
#> 1240                       100.00
#> 1241                        71.07
#> 1242                         0.00
#> 1243                        62.72
#> 1244                        80.86
#> 1245                        28.01
#> 1246                        41.48
#> 1247                         0.00
#> 1248                        42.49
#> 1249                        35.00
#> 1250                        23.61
#> 1251                        65.86
#> 1252                         6.34
#> 1253                        32.79
#> 1254                        48.54
#> 1255                        31.38
#> 1256                        23.00
#> 1257                         3.56
#> 1258                        48.49
#> 1259                        73.05
#> 1260                        95.93
#> 1261                        68.05
#> 1262                        52.53
#> 1263                        56.72
#> 1264                        73.01
#> 1265                        39.42
#> 1266                        14.02
#> 1267                        49.22
#> 1268                        79.83
#> 1269                        90.00
#> 1270                        55.49
#> 1271                        98.14
#> 1272                           NA
#> 1273                           NA
#> 1274                           NA
#> 1275                           NA
#> 1276                           NA
#> 1277                         0.00
#> 1278                        72.49
#> 1279                           NA
#> 1280                           NA
#> 1281                           NA
#> 1282                       100.00
#> 1283                        34.27
#> 1284                        37.74
#> 1285                        31.16
#> 1286                        12.77
#> 1287                        44.01
#> 1288                        41.82
#> 1289                        42.98
#> 1290                        48.36
#> 1291                        72.47
#> 1292                       100.00
#> 1293                        34.33
#> 1294                        70.22
#> 1295                        73.80
#> 1296                        34.72
#> 1297                        55.45
#> 1298                        35.38
#> 1299                         3.94
#> 1300                         6.83
#> 1301                        70.44
#> 1302                        53.34
#> 1303                        68.90
#> 1304                        98.01
#> 1305                        86.57
#> 1306                        63.73
#> 1307                        89.50
#> 1308                        71.92
#> 1309                        80.13
#> 1310                        90.03
#> 1311                        35.21
#> 1312                           NA
#> 1313                        16.00
#> 1314                        68.47
#> 1315                        43.41
#> 1316                        98.85
#> 1317                       100.00
#> 1318                           NA
#> 1319                       100.00
#> 1320                           NA
#> 1321                         0.00
#> 1322                       100.00
#> 1323                           NA
#> 1324                       100.00
#> 1325                           NA
#> 1326                           NA
#> 1327                           NA
#> 1328                       100.00
#> 1329                       100.00
#> 1330                        90.23
#> 1331                        62.86
#> 1332                        30.56
#> 1333                        80.91
#> 1334                         0.00
#> 1335                        67.51
#> 1336                        58.94
#> 1337                        42.23
#> 1338                        73.55
#> 1339                        35.25
#> 1340                        83.32
#> 1341                        65.26
#> 1342                        10.00
#> 1343                        40.34
#> 1344                         0.00
#> 1345                       100.00
#> 1346                        41.53
#> 1347                        16.27
#> 1348                        49.54
#> 1349                        53.86
#> 1350                        41.65
#> 1351                        91.22
#> 1352                         9.03
#> 1353                        10.59
#> 1354                        60.96
#> 1355                        75.96
#> 1356                        38.73
#> 1357                        80.45
#> 1358                        58.16
#> 1359                        48.35
#> 1360                        83.38
#> 1361                        30.16
#> 1362                        76.38
#> 1363                        39.82
#> 1364                        84.38
#> 1365                        17.12
#> 1366                        88.50
#> 1367                        36.37
#> 1368                        64.75
#> 1369                        62.08
#> 1370                        46.83
#> 1371                        15.77
#> 1372                        71.06
#> 1373                        12.10
#> 1374                        96.69
#> 1375                        53.85
#> 1376                        55.95
#> 1377                        51.00
#> 1378                        50.05
#> 1379                        54.50
#> 1380                        27.14
#> 1381                        22.00
#> 1382                       100.00
#> 1383                        15.13
#> 1384                        30.59
#> 1385                        41.32
#> 1386                        68.64
#> 1387                        56.40
#> 1388                        18.51
#> 1389                         0.00
#> 1390                         0.00
#> 1391                         6.70
#> 1392                        65.87
#> 1393                        19.70
#> 1394                        23.57
#> 1395                        29.56
#> 1396                        47.13
#> 1397                        12.73
#> 1398                        26.97
#> 1399                        61.18
#> 1400                        59.45
#> 1401                        49.29
#> 1402                        40.37
#> 1403                        94.15
#> 1404                        44.44
#> 1405                        47.73
#> 1406                        48.68
#> 1407                        10.36
#> 1408                        57.59
#> 1409                        76.78
#> 1410                       100.00
#> 1411                        25.36
#> 1412                           NA
#> 1413                        58.77
#> 1414                        42.08
#> 1415                        65.25
#> 1416                        86.72
#> 1417                        94.38
#> 1418                        25.97
#> 1419                        59.40
#> 1420                           NA
#> 1421                        90.53
#> 1422                        16.30
#> 1423                        38.79
#> 1424                        47.54
#> 1425                        36.03
#> 1426                        84.55
#> 1427                        49.14
#> 1428                        47.87
#> 1429                        44.07
#> 1430                        33.81
#> 1431                        91.72
#> 1432                       100.00
#> 1433                         0.00
#> 1434                        54.95
#> 1435                        83.04
#> 1436                        55.05
#> 1437                        59.60
#> 1438                        39.93
#> 1439                        28.24
#> 1440                        42.32
#> 1441                         0.00
#> 1442                        39.40
#> 1443                        48.28
#> 1444                        61.37
#> 1445                         0.00
#> 1446                        43.08
#> 1447                        15.71
#> 1448                        29.54
#> 1449                        36.41
#> 1450                        56.64
#> 1451                         0.00
#> 1452                        56.32
#> 1453                        65.22
#> 1454                       100.00
#> 1455                         0.00
#> 1456                           NA
#> 1457                       100.00
#> 1458                        51.10
#> 1459                        36.60
#> 1460                        46.45
#> 1461                        72.73
#> 1462                        20.17
#> 1463                        86.49
#> 1464                        35.73
#> 1465                        78.71
#> 1466                        67.29
#> 1467                        23.66
#> 1468                        45.81
#> 1469                        35.39
#> 1470                        53.15
#> 1471                        96.25
#> 1472                        72.65
#> 1473                        30.76
#> 1474                        36.94
#> 1475                        27.46
#> 1476                        38.11
#> 1477                        57.03
#> 1478                        24.32
#> 1479                        66.49
#> 1480                        25.63
#> 1481                        30.47
#> 1482                        74.63
#> 1483                        46.24
#> 1484                        47.46
#> 1485                        73.88
#> 1486                        44.85
#> 1487                        70.39
#> 1488                        76.52
#> 1489                        80.65
#> 1490                       100.00
#> 1491                        72.02
#> 1492                        39.57
#> 1493                        84.96
#> 1494                        77.76
#> 1495                        47.90
#> 1496                        70.47
#> 1497                        52.10
#> 1498                        20.39
#> 1499                        66.65
#> 1500                         3.31
#> 1501                        67.18
#> 1502                       100.00
#> 1503                        12.72
#> 1504                         0.00
#> 1505                        84.85
#> 1506                         0.00
#> 1507                        30.08
#> 1508                        28.72
#> 1509                        45.43
#> 1510                        46.49
#> 1511                        47.83
#> 1512                         0.00
#> 1513                           NA
#> 1514                        37.50
#> 1515                       100.00
#> 1516                        75.73
#> 1517                        24.30
#> 1518                         0.00
#> 1519                        75.67
#> 1520                        73.12
#> 1521                        34.33
#> 1522                        75.21
#> 1523                        58.69
#> 1524                       100.00
#> 1525                        87.21
#> 1526                        69.10
#> 1527                           NA
#> 1528                           NA
#> 1529                           NA
#> 1530                       100.00
#> 1531                       100.00
#> 1532                       100.00
#> 1533                       100.00
#> 1534                        32.29
#> 1535                        47.95
#> 1536                         6.06
#> 1537                        87.09
#> 1538                        34.18
#> 1539                         1.89
#> 1540                         2.33
#> 1541                        36.01
#> 1542                       100.00
#> 1543                        84.45
#> 1544                        55.89
#> 1545                        83.28
#> 1546                         0.00
#> 1547                        66.97
#> 1548                        33.47
#> 1549                         0.00
#> 1550                        56.59
#> 1551                        50.53
#> 1552                         0.00
#> 1553                        38.90
#> 1554                        17.55
#> 1555                        79.13
#> 1556                        50.64
#> 1557                         0.00
#> 1558                        68.80
#> 1559                       100.00
#> 1560                       100.00
#> 1561                         4.93
#> 1562                         0.00
#> 1563                        26.53
#> 1564                        17.75
#> 1565                        21.74
#> 1566                        66.91
#> 1567                           NA
#> 1568                        40.23
#> 1569                        67.66
#> 1570                        16.95
#> 1571                        50.03
#> 1572                           NA
#> 1573                           NA
#> 1574                           NA
#> 1575                        40.78
#> 1576                        82.35
#> 1577                        72.98
#> 1578                        28.79
#> 1579                        26.05
#> 1580                        82.29
#> 1581                        18.75
#> 1582                        43.03
#> 1583                        59.36
#> 1584                        44.46
#> 1585                        41.17
#> 1586                        50.81
#> 1587                        17.19
#> 1588                        80.39
#> 1589                        62.96
#> 1590                        51.55
#> 1591                        52.62
#> 1592                        26.84
#> 1593                        27.37
#> 1594                        98.21
#> 1595                        78.82
#> 1596                        76.33
#> 1597                        31.00
#> 1598                        37.22
#> 1599                        51.05
#> 1600                        20.29
#> 1601                        58.96
#> 1602                        31.75
#> 1603                        37.54
#> 1604                        75.91
#> 1605                       100.00
#> 1606                        16.44
#> 1607                        67.95
#> 1608                        47.34
#> 1609                        37.81
#> 1610                        66.43
#> 1611                        30.53
#> 1612                        24.12
#> 1613                        31.10
#> 1614                        22.66
#> 1615                         5.99
#> 1616                        39.61
#> 1617                        56.18
#> 1618                        53.41
#> 1619                        82.35
#> 1620                        71.94
#> 1621                        71.53
#> 1622                        43.36
#> 1623                        33.01
#> 1624                         0.00
#> 1625                        79.63
#> 1626                        84.27
#> 1627                        75.35
#> 1628                        42.73
#> 1629                        11.80
#> 1630                        38.98
#> 1631                        27.70
#> 1632                        79.26
#> 1633                         6.07
#> 1634                        10.53
#> 1635                        61.42
#> 1636                        58.75
#> 1637                        49.50
#> 1638                        48.13
#> 1639                        32.09
#> 1640                        56.90
#> 1641                        45.02
#> 1642                        32.54
#> 1643                        57.03
#> 1644                        40.74
#> 1645                        40.29
#> 1646                        25.08
#> 1647                        50.62
#> 1648                        84.58
#> 1649                        87.16
#> 1650                        35.86
#> 1651                        64.37
#> 1652                        78.35
#> 1653                        49.35
#> 1654                       100.00
#> 1655                        63.17
#> 1656                        10.50
#> 1657                        79.11
#> 1658                        93.75
#> 1659                        60.99
#> 1660                        25.15
#> 1661                         0.00
#> 1662                        58.86
#> 1663                        32.29
#> 1664                        45.07
#> 1665                           NA
#> 1666                           NA
#> 1667                        73.87
#> 1668                        58.06
#> 1669                        92.03
#> 1670                        39.38
#> 1671                        32.18
#> 1672                        46.83
#> 1673                        71.14
#> 1674                        71.98
#> 1675                        65.72
#> 1676                        47.77
#> 1677                        89.05
#> 1678                        52.57
#> 1679                        56.91
#> 1680                        76.99
#> 1681                        38.64
#> 1682                        22.86
#> 1683                        65.78
#> 1684                        93.50
#> 1685                        65.36
#> 1686                        48.16
#> 1687                        27.89
#> 1688                        56.84
#> 1689                        68.75
#> 1690                        49.49
#> 1691                         0.00
#> 1692                        28.67
#> 1693                         0.00
#> 1694                        36.58
#> 1695                        56.30
#> 1696                        56.85
#> 1697                        75.36
#> 1698                        70.56
#> 1699                        14.84
#> 1700                         0.00
#> 1701                         6.76
#> 1702                        59.64
#> 1703                         0.00
#> 1704                        40.78
#> 1705                        96.18
#> 1706                        58.45
#> 1707                       100.00
#> 1708                        86.06
#> 1709                        45.87
#> 1710                        10.07
#> 1711                        41.49
#> 1712                        74.91
#> 1713                       100.00
#> 1714                        64.29
#> 1715                        36.31
#> 1716                        51.85
#> 1717                        94.87
#> 1718                        49.23
#> 1719                        38.11
#> 1720                           NA
#> 1721                       100.00
#> 1722                        84.16
#> 1723                        49.85
#> 1724                        47.35
#> 1725                        39.82
#> 1726                       100.00
#> 1727                        57.84
#> 1728                       100.00
#> 1729                        62.38
#> 1730                        49.12
#> 1731                        37.94
#> 1732                        71.36
#> 1733                        39.87
#> 1734                        38.79
#> 1735                        87.64
#> 1736                         0.00
#> 1737                        76.49
#> 1738                         0.00
#> 1739                        23.62
#> 1740                         0.00
#> 1741                         0.00
#> 1742                         0.00
#> 1743                         0.00
#> 1744                         0.00
#> 1745                         0.00
#> 1746                        53.55
#> 1747                        58.52
#> 1748                        20.82
#> 1749                        24.38
#> 1750                        53.62
#> 1751                        81.80
#> 1752                        34.50
#> 1753                        12.48
#> 1754                        14.79
#> 1755                        89.92
#> 1756                        40.98
#> 1757                        52.10
#> 1758                        82.63
#> 1759                         0.00
#> 1760                         0.00
#> 1761                        41.54
#> 1762                        65.92
#> 1763                        61.21
#> 1764                         0.00
#> 1765                         0.00
#> 1766                        35.42
#> 1767                        30.56
#> 1768                        20.09
#> 1769                        24.81
#> 1770                        47.48
#> 1771                        42.57
#> 1772                        59.53
#> 1773                        68.14
#> 1774                        66.09
#> 1775                           NA
#> 1776                        73.37
#> 1777                        20.64
#> 1778                        24.50
#> 1779                         0.00
#> 1780                        81.31
#> 1781                        48.32
#> 1782                         0.00
#> 1783                         8.38
#> 1784                        24.27
#> 1785                       100.00
#> 1786                        93.81
#> 1787                         0.00
#> 1788                           NA
#> 1789                        12.47
#> 1790                        46.94
#> 1791                        64.11
#> 1792                        96.65
#> 1793                        67.24
#> 1794                        55.51
#> 1795                        69.41
#> 1796                        41.60
#> 1797                        95.99
#> 1798                        92.61
#> 1799                        39.95
#> 1800                       100.00
#> 1801                        95.41
#> 1802                        67.28
#> 1803                        36.05
#> 1804                        59.58
#> 1805                        26.44
#> 1806                       100.00
#> 1807                        12.00
#> 1808                        74.11
#> 1809                        44.83
#> 1810                        99.87
#> 1811                        97.62
#> 1812                        31.17
#> 1813                        35.69
#> 1814                       100.00
#> 1815                        40.83
#> 1816                        25.42
#> 1817                        71.38
#> 1818                        43.60
#> 1819                       100.00
#> 1820                       100.00
#> 1821                        62.34
#> 1822                        32.18
#> 1823                        88.94
#> 1824                        27.74
#> 1825                        15.78
#> 1826                        47.03
#> 1827                         0.00
#> 1828                        88.42
#> 1829                         0.00
#> 1830                        69.72
#> 1831                        85.45
#> 1832                        36.05
#> 1833                        98.56
#> 1834                       100.00
#> 1835                         0.00
#> 1836                        30.77
#> 1837                        53.47
#> 1838                        49.47
#> 1839                        89.54
#> 1840                        14.16
#> 1841                        12.94
#> 1842                        69.34
#> 1843                         1.47
#> 1844                        41.18
#> 1845                        96.83
#> 1846                        50.36
#> 1847                        70.81
#> 1848                       100.00
#> 1849                        75.94
#> 1850                        33.87
#> 1851                        47.29
#> 1852                         0.00
#> 1853                         0.00
#> 1854                         0.00
#> 1855                         0.00
#> 1856                        18.55
#> 1857                        48.78
#> 1858                        13.95
#> 1859                        10.38
#> 1860                        13.53
#> 1861                        57.65
#> 1862                        98.19
#> 1863                        48.81
#> 1864                        24.36
#> 1865                         8.89
#> 1866                         6.88
#> 1867                        37.83
#> 1868                       100.00
#> 1869                         0.00
#> 1870                       100.00
#> 1871                        94.31
#> 1872                         0.00
#> 1873                        59.70
#> 1874                        60.53
#> 1875                        20.92
#> 1876                       100.00
#> 1877                        45.60
#> 1878                        24.64
#> 1879                        30.56
#> 1880                         0.00
#> 1881                         0.00
#> 1882                         0.00
#> 1883                        85.24
#> 1884                        33.98
#> 1885                        33.73
#> 1886                        13.94
#> 1887                        82.47
#> 1888                         0.00
#> 1889                         0.00
#> 1890                        34.60
#> 1891                         0.00
#> 1892                       100.00
#> 1893                         0.00
#> 1894                       100.00
#> 1895                        70.99
#> 1896                        33.44
#> 1897                         0.00
#> 1898                        19.92
#> 1899                        74.33
#> 1900                        89.60
#> 1901                        38.05
#> 1902                        55.70
#> 1903                        38.53
#> 1904                        35.31
#> 1905                       100.00
#> 1906                        79.54
#> 1907                       100.00
#> 1908                        64.50
#> 1909                        92.38
#> 1910                        73.60
#> 1911                        88.76
#> 1912                        51.33
#> 1913                        59.52
#> 1914                        60.07
#> 1915                        43.09
#> 1916                        30.62
#> 1917                        34.70
#> 1918                        79.37
#> 1919                       100.00
#> 1920                        68.20
#> 1921                        79.63
#> 1922                        92.85
#> 1923                        97.16
#> 1924                        84.29
#> 1925                        59.66
#> 1926                        83.15
#> 1927                        81.51
#> 1928                        69.64
#> 1929                        35.45
#> 1930                       100.00
#> 1931                        78.24
#> 1932                        46.28
#> 1933                        80.57
#> 1934                        64.57
#> 1935                        41.55
#> 1936                        98.68
#> 1937                        83.86
#> 1938                        58.02
#> 1939                        98.45
#> 1940                        82.57
#> 1941                        78.50
#> 1942                        75.62
#> 1943                        39.35
#> 1944                        71.59
#> 1945                        78.87
#> 1946                        74.65
#> 1947                        55.61
#> 1948                        79.74
#> 1949                        63.59
#> 1950                        80.63
#> 1951                        18.20
#> 1952                        23.09
#> 1953                        77.25
#> 1954                        35.20
#> 1955                        55.85
#> 1956                        29.66
#> 1957                        67.91
#> 1958                        36.20
#> 1959                        46.44
#> 1960                        45.36
#> 1961                        10.60
#> 1962                        58.04
#> 1963                        92.61
#> 1964                        61.10
#> 1965                        43.97
#> 1966                        42.88
#> 1967                        48.35
#> 1968                        36.55
#> 1969                        49.32
#> 1970                        94.32
#> 1971                        87.43
#> 1972                        80.56
#> 1973                        61.87
#> 1974                        70.51
#> 1975                        12.80
#> 1976                        67.99
#> 1977                        72.51
#> 1978                        95.76
#> 1979                       100.00
#> 1980                       100.00
#> 1981                        93.84
#> 1982                        35.95
#> 1983                        65.54
#> 1984                        96.36
#> 1985                        89.28
#> 1986                        44.55
#> 1987                        31.45
#> 1988                        75.42
#> 1989                        81.10
#> 1990                        85.26
#> 1991                        29.82
#> 1992                        89.46
#> 1993                       100.00
#> 1994                        86.19
#> 1995                        65.30
#> 1996                        85.02
#> 1997                        84.11
#> 1998                        69.33
#> 1999                        89.38
#> 2000                        70.75
#> 2001                        56.27
#> 2002                        35.32
#> 2003                        89.48
#> 2004                        25.00
#> 2005                        48.68
#> 2006                        73.17
#> 2007                        75.41
#> 2008                        77.36
#> 2009                         0.00
#> 2010                        54.78
#> 2011                        92.12
#> 2012                       100.00
#> 2013                         0.00
#> 2014                        39.91
#> 2015                        67.83
#> 2016                        37.03
#> 2017                        43.48
#> 2018                           NA
#> 2019                           NA
#> 2020                           NA
#> 2021                           NA
#> 2022                           NA
#> 2023                       100.00
#> 2024                       100.00
#> 2025                       100.00
#> 2026                           NA
#> 2027                           NA
#> 2028                           NA
#> 2029                           NA
#> 2030                           NA
#> 2031                           NA
#> 2032                        82.47
#> 2033                        37.68
#> 2034                        72.58
#> 2035                           NA
#> 2036                           NA
#> 2037                           NA
#> 2038                       100.00
#> 2039                       100.00
#> 2040                           NA
#> 2041                         0.00
#> 2042                           NA
#> 2043                           NA
#> 2044                           NA
#> 2045                        28.69
#> 2046                        71.63
#> 2047                       100.00
#> 2048                        87.82
#> 2049                        97.35
#> 2050                        80.81
#> 2051                        85.42
#> 2052                       100.00
#> 2053                        57.93
#> 2054                        89.72
#> 2055                        65.53
#> 2056                        74.34
#> 2057                        67.29
#> 2058                        67.43
#> 2059                        88.29
#> 2060                        55.28
#> 2061                        14.09
#> 2062                        61.74
#> 2063                        95.29
#> 2064                        53.30
#> 2065                        85.53
#> 2066                        47.67
#> 2067                        71.38
#> 2068                       100.00
#> 2069                        90.47
#> 2070                        48.07
#> 2071                       100.00
#> 2072                       100.00
#> 2073                        91.46
#> 2074                        93.50
#> 2075                        95.00
#> 2076                         0.95
#> 2077                        27.87
#> 2078                        25.77
#> 2079                        84.50
#> 2080                        89.24
#> 2081                        54.38
#> 2082                        77.87
#> 2083                        40.49
#> 2084                        61.68
#> 2085                        82.63
#> 2086                        74.12
#> 2087                        88.71
#> 2088                        86.96
#> 2089                        64.84
#> 2090                        69.38
#> 2091                        27.54
#> 2092                        57.67
#> 2093                        85.21
#> 2094                        92.14
#> 2095                        41.62
#> 2096                        86.79
#> 2097                        70.25
#> 2098                        57.09
#> 2099                        90.93
#> 2100                        19.79
#> 2101                        76.45
#> 2102                        91.60
#> 2103                        71.68
#> 2104                        47.75
#> 2105                        80.67
#> 2106                         6.19
#> 2107                        77.47
#> 2108                        34.47
#> 2109                        70.86
#> 2110                        98.61
#> 2111                        85.96
#> 2112                        97.63
#> 2113                        93.14
#> 2114                        73.21
#> 2115                        74.35
#> 2116                        50.65
#> 2117                        59.89
#> 2118                        83.66
#> 2119                        89.42
#> 2120                       100.00
#> 2121                        66.69
#> 2122                       100.00
#> 2123                       100.00
#> 2124                        77.71
#> 2125                        73.47
#> 2126                        71.32
#> 2127                        90.92
#> 2128                        26.92
#> 2129                        40.66
#> 2130                       100.00
#> 2131                        38.08
#> 2132                        43.49
#> 2133                        64.19
#> 2134                       100.00
#> 2135                        95.12
#> 2136                       100.00
#> 2137                        48.77
#> 2138                        88.46
#> 2139                        66.35
#> 2140                        80.16
#> 2141                        96.08
#> 2142                        77.06
#> 2143                        44.12
#> 2144                        89.90
#> 2145                        65.15
#> 2146                        68.27
#> 2147                        77.84
#> 2148                        28.59
#> 2149                        60.38
#> 2150                        84.54
#> 2151                        52.10
#> 2152                        90.33
#> 2153                       100.00
#> 2154                        81.13
#> 2155                       100.00
#> 2156                        45.29
#> 2157                        99.65
#> 2158                        20.25
#> 2159                        48.63
#> 2160                       100.00
#> 2161                           NA
#> 2162                        61.47
#> 2163                        67.26
#> 2164                        48.51
#> 2165                        74.84
#> 2166                        95.03
#> 2167                        69.78
#> 2168                        39.03
#> 2169                        80.23
#> 2170                        56.37
#> 2171                           NA
#> 2172                        86.04
#> 2173                        88.21
#> 2174                       100.00
#> 2175                       100.00
#> 2176                        90.27
#> 2177                        95.20
#> 2178                        46.58
#> 2179                        61.09
#> 2180                        94.46
#> 2181                           NA
#> 2182                           NA
#> 2183                       100.00
#> 2184                        45.14
#> 2185                        84.29
#> 2186                        50.05
#> 2187                        73.57
#> 2188                        69.91
#> 2189                        83.02
#> 2190                        76.22
#> 2191                       100.00
#> 2192                           NA
#> 2193                        57.85
#> 2194                        46.46
#> 2195                       100.00
#> 2196                       100.00
#> 2197                        95.57
#> 2198                       100.00
#> 2199                        44.60
#> 2200                       100.00
#> 2201                           NA
#> 2202                       100.00
#> 2203                        61.11
#> 2204                       100.00
#> 2205                        99.22
#> 2206                       100.00
#> 2207                        25.32
#> 2208                        75.16
#> 2209                       100.00
#> 2210                        93.50
#> 2211                        79.27
#> 2212                       100.00
#> 2213                        95.31
#> 2214                        67.66
#> 2215                        84.49
#> 2216                        96.95
#> 2217                        68.21
#> 2218                        94.96
#> 2219                        80.45
#> 2220                        68.69
#> 2221                        21.63
#> 2222                         0.00
#> 2223                         0.00
#> 2224                         4.67
#> 2225                         0.00
#> 2226                       100.00
#> 2227                        97.30
#> 2228                        92.83
#> 2229                        81.79
#> 2230                       100.00
#> 2231                        97.59
#> 2232                        33.36
#> 2233                        46.18
#> 2234                        86.26
#> 2235                       100.00
#> 2236                        75.87
#> 2237                        60.98
#> 2238                        49.45
#> 2239                        65.94
#> 2240                        71.00
#> 2241                         0.00
#> 2242                        35.46
#> 2243                        19.23
#> 2244                        68.20
#> 2245                        68.63
#> 2246                       100.00
#> 2247                       100.00
#> 2248                        58.75
#> 2249                        38.79
#> 2250                        33.55
#> 2251                        22.05
#> 2252                        10.60
#> 2253                       100.00
#> 2254                           NA
#> 2255                        61.75
#> 2256                        33.03
#> 2257                        43.88
#> 2258                        22.03
#> 2259                        27.78
#> 2260                        45.30
#> 2261                        33.52
#> 2262                        72.30
#> 2263                        90.57
#> 2264                        82.35
#> 2265                       100.00
#> 2266                        71.30
#> 2267                         7.27
#> 2268                        26.72
#> 2269                        17.74
#> 2270                           NA
#> 2271                         8.78
#> 2272                        12.34
#> 2273                        35.24
#> 2274                        95.08
#> 2275                        22.71
#> 2276                        58.14
#> 2277                        34.63
#> 2278                        44.79
#> 2279                        91.55
#> 2280                        94.24
#> 2281                           NA
#> 2282                           NA
#> 2283                        44.35
#> 2284                         4.84
#> 2285                        50.79
#> 2286                        59.40
#> 2287                        31.98
#> 2288                        91.97
#> 2289                        47.60
#> 2290                        65.59
#> 2291                        35.43
#> 2292                        11.31
#> 2293                         0.00
#> 2294                        77.24
#> 2295                           NA
#> 2296                           NA
#> 2297                        46.70
#> 2298                        92.72
#> 2299                        13.74
#> 2300                        26.03
#> 2301                        27.37
#> 2302                        29.36
#> 2303                         0.07
#> 2304                        14.32
#> 2305                        12.98
#> 2306                        56.79
#> 2307                        71.43
#> 2308                         0.00
#> 2309                        13.18
#> 2310                        14.49
#> 2311                         0.00
#> 2312                        76.43
#> 2313                        76.46
#> 2314                        48.45
#> 2315                        13.17
#> 2316                        67.93
#> 2317                        44.94
#> 2318                        94.76
#> 2319                        88.98
#> 2320                        92.12
#> 2321                        89.22
#> 2322                        67.31
#> 2323                        46.62
#> 2324                        24.61
#> 2325                        58.92
#> 2326                        99.90
#> 2327                        44.55
#> 2328                        84.30
#> 2329                        55.18
#> 2330                        97.68
#> 2331                        97.59
#> 2332                        49.38
#> 2333                       100.00
#> 2334                        70.84
#> 2335                        71.17
#> 2336                        97.57
#> 2337                        64.56
#> 2338                        87.41
#> 2339                        91.33
#> 2340                        24.60
#> 2341                       100.00
#> 2342                           NA
#> 2343                        78.84
#> 2344                        72.44
#> 2345                        86.47
#> 2346                        32.21
#> 2347                        69.28
#> 2348                        97.84
#> 2349                        43.34
#> 2350                        83.15
#> 2351                        74.43
#> 2352                        12.50
#> 2353                        37.27
#> 2354                        51.30
#> 2355                        16.10
#> 2356                           NA
#> 2357                        58.05
#> 2358                        51.68
#> 2359                        35.39
#> 2360                        54.29
#> 2361                        79.60
#> 2362                         8.05
#> 2363                        52.33
#> 2364                        95.03
#> 2365                        71.40
#> 2366                        28.44
#> 2367                        60.11
#> 2368                        87.05
#> 2369                        71.65
#> 2370                        38.61
#> 2371                        36.20
#> 2372                        23.11
#> 2373                       100.00
#> 2374                       100.00
#> 2375                           NA
#> 2376                        30.24
#> 2377                        14.40
#> 2378                         8.16
#> 2379                        13.86
#> 2380                        16.01
#> 2381                        50.69
#> 2382                        33.83
#> 2383                        47.31
#> 2384                        93.19
#> 2385                        88.87
#> 2386                        67.14
#> 2387                        67.45
#> 2388                        46.81
#> 2389                        22.26
#> 2390                         0.00
#> 2391                         9.22
#> 2392                        32.61
#> 2393                         9.84
#> 2394                        25.52
#> 2395                         7.19
#> 2396                        14.12
#> 2397                        80.99
#> 2398                        54.56
#> 2399                        34.87
#> 2400                        32.26
#> 2401                        35.84
#> 2402                        38.94
#> 2403                        43.79
#> 2404                        30.08
#> 2405                        58.28
#> 2406                       100.00
#> 2407                        63.49
#> 2408                        73.09
#> 2409                        84.43
#> 2410                        58.83
#> 2411                        79.04
#> 2412                        97.29
#> 2413                        43.18
#> 2414                        58.22
#> 2415                        30.59
#> 2416                         0.00
#> 2417                        52.46
#> 2418                        10.63
#> 2419                         0.00
#> 2420                       100.00
#> 2421                        34.58
#> 2422                        21.04
#> 2423                         0.00
#> 2424                           NA
#> 2425                       100.00
#> 2426                        19.05
#> 2427                         7.74
#> 2428                         0.00
#> 2429                         0.00
#> 2430                         0.00
#> 2431                           NA
#> 2432                           NA
#> 2433                        86.08
obtener_contexto("Oaxaca", temas = "vivienda", anio = 2025)
#> ✔ 570 municipios de 1 estado y 10 variables.
#> ! 54 estimaciones tienen precisión baja (coeficiente de variación mayor a 30
#>   %).
#> ℹ Míralas en `precision_2025`.
#> ℹ Fuentes y método de cada variable en `catalogo_variables()`.
#>     cve_ent nombre_estado cve_mun cvegeo
#> 1        20        Oaxaca     001  20001
#> 2        20        Oaxaca     002  20002
#> 3        20        Oaxaca     003  20003
#> 4        20        Oaxaca     004  20004
#> 5        20        Oaxaca     005  20005
#> 6        20        Oaxaca     006  20006
#> 7        20        Oaxaca     007  20007
#> 8        20        Oaxaca     008  20008
#> 9        20        Oaxaca     009  20009
#> 10       20        Oaxaca     010  20010
#> 11       20        Oaxaca     011  20011
#> 12       20        Oaxaca     012  20012
#> 13       20        Oaxaca     013  20013
#> 14       20        Oaxaca     014  20014
#> 15       20        Oaxaca     015  20015
#> 16       20        Oaxaca     016  20016
#> 17       20        Oaxaca     017  20017
#> 18       20        Oaxaca     018  20018
#> 19       20        Oaxaca     019  20019
#> 20       20        Oaxaca     020  20020
#> 21       20        Oaxaca     021  20021
#> 22       20        Oaxaca     022  20022
#> 23       20        Oaxaca     023  20023
#> 24       20        Oaxaca     024  20024
#> 25       20        Oaxaca     025  20025
#> 26       20        Oaxaca     026  20026
#> 27       20        Oaxaca     027  20027
#> 28       20        Oaxaca     028  20028
#> 29       20        Oaxaca     029  20029
#> 30       20        Oaxaca     030  20030
#> 31       20        Oaxaca     031  20031
#> 32       20        Oaxaca     032  20032
#> 33       20        Oaxaca     033  20033
#> 34       20        Oaxaca     034  20034
#> 35       20        Oaxaca     035  20035
#> 36       20        Oaxaca     036  20036
#> 37       20        Oaxaca     037  20037
#> 38       20        Oaxaca     038  20038
#> 39       20        Oaxaca     039  20039
#> 40       20        Oaxaca     040  20040
#> 41       20        Oaxaca     041  20041
#> 42       20        Oaxaca     042  20042
#> 43       20        Oaxaca     043  20043
#> 44       20        Oaxaca     044  20044
#> 45       20        Oaxaca     045  20045
#> 46       20        Oaxaca     046  20046
#> 47       20        Oaxaca     047  20047
#> 48       20        Oaxaca     048  20048
#> 49       20        Oaxaca     049  20049
#> 50       20        Oaxaca     050  20050
#> 51       20        Oaxaca     051  20051
#> 52       20        Oaxaca     052  20052
#> 53       20        Oaxaca     053  20053
#> 54       20        Oaxaca     054  20054
#> 55       20        Oaxaca     055  20055
#> 56       20        Oaxaca     056  20056
#> 57       20        Oaxaca     057  20057
#> 58       20        Oaxaca     058  20058
#> 59       20        Oaxaca     059  20059
#> 60       20        Oaxaca     060  20060
#> 61       20        Oaxaca     061  20061
#> 62       20        Oaxaca     062  20062
#> 63       20        Oaxaca     063  20063
#> 64       20        Oaxaca     064  20064
#> 65       20        Oaxaca     065  20065
#> 66       20        Oaxaca     066  20066
#> 67       20        Oaxaca     067  20067
#> 68       20        Oaxaca     068  20068
#> 69       20        Oaxaca     069  20069
#> 70       20        Oaxaca     070  20070
#> 71       20        Oaxaca     071  20071
#> 72       20        Oaxaca     072  20072
#> 73       20        Oaxaca     073  20073
#> 74       20        Oaxaca     074  20074
#> 75       20        Oaxaca     075  20075
#> 76       20        Oaxaca     076  20076
#> 77       20        Oaxaca     077  20077
#> 78       20        Oaxaca     078  20078
#> 79       20        Oaxaca     079  20079
#> 80       20        Oaxaca     080  20080
#> 81       20        Oaxaca     081  20081
#> 82       20        Oaxaca     082  20082
#> 83       20        Oaxaca     083  20083
#> 84       20        Oaxaca     084  20084
#> 85       20        Oaxaca     085  20085
#> 86       20        Oaxaca     086  20086
#> 87       20        Oaxaca     087  20087
#> 88       20        Oaxaca     088  20088
#> 89       20        Oaxaca     089  20089
#> 90       20        Oaxaca     090  20090
#> 91       20        Oaxaca     091  20091
#> 92       20        Oaxaca     092  20092
#> 93       20        Oaxaca     093  20093
#> 94       20        Oaxaca     094  20094
#> 95       20        Oaxaca     095  20095
#> 96       20        Oaxaca     096  20096
#> 97       20        Oaxaca     097  20097
#> 98       20        Oaxaca     098  20098
#> 99       20        Oaxaca     099  20099
#> 100      20        Oaxaca     100  20100
#> 101      20        Oaxaca     101  20101
#> 102      20        Oaxaca     102  20102
#> 103      20        Oaxaca     103  20103
#> 104      20        Oaxaca     104  20104
#> 105      20        Oaxaca     105  20105
#> 106      20        Oaxaca     106  20106
#> 107      20        Oaxaca     107  20107
#> 108      20        Oaxaca     108  20108
#> 109      20        Oaxaca     109  20109
#> 110      20        Oaxaca     110  20110
#> 111      20        Oaxaca     111  20111
#> 112      20        Oaxaca     112  20112
#> 113      20        Oaxaca     113  20113
#> 114      20        Oaxaca     114  20114
#> 115      20        Oaxaca     115  20115
#> 116      20        Oaxaca     116  20116
#> 117      20        Oaxaca     117  20117
#> 118      20        Oaxaca     118  20118
#> 119      20        Oaxaca     119  20119
#> 120      20        Oaxaca     120  20120
#> 121      20        Oaxaca     121  20121
#> 122      20        Oaxaca     122  20122
#> 123      20        Oaxaca     123  20123
#> 124      20        Oaxaca     124  20124
#> 125      20        Oaxaca     125  20125
#> 126      20        Oaxaca     126  20126
#> 127      20        Oaxaca     127  20127
#> 128      20        Oaxaca     128  20128
#> 129      20        Oaxaca     129  20129
#> 130      20        Oaxaca     130  20130
#> 131      20        Oaxaca     131  20131
#> 132      20        Oaxaca     132  20132
#> 133      20        Oaxaca     133  20133
#> 134      20        Oaxaca     134  20134
#> 135      20        Oaxaca     135  20135
#> 136      20        Oaxaca     136  20136
#> 137      20        Oaxaca     137  20137
#> 138      20        Oaxaca     138  20138
#> 139      20        Oaxaca     139  20139
#> 140      20        Oaxaca     140  20140
#> 141      20        Oaxaca     141  20141
#> 142      20        Oaxaca     142  20142
#> 143      20        Oaxaca     143  20143
#> 144      20        Oaxaca     144  20144
#> 145      20        Oaxaca     145  20145
#> 146      20        Oaxaca     146  20146
#> 147      20        Oaxaca     147  20147
#> 148      20        Oaxaca     148  20148
#> 149      20        Oaxaca     149  20149
#> 150      20        Oaxaca     150  20150
#> 151      20        Oaxaca     151  20151
#> 152      20        Oaxaca     152  20152
#> 153      20        Oaxaca     153  20153
#> 154      20        Oaxaca     154  20154
#> 155      20        Oaxaca     155  20155
#> 156      20        Oaxaca     156  20156
#> 157      20        Oaxaca     157  20157
#> 158      20        Oaxaca     158  20158
#> 159      20        Oaxaca     159  20159
#> 160      20        Oaxaca     160  20160
#> 161      20        Oaxaca     161  20161
#> 162      20        Oaxaca     162  20162
#> 163      20        Oaxaca     163  20163
#> 164      20        Oaxaca     164  20164
#> 165      20        Oaxaca     165  20165
#> 166      20        Oaxaca     166  20166
#> 167      20        Oaxaca     167  20167
#> 168      20        Oaxaca     168  20168
#> 169      20        Oaxaca     169  20169
#> 170      20        Oaxaca     170  20170
#> 171      20        Oaxaca     171  20171
#> 172      20        Oaxaca     172  20172
#> 173      20        Oaxaca     173  20173
#> 174      20        Oaxaca     174  20174
#> 175      20        Oaxaca     175  20175
#> 176      20        Oaxaca     176  20176
#> 177      20        Oaxaca     177  20177
#> 178      20        Oaxaca     178  20178
#> 179      20        Oaxaca     179  20179
#> 180      20        Oaxaca     180  20180
#> 181      20        Oaxaca     181  20181
#> 182      20        Oaxaca     182  20182
#> 183      20        Oaxaca     183  20183
#> 184      20        Oaxaca     184  20184
#> 185      20        Oaxaca     185  20185
#> 186      20        Oaxaca     186  20186
#> 187      20        Oaxaca     187  20187
#> 188      20        Oaxaca     188  20188
#> 189      20        Oaxaca     189  20189
#> 190      20        Oaxaca     190  20190
#> 191      20        Oaxaca     191  20191
#> 192      20        Oaxaca     192  20192
#> 193      20        Oaxaca     193  20193
#> 194      20        Oaxaca     194  20194
#> 195      20        Oaxaca     195  20195
#> 196      20        Oaxaca     196  20196
#> 197      20        Oaxaca     197  20197
#> 198      20        Oaxaca     198  20198
#> 199      20        Oaxaca     199  20199
#> 200      20        Oaxaca     200  20200
#> 201      20        Oaxaca     201  20201
#> 202      20        Oaxaca     202  20202
#> 203      20        Oaxaca     203  20203
#> 204      20        Oaxaca     204  20204
#> 205      20        Oaxaca     205  20205
#> 206      20        Oaxaca     206  20206
#> 207      20        Oaxaca     207  20207
#> 208      20        Oaxaca     208  20208
#> 209      20        Oaxaca     209  20209
#> 210      20        Oaxaca     210  20210
#> 211      20        Oaxaca     211  20211
#> 212      20        Oaxaca     212  20212
#> 213      20        Oaxaca     213  20213
#> 214      20        Oaxaca     214  20214
#> 215      20        Oaxaca     215  20215
#> 216      20        Oaxaca     216  20216
#> 217      20        Oaxaca     217  20217
#> 218      20        Oaxaca     218  20218
#> 219      20        Oaxaca     219  20219
#> 220      20        Oaxaca     220  20220
#> 221      20        Oaxaca     221  20221
#> 222      20        Oaxaca     222  20222
#> 223      20        Oaxaca     223  20223
#> 224      20        Oaxaca     224  20224
#> 225      20        Oaxaca     225  20225
#> 226      20        Oaxaca     226  20226
#> 227      20        Oaxaca     227  20227
#> 228      20        Oaxaca     228  20228
#> 229      20        Oaxaca     229  20229
#> 230      20        Oaxaca     230  20230
#> 231      20        Oaxaca     231  20231
#> 232      20        Oaxaca     232  20232
#> 233      20        Oaxaca     233  20233
#> 234      20        Oaxaca     234  20234
#> 235      20        Oaxaca     235  20235
#> 236      20        Oaxaca     236  20236
#> 237      20        Oaxaca     237  20237
#> 238      20        Oaxaca     238  20238
#> 239      20        Oaxaca     239  20239
#> 240      20        Oaxaca     240  20240
#> 241      20        Oaxaca     241  20241
#> 242      20        Oaxaca     242  20242
#> 243      20        Oaxaca     243  20243
#> 244      20        Oaxaca     244  20244
#> 245      20        Oaxaca     245  20245
#> 246      20        Oaxaca     246  20246
#> 247      20        Oaxaca     247  20247
#> 248      20        Oaxaca     248  20248
#> 249      20        Oaxaca     249  20249
#> 250      20        Oaxaca     250  20250
#> 251      20        Oaxaca     251  20251
#> 252      20        Oaxaca     252  20252
#> 253      20        Oaxaca     253  20253
#> 254      20        Oaxaca     254  20254
#> 255      20        Oaxaca     255  20255
#> 256      20        Oaxaca     256  20256
#> 257      20        Oaxaca     257  20257
#> 258      20        Oaxaca     258  20258
#> 259      20        Oaxaca     259  20259
#> 260      20        Oaxaca     260  20260
#> 261      20        Oaxaca     261  20261
#> 262      20        Oaxaca     262  20262
#> 263      20        Oaxaca     263  20263
#> 264      20        Oaxaca     264  20264
#> 265      20        Oaxaca     265  20265
#> 266      20        Oaxaca     266  20266
#> 267      20        Oaxaca     267  20267
#> 268      20        Oaxaca     268  20268
#> 269      20        Oaxaca     269  20269
#> 270      20        Oaxaca     270  20270
#> 271      20        Oaxaca     271  20271
#> 272      20        Oaxaca     272  20272
#> 273      20        Oaxaca     273  20273
#> 274      20        Oaxaca     274  20274
#> 275      20        Oaxaca     275  20275
#> 276      20        Oaxaca     276  20276
#> 277      20        Oaxaca     277  20277
#> 278      20        Oaxaca     278  20278
#> 279      20        Oaxaca     279  20279
#> 280      20        Oaxaca     280  20280
#> 281      20        Oaxaca     281  20281
#> 282      20        Oaxaca     282  20282
#> 283      20        Oaxaca     283  20283
#> 284      20        Oaxaca     284  20284
#> 285      20        Oaxaca     285  20285
#> 286      20        Oaxaca     286  20286
#> 287      20        Oaxaca     287  20287
#> 288      20        Oaxaca     288  20288
#> 289      20        Oaxaca     289  20289
#> 290      20        Oaxaca     290  20290
#> 291      20        Oaxaca     291  20291
#> 292      20        Oaxaca     292  20292
#> 293      20        Oaxaca     293  20293
#> 294      20        Oaxaca     294  20294
#> 295      20        Oaxaca     295  20295
#> 296      20        Oaxaca     296  20296
#> 297      20        Oaxaca     297  20297
#> 298      20        Oaxaca     298  20298
#> 299      20        Oaxaca     299  20299
#> 300      20        Oaxaca     300  20300
#> 301      20        Oaxaca     301  20301
#> 302      20        Oaxaca     302  20302
#> 303      20        Oaxaca     303  20303
#> 304      20        Oaxaca     304  20304
#> 305      20        Oaxaca     305  20305
#> 306      20        Oaxaca     306  20306
#> 307      20        Oaxaca     307  20307
#> 308      20        Oaxaca     308  20308
#> 309      20        Oaxaca     309  20309
#> 310      20        Oaxaca     310  20310
#> 311      20        Oaxaca     311  20311
#> 312      20        Oaxaca     312  20312
#> 313      20        Oaxaca     313  20313
#> 314      20        Oaxaca     314  20314
#> 315      20        Oaxaca     315  20315
#> 316      20        Oaxaca     316  20316
#> 317      20        Oaxaca     317  20317
#> 318      20        Oaxaca     318  20318
#> 319      20        Oaxaca     319  20319
#> 320      20        Oaxaca     320  20320
#> 321      20        Oaxaca     321  20321
#> 322      20        Oaxaca     322  20322
#> 323      20        Oaxaca     323  20323
#> 324      20        Oaxaca     324  20324
#> 325      20        Oaxaca     325  20325
#> 326      20        Oaxaca     326  20326
#> 327      20        Oaxaca     327  20327
#> 328      20        Oaxaca     328  20328
#> 329      20        Oaxaca     329  20329
#> 330      20        Oaxaca     330  20330
#> 331      20        Oaxaca     331  20331
#> 332      20        Oaxaca     332  20332
#> 333      20        Oaxaca     333  20333
#> 334      20        Oaxaca     334  20334
#> 335      20        Oaxaca     335  20335
#> 336      20        Oaxaca     336  20336
#> 337      20        Oaxaca     337  20337
#> 338      20        Oaxaca     338  20338
#> 339      20        Oaxaca     339  20339
#> 340      20        Oaxaca     340  20340
#> 341      20        Oaxaca     341  20341
#> 342      20        Oaxaca     342  20342
#> 343      20        Oaxaca     343  20343
#> 344      20        Oaxaca     344  20344
#> 345      20        Oaxaca     345  20345
#> 346      20        Oaxaca     346  20346
#> 347      20        Oaxaca     347  20347
#> 348      20        Oaxaca     348  20348
#> 349      20        Oaxaca     349  20349
#> 350      20        Oaxaca     350  20350
#> 351      20        Oaxaca     351  20351
#> 352      20        Oaxaca     352  20352
#> 353      20        Oaxaca     353  20353
#> 354      20        Oaxaca     354  20354
#> 355      20        Oaxaca     355  20355
#> 356      20        Oaxaca     356  20356
#> 357      20        Oaxaca     357  20357
#> 358      20        Oaxaca     358  20358
#> 359      20        Oaxaca     359  20359
#> 360      20        Oaxaca     360  20360
#> 361      20        Oaxaca     361  20361
#> 362      20        Oaxaca     362  20362
#> 363      20        Oaxaca     363  20363
#> 364      20        Oaxaca     364  20364
#> 365      20        Oaxaca     365  20365
#> 366      20        Oaxaca     366  20366
#> 367      20        Oaxaca     367  20367
#> 368      20        Oaxaca     368  20368
#> 369      20        Oaxaca     369  20369
#> 370      20        Oaxaca     370  20370
#> 371      20        Oaxaca     371  20371
#> 372      20        Oaxaca     372  20372
#> 373      20        Oaxaca     373  20373
#> 374      20        Oaxaca     374  20374
#> 375      20        Oaxaca     375  20375
#> 376      20        Oaxaca     376  20376
#> 377      20        Oaxaca     377  20377
#> 378      20        Oaxaca     378  20378
#> 379      20        Oaxaca     379  20379
#> 380      20        Oaxaca     380  20380
#> 381      20        Oaxaca     381  20381
#> 382      20        Oaxaca     382  20382
#> 383      20        Oaxaca     383  20383
#> 384      20        Oaxaca     384  20384
#> 385      20        Oaxaca     385  20385
#> 386      20        Oaxaca     386  20386
#> 387      20        Oaxaca     387  20387
#> 388      20        Oaxaca     388  20388
#> 389      20        Oaxaca     389  20389
#> 390      20        Oaxaca     390  20390
#> 391      20        Oaxaca     391  20391
#> 392      20        Oaxaca     392  20392
#> 393      20        Oaxaca     393  20393
#> 394      20        Oaxaca     394  20394
#> 395      20        Oaxaca     395  20395
#> 396      20        Oaxaca     396  20396
#> 397      20        Oaxaca     397  20397
#> 398      20        Oaxaca     398  20398
#> 399      20        Oaxaca     399  20399
#> 400      20        Oaxaca     400  20400
#> 401      20        Oaxaca     401  20401
#> 402      20        Oaxaca     402  20402
#> 403      20        Oaxaca     403  20403
#> 404      20        Oaxaca     404  20404
#> 405      20        Oaxaca     405  20405
#> 406      20        Oaxaca     406  20406
#> 407      20        Oaxaca     407  20407
#> 408      20        Oaxaca     408  20408
#> 409      20        Oaxaca     409  20409
#> 410      20        Oaxaca     410  20410
#> 411      20        Oaxaca     411  20411
#> 412      20        Oaxaca     412  20412
#> 413      20        Oaxaca     413  20413
#> 414      20        Oaxaca     414  20414
#> 415      20        Oaxaca     415  20415
#> 416      20        Oaxaca     416  20416
#> 417      20        Oaxaca     417  20417
#> 418      20        Oaxaca     418  20418
#> 419      20        Oaxaca     419  20419
#> 420      20        Oaxaca     420  20420
#> 421      20        Oaxaca     421  20421
#> 422      20        Oaxaca     422  20422
#> 423      20        Oaxaca     423  20423
#> 424      20        Oaxaca     424  20424
#> 425      20        Oaxaca     425  20425
#> 426      20        Oaxaca     426  20426
#> 427      20        Oaxaca     427  20427
#> 428      20        Oaxaca     428  20428
#> 429      20        Oaxaca     429  20429
#> 430      20        Oaxaca     430  20430
#> 431      20        Oaxaca     431  20431
#> 432      20        Oaxaca     432  20432
#> 433      20        Oaxaca     433  20433
#> 434      20        Oaxaca     434  20434
#> 435      20        Oaxaca     435  20435
#> 436      20        Oaxaca     436  20436
#> 437      20        Oaxaca     437  20437
#> 438      20        Oaxaca     438  20438
#> 439      20        Oaxaca     439  20439
#> 440      20        Oaxaca     440  20440
#> 441      20        Oaxaca     441  20441
#> 442      20        Oaxaca     442  20442
#> 443      20        Oaxaca     443  20443
#> 444      20        Oaxaca     444  20444
#> 445      20        Oaxaca     445  20445
#> 446      20        Oaxaca     446  20446
#> 447      20        Oaxaca     447  20447
#> 448      20        Oaxaca     448  20448
#> 449      20        Oaxaca     449  20449
#> 450      20        Oaxaca     450  20450
#> 451      20        Oaxaca     451  20451
#> 452      20        Oaxaca     452  20452
#> 453      20        Oaxaca     453  20453
#> 454      20        Oaxaca     454  20454
#> 455      20        Oaxaca     455  20455
#> 456      20        Oaxaca     456  20456
#> 457      20        Oaxaca     457  20457
#> 458      20        Oaxaca     458  20458
#> 459      20        Oaxaca     459  20459
#> 460      20        Oaxaca     460  20460
#> 461      20        Oaxaca     461  20461
#> 462      20        Oaxaca     462  20462
#> 463      20        Oaxaca     463  20463
#> 464      20        Oaxaca     464  20464
#> 465      20        Oaxaca     465  20465
#> 466      20        Oaxaca     466  20466
#> 467      20        Oaxaca     467  20467
#> 468      20        Oaxaca     468  20468
#> 469      20        Oaxaca     469  20469
#> 470      20        Oaxaca     470  20470
#> 471      20        Oaxaca     471  20471
#> 472      20        Oaxaca     472  20472
#> 473      20        Oaxaca     473  20473
#> 474      20        Oaxaca     474  20474
#> 475      20        Oaxaca     475  20475
#> 476      20        Oaxaca     476  20476
#> 477      20        Oaxaca     477  20477
#> 478      20        Oaxaca     478  20478
#> 479      20        Oaxaca     479  20479
#> 480      20        Oaxaca     480  20480
#> 481      20        Oaxaca     481  20481
#> 482      20        Oaxaca     482  20482
#> 483      20        Oaxaca     483  20483
#> 484      20        Oaxaca     484  20484
#> 485      20        Oaxaca     485  20485
#> 486      20        Oaxaca     486  20486
#> 487      20        Oaxaca     487  20487
#> 488      20        Oaxaca     488  20488
#> 489      20        Oaxaca     489  20489
#> 490      20        Oaxaca     490  20490
#> 491      20        Oaxaca     491  20491
#> 492      20        Oaxaca     492  20492
#> 493      20        Oaxaca     493  20493
#> 494      20        Oaxaca     494  20494
#> 495      20        Oaxaca     495  20495
#> 496      20        Oaxaca     496  20496
#> 497      20        Oaxaca     497  20497
#> 498      20        Oaxaca     498  20498
#> 499      20        Oaxaca     499  20499
#> 500      20        Oaxaca     500  20500
#> 501      20        Oaxaca     501  20501
#> 502      20        Oaxaca     502  20502
#> 503      20        Oaxaca     503  20503
#> 504      20        Oaxaca     504  20504
#> 505      20        Oaxaca     505  20505
#> 506      20        Oaxaca     506  20506
#> 507      20        Oaxaca     507  20507
#> 508      20        Oaxaca     508  20508
#> 509      20        Oaxaca     509  20509
#> 510      20        Oaxaca     510  20510
#> 511      20        Oaxaca     511  20511
#> 512      20        Oaxaca     512  20512
#> 513      20        Oaxaca     513  20513
#> 514      20        Oaxaca     514  20514
#> 515      20        Oaxaca     515  20515
#> 516      20        Oaxaca     516  20516
#> 517      20        Oaxaca     517  20517
#> 518      20        Oaxaca     518  20518
#> 519      20        Oaxaca     519  20519
#> 520      20        Oaxaca     520  20520
#> 521      20        Oaxaca     521  20521
#> 522      20        Oaxaca     522  20522
#> 523      20        Oaxaca     523  20523
#> 524      20        Oaxaca     524  20524
#> 525      20        Oaxaca     525  20525
#> 526      20        Oaxaca     526  20526
#> 527      20        Oaxaca     527  20527
#> 528      20        Oaxaca     528  20528
#> 529      20        Oaxaca     529  20529
#> 530      20        Oaxaca     530  20530
#> 531      20        Oaxaca     531  20531
#> 532      20        Oaxaca     532  20532
#> 533      20        Oaxaca     533  20533
#> 534      20        Oaxaca     534  20534
#> 535      20        Oaxaca     535  20535
#> 536      20        Oaxaca     536  20536
#> 537      20        Oaxaca     537  20537
#> 538      20        Oaxaca     538  20538
#> 539      20        Oaxaca     539  20539
#> 540      20        Oaxaca     540  20540
#> 541      20        Oaxaca     541  20541
#> 542      20        Oaxaca     542  20542
#> 543      20        Oaxaca     543  20543
#> 544      20        Oaxaca     544  20544
#> 545      20        Oaxaca     545  20545
#> 546      20        Oaxaca     546  20546
#> 547      20        Oaxaca     547  20547
#> 548      20        Oaxaca     548  20548
#> 549      20        Oaxaca     549  20549
#> 550      20        Oaxaca     550  20550
#> 551      20        Oaxaca     551  20551
#> 552      20        Oaxaca     552  20552
#> 553      20        Oaxaca     553  20553
#> 554      20        Oaxaca     554  20554
#> 555      20        Oaxaca     555  20555
#> 556      20        Oaxaca     556  20556
#> 557      20        Oaxaca     557  20557
#> 558      20        Oaxaca     558  20558
#> 559      20        Oaxaca     559  20559
#> 560      20        Oaxaca     560  20560
#> 561      20        Oaxaca     561  20561
#> 562      20        Oaxaca     562  20562
#> 563      20        Oaxaca     563  20563
#> 564      20        Oaxaca     564  20564
#> 565      20        Oaxaca     565  20565
#> 566      20        Oaxaca     566  20566
#> 567      20        Oaxaca     567  20567
#> 568      20        Oaxaca     568  20568
#> 569      20        Oaxaca     569  20569
#> 570      20        Oaxaca     570  20570
#>                                                                 nombre_municipio
#> 1                                                                       Abejones
#> 2                                                      Acatlán de Pérez Figueroa
#> 3                                                           Asunción Cacalotepec
#> 4                                                            Asunción Cuyotepeji
#> 5                                                            Asunción Ixtaltepec
#> 6                                                            Asunción Nochixtlán
#> 7                                                               Asunción Ocotlán
#> 8                                                           Asunción Tlacolulita
#> 9                                                                   Ayotzintepec
#> 10                                                       El Barrio de la Soledad
#> 11                                                                     Calihualá
#> 12                                                            Candelaria Loxicha
#> 13                                                           Ciénega de Zimatlán
#> 14                                                                Ciudad Ixtepec
#> 15                                                                Coatecas Altas
#> 16                                                        Coicoyán de las Flores
#> 17                                                                   La Compañía
#> 18                                                         Concepción Buenavista
#> 19                                                             Concepción Pápalo
#> 20                                                        Constancia del Rosario
#> 21                                                                      Cosolapa
#> 22                                                                    Cosoltepec
#> 23                                                          Cuilápam de Guerrero
#> 24                                                 Cuyamecalco Villa de Zaragoza
#> 25                                                                     Chahuites
#> 26                                                        Chalcatongo de Hidalgo
#> 27                                                Chiquihuitlán de Benito Juárez
#> 28                                            Heroica Ciudad de Ejutla de Crespo
#> 29                                                  Eloxochitlán de Flores Magón
#> 30                                                                    El Espinal
#> 31                                                Tamazulápam del Espíritu Santo
#> 32                                                          Fresnillo de Trujano
#> 33                                                                Guadalupe Etla
#> 34                                                          Guadalupe de Ramírez
#> 35                                                            Guelatao de Juárez
#> 36                                                            Guevea de Humboldt
#> 37                                                               Mesones Hidalgo
#> 38                                                                 Villa Hidalgo
#> 39                                           Heroica Ciudad de Huajuapan de León
#> 40                                                                     Huautepec
#> 41                                                            Huautla de Jiménez
#> 42                                                              Ixtlán de Juárez
#> 43                                                          Juchitán de Zaragoza
#> 44                                                                   Loma Bonita
#> 45                                                              Magdalena Apasco
#> 46                                                            Magdalena Jaltepec
#> 47                                                      Santa Magdalena Jicotlán
#> 48                                                            Magdalena Mixtepec
#> 49                                                             Magdalena Ocotlán
#> 50                                                             Magdalena Peñasco
#> 51                                                            Magdalena Teitipac
#> 52                                                        Magdalena Tequisistlán
#> 53                                                          Magdalena Tlacotepec
#> 54                                                           Magdalena Zahuatlán
#> 55                                                           Mariscala de Juárez
#> 56                                                          Mártires de Tacubaya
#> 57                                                        Matías Romero Avendaño
#> 58                                                      Mazatlán Villa de Flores
#> 59                                                   Miahuatlán de Porfirio Díaz
#> 60                                                       Mixistlán de la Reforma
#> 61                                                                        Monjas
#> 62                                                                     Natividad
#> 63                                                                 Nazareno Etla
#> 64                                                              Nejapa de Madero
#> 65                                                             Ixpantepec Nieves
#> 66                                                             Santiago Niltepec
#> 67                                                              Oaxaca de Juárez
#> 68                                                            Ocotlán de Morelos
#> 69                                                                         La Pe
#> 70                                                          Pinotepa de Don Luis
#> 71                                                                 Pluma Hidalgo
#> 72                                                         San José del Progreso
#> 73                                                       Putla Villa de Guerrero
#> 74                                                    Santa Catarina Quioquitani
#> 75                                                             Reforma de Pineda
#> 76                                                                    La Reforma
#> 77                                                                    Reyes Etla
#> 78                                                           Rojas de Cuauhtémoc
#> 79                                                                   Salina Cruz
#> 80                                                          San Agustín Amatengo
#> 81                                                          San Agustín Atenango
#> 82                                                           San Agustín Chayuco
#> 83                                                     San Agustín de las Juntas
#> 84                                                              San Agustín Etla
#> 85                                                           San Agustín Loxicha
#> 86                                                        San Agustín Tlacotepec
#> 87                                                          San Agustín Yatareni
#> 88                                                     San Andrés Cabecera Nueva
#> 89                                                          San Andrés Dinicuiti
#> 90                                                       San Andrés Huaxpaltepec
#> 91                                                           San Andrés Huayápam
#> 92                                                         San Andrés Ixtlahuaca
#> 93                                                            San Andrés Lagunas
#> 94                                                             San Andrés Nuxiño
#> 95                                                            San Andrés Paxtlán
#> 96                                                           San Andrés Sinaxtla
#> 97                                                             San Andrés Solaga
#> 98                                                        San Andrés Teotilálpam
#> 99                                                          San Andrés Tepetlapa
#> 100                                                               San Andrés Yaá
#> 101                                                           San Andrés Zabache
#> 102                                                            San Andrés Zautla
#> 103                                                San Antonino Castillo Velasco
#> 104                                                         San Antonino el Alto
#> 105                                                     San Antonino Monte Verde
#> 106                                                           San Antonio Acutla
#> 107                                                        San Antonio de la Cal
#> 108                                                         San Antonio Huitepec
#> 109                                                     San Antonio Nanahuatípam
#> 110                                                        San Antonio Sinicahua
#> 111                                                        San Antonio Tepetlapa
#> 112                                                     San Baltazar Chichicápam
#> 113                                                         San Baltazar Loxicha
#> 114                                                San Baltazar Yatzachi el Bajo
#> 115                                                        San Bartolo Coyotepec
#> 116                                                        San Bartolomé Ayautla
#> 117                                                        San Bartolomé Loxicha
#> 118                                                       San Bartolomé Quialana
#> 119                                                        San Bartolomé Yucuañe
#> 120                                                       San Bartolomé Zoogocho
#> 121                                                       San Bartolo Soyaltepec
#> 122                                                         San Bartolo Yautepec
#> 123                                                        San Bernardo Mixtepec
#> 124                                                              San Blas Atempa
#> 125                                                          San Carlos Yautepec
#> 126                                                        San Cristóbal Amatlán
#> 127                                                      San Cristóbal Amoltepec
#> 128                                                     San Cristóbal Lachirioag
#> 129                                                 San Cristóbal Suchixtlahuaca
#> 130                                                         San Dionisio del Mar
#> 131                                                        San Dionisio Ocotepec
#> 132                                                         San Dionisio Ocotlán
#> 133                                                       San Esteban Atatlahuca
#> 134                                                    San Felipe Jalapa de Díaz
#> 135                                                         San Felipe Tejalápam
#> 136                                                             San Felipe Usila
#> 137                                                       San Francisco Cahuacuá
#> 138                                                        San Francisco Cajonos
#> 139                                                      San Francisco Chapulapa
#> 140                                                        San Francisco Chindúa
#> 141                                                        San Francisco del Mar
#> 142                                                     San Francisco Huehuetlán
#> 143                                                       San Francisco Ixhuatán
#> 144                                                   San Francisco Jaltepetongo
#> 145                                                      San Francisco Lachigoló
#> 146                                                       San Francisco Logueche
#> 147                                                         San Francisco Nuxaño
#> 148                                                     San Francisco Ozolotepec
#> 149                                                           San Francisco Sola
#> 150                                                  San Francisco Telixtlahuaca
#> 151                                                         San Francisco Teopan
#> 152                                                    San Francisco Tlapancingo
#> 153                                                         San Gabriel Mixtepec
#> 154                                                        San Ildefonso Amatlán
#> 155                                                           San Ildefonso Sola
#> 156                                                     San Ildefonso Villa Alta
#> 157                                                          San Jacinto Amilpas
#> 158                                                       San Jacinto Tlacotepec
#> 159                                                         San Jerónimo Coatlán
#> 160                                                  San Jerónimo Silacayoapilla
#> 161                                                          San Jerónimo Sosola
#> 162                                                         San Jerónimo Taviche
#> 163                                                         San Jerónimo Tecóatl
#> 164                                                            San Jorge Nuchita
#> 165                                                            San José Ayuquila
#> 166                                                           San José Chiltepec
#> 167                                                         San José del Peñasco
#> 168                                                     San José Estancia Grande
#> 169                                                       San José Independencia
#> 170                                                          San José Lachiguiri
#> 171                                                             San José Tenango
#> 172                                                            San Juan Achiutla
#> 173                                                              San Juan Atepec
#> 174                                                               Ánimas Trujano
#> 175                                                 San Juan Bautista Atatlahuca
#> 176                                               San Juan Bautista Coixtlahuaca
#> 177                                                  San Juan Bautista Cuicatlán
#> 178                                                   San Juan Bautista Guelache
#> 179                                                 San Juan Bautista Jayacatlán
#> 180                                                 San Juan Bautista Lo de Soto
#> 181                                                 San Juan Bautista Suchitepec
#> 182                                            San Juan Bautista Tlacoatzintepec
#> 183                                               San Juan Bautista Tlachichilco
#> 184                                                   San Juan Bautista Tuxtepec
#> 185                                                        San Juan Cacahuatepec
#> 186                                                         San Juan Cieneguilla
#> 187                                                          San Juan Coatzóspam
#> 188                                                            San Juan Colorado
#> 189                                                          San Juan Comaltepec
#> 190                                                            San Juan Cotzocón
#> 191                                                       San Juan Chicomezúchil
#> 192                                                           San Juan Chilateca
#> 193                                                          San Juan del Estado
#> 194                                                             San Juan del Río
#> 195                                                               San Juan Diuxi
#> 196                                                  San Juan Evangelista Analco
#> 197                                                            San Juan Guelavía
#> 198                                                          San Juan Guichicovi
#> 199                                                          San Juan Ihualtepec
#> 200                                                       San Juan Juquila Mixes
#> 201                                                     San Juan Juquila Vijanos
#> 202                                                              San Juan Lachao
#> 203                                                          San Juan Lachigalla
#> 204                                                            San Juan Lajarcia
#> 205                                                              San Juan Lalana
#> 206                                                         San Juan de los Cués
#> 207                                                            San Juan Mazatlán
#> 208                                                            San Juan Mixtepec
#> 209                                                           San Juan Mixtepec.
#> 210                                                                San Juan Ñumí
#> 211                                                          San Juan Ozolotepec
#> 212                                                             San Juan Petlapa
#> 213                                                            San Juan Quiahije
#> 214                                                           San Juan Quiotepec
#> 215                                                          San Juan Sayultepec
#> 216                                                               San Juan Tabaá
#> 217                                                            San Juan Tamazola
#> 218                                                               San Juan Teita
#> 219                                                            San Juan Teitipac
#> 220                                                           San Juan Tepeuxila
#> 221                                                         San Juan Teposcolula
#> 222                                                                San Juan Yaeé
#> 223                                                             San Juan Yatzona
#> 224                                                             San Juan Yucuita
#> 225                                                                  San Lorenzo
#> 226                                                       San Lorenzo Albarradas
#> 227                                                       San Lorenzo Cacaotepec
#> 228                                                  San Lorenzo Cuaunecuiltitla
#> 229                                                       San Lorenzo Texmelúcan
#> 230                                                         San Lorenzo Victoria
#> 231                                                           San Lucas Camotlán
#> 232                                                            San Lucas Ojitlán
#> 233                                                           San Lucas Quiaviní
#> 234                                                          San Lucas Zoquiápam
#> 235                                                             San Luis Amatlán
#> 236                                                       San Marcial Ozolotepec
#> 237                                                           San Marcos Arteaga
#> 238                                                   San Martín de los Cansecos
#> 239                                                       San Martín Huamelúlpam
#> 240                                                          San Martín Itunyoso
#> 241                                                           San Martín Lachilá
#> 242                                                             San Martín Peras
#> 243                                                         San Martín Tilcajete
#> 244                                                          San Martín Toxpalan
#> 245                                                         San Martín Zacatepec
#> 246                                                            San Mateo Cajonos
#> 247                                                         Capulálpam de Méndez
#> 248                                                            San Mateo del Mar
#> 249                                                      San Mateo Yoloxochitlán
#> 250                                                          San Mateo Etlatongo
#> 251                                                            San Mateo Nejápam
#> 252                                                            San Mateo Peñasco
#> 253                                                              San Mateo Piñas
#> 254                                                          San Mateo Río Hondo
#> 255                                                           San Mateo Sindihui
#> 256                                                        San Mateo Tlapiltepec
#> 257                                                           San Melchor Betaza
#> 258                                                          San Miguel Achiutla
#> 259                                                     San Miguel Ahuehuetitlán
#> 260                                                           San Miguel Aloápam
#> 261                                                         San Miguel Amatitlán
#> 262                                                           San Miguel Amatlán
#> 263                                                           San Miguel Coatlán
#> 264                                                          San Miguel Chicahua
#> 265                                                         San Miguel Chimalapa
#> 266                                                        San Miguel del Puerto
#> 267                                                           San Miguel del Río
#> 268                                                            San Miguel Ejutla
#> 269                                                         San Miguel el Grande
#> 270                                                           San Miguel Huautla
#> 271                                                          San Miguel Mixtepec
#> 272                                                     San Miguel Panixtlahuaca
#> 273                                                             San Miguel Peras
#> 274                                                           San Miguel Piedras
#> 275                                                      San Miguel Quetzaltepec
#> 276                                                        San Miguel Santa Flor
#> 277                                                           Villa Sola de Vega
#> 278                                                        San Miguel Soyaltepec
#> 279                                                       San Miguel Suchixtepec
#> 280                                                        Villa Talea de Castro
#> 281                                                        San Miguel Tecomatlán
#> 282                                                           San Miguel Tenango
#> 283                                                       San Miguel Tequixtepec
#> 284                                                        San Miguel Tilquiápam
#> 285                                                         San Miguel Tlacamama
#> 286                                                        San Miguel Tlacotepec
#> 287                                                        San Miguel Tulancingo
#> 288                                                             San Miguel Yotao
#> 289                                                                  San Nicolás
#> 290                                                          San Nicolás Hidalgo
#> 291                                                            San Pablo Coatlán
#> 292                                                     San Pablo Cuatro Venados
#> 293                                                               San Pablo Etla
#> 294                                                             San Pablo Huitzo
#> 295                                                          San Pablo Huixtepec
#> 296                                                     San Pablo Macuiltianguis
#> 297                                                         San Pablo Tijaltepec
#> 298                                                     San Pablo Villa de Mitla
#> 299                                                           San Pablo Yaganiza
#> 300                                                            San Pedro Amuzgos
#> 301                                                            San Pedro Apóstol
#> 302                                                             San Pedro Atoyac
#> 303                                                            San Pedro Cajonos
#> 304                                               San Pedro Coxcaltepec Cántaros
#> 305                                                       San Pedro Comitancillo
#> 306                                                            San Pedro el Alto
#> 307                                                          San Pedro Huamelula
#> 308                                                         San Pedro Huilotepec
#> 309                                                           San Pedro Ixcatlán
#> 310                                                         San Pedro Ixtlahuaca
#> 311                                                       San Pedro Jaltepetongo
#> 312                                                            San Pedro Jicayán
#> 313                                                          San Pedro Jocotipac
#> 314                                                         San Pedro Juchatengo
#> 315                                                             San Pedro Mártir
#> 316                                                   San Pedro Mártir Quiechapa
#> 317                                                    San Pedro Mártir Yucuxaco
#> 318                                                           San Pedro Mixtepec
#> 319                                                           San Pedro Mixtepec
#> 320                                                            San Pedro Molinos
#> 321                                                             San Pedro Nopala
#> 322                                                       San Pedro Ocopetatillo
#> 323                                                           San Pedro Ocotepec
#> 324                                                           San Pedro Pochutla
#> 325                                                           San Pedro Quiatoni
#> 326                                                          San Pedro Sochiápam
#> 327                                                        San Pedro Tapanatepec
#> 328                                                            San Pedro Taviche
#> 329                                                        San Pedro Teozacoalco
#> 330                                                            San Pedro Teutila
#> 331                                                              San Pedro Tidaá
#> 332                                                         San Pedro Topiltepec
#> 333                                                          San Pedro Totolápam
#> 334                                                           Villa de Tututepec
#> 335                                                             San Pedro Yaneri
#> 336                                                              San Pedro Yólox
#> 337                                                 San Pedro y San Pablo Ayutla
#> 338                                                                Villa de Etla
#> 339                                            San Pedro y San Pablo Teposcolula
#> 340                                            San Pedro y San Pablo Tequixtepec
#> 341                                                           San Pedro Yucunama
#> 342                                                          San Raymundo Jalpan
#> 343                                                        San Sebastián Abasolo
#> 344                                                        San Sebastián Coatlán
#> 345                                                         San Sebastián Ixcapa
#> 346                                                    San Sebastián Nicananduta
#> 347                                                      San Sebastián Río Hondo
#> 348                                                San Sebastián Tecomaxtlahuaca
#> 349                                                       San Sebastián Teitipac
#> 350                                                          San Sebastián Tutla
#> 351                                                         San Simón Almolongas
#> 352                                                          San Simón Zahuatlán
#> 353                                                                    Santa Ana
#> 354                                                      Santa Ana Ateixtlahuaca
#> 355                                                         Santa Ana Cuauhtémoc
#> 356                                                          Santa Ana del Valle
#> 357                                                             Santa Ana Tavela
#> 358                                                         Santa Ana Tlapacoyan
#> 359                                                             Santa Ana Yareni
#> 360                                                            Santa Ana Zegache
#> 361                                                        Santa Catalina Quierí
#> 362                                                       Santa Catarina Cuixtla
#> 363                                                      Santa Catarina Ixtepeji
#> 364                                                       Santa Catarina Juquila
#> 365                                                      Santa Catarina Lachatao
#> 366                                                       Santa Catarina Loxicha
#> 367                                                     Santa Catarina Mechoacán
#> 368                                                         Santa Catarina Minas
#> 369                                                        Santa Catarina Quiané
#> 370                                                        Santa Catarina Tayata
#> 371                                                         Santa Catarina Ticuá
#> 372                                                      Santa Catarina Yosonotú
#> 373                                                     Santa Catarina Zapoquila
#> 374                                                          Santa Cruz Acatepec
#> 375                                                           Santa Cruz Amilpas
#> 376                                                          Santa Cruz de Bravo
#> 377                                                         Santa Cruz Itundujia
#> 378                                                          Santa Cruz Mixtepec
#> 379                                                           Santa Cruz Nundaco
#> 380                                                         Santa Cruz Papalutla
#> 381                                                   Santa Cruz Tacache de Mina
#> 382                                                           Santa Cruz Tacahua
#> 383                                                            Santa Cruz Tayata
#> 384                                                             Santa Cruz Xitla
#> 385                                                        Santa Cruz Xoxocotlán
#> 386                                                       Santa Cruz Zenzontepec
#> 387                                                              Santa Gertrudis
#> 388                                                         Santa Inés del Monte
#> 389                                                          Santa Inés Yatzeche
#> 390                                                       Santa Lucía del Camino
#> 391                                                       Santa Lucía Miahuatlán
#> 392                                                       Santa Lucía Monteverde
#> 393                                                          Santa Lucía Ocotlán
#> 394                                                         Santa María Alotepec
#> 395                                                           Santa María Apazco
#> 396                                                      Santa María la Asunción
#> 397                                                   Heroica Ciudad de Tlaxiaco
#> 398                                                          Ayoquezco de Aldama
#> 399                                                          Santa María Atzompa
#> 400                                                         Santa María Camotlán
#> 401                                                        Santa María Colotepec
#> 402                                                          Santa María Cortijo
#> 403                                                        Santa María Coyotepec
#> 404                                                       Santa María Chachoápam
#> 405                                                     Villa de Chilapa de Díaz
#> 406                                                       Santa María Chilchotla
#> 407                                                        Santa María Chimalapa
#> 408                                                      Santa María del Rosario
#> 409                                                         Santa María del Tule
#> 410                                                         Santa María Ecatepec
#> 411                                                          Santa María Guelacé
#> 412                                                       Santa María Guienagati
#> 413                                                         Santa María Huatulco
#> 414                                                    Santa María Huazolotitlán
#> 415                                                          Santa María Ipalapa
#> 416                                                         Santa María Ixcatlán
#> 417                                                        Santa María Jacatepec
#> 418                                               Santa María Jalapa del Marqués
#> 419                                                      Santa María Jaltianguis
#> 420                                                         Santa María Lachixío
#> 421                                                      Santa María Mixtequilla
#> 422                                                        Santa María Nativitas
#> 423                                                         Santa María Nduayaco
#> 424                                                       Santa María Ozolotepec
#> 425                                                           Santa María Pápalo
#> 426                                                          Santa María Peñoles
#> 427                                                           Santa María Petapa
#> 428                                                       Santa María Quiegolani
#> 429                                                             Santa María Sola
#> 430                                                       Santa María Tataltepec
#> 431                                                       Santa María Tecomavaca
#> 432                                                      Santa María Temaxcalapa
#> 433                                                    Santa María Temaxcaltepec
#> 434                                                         Santa María Teopoxco
#> 435                                                       Santa María Tepantlali
#> 436                                                      Santa María Texcatitlán
#> 437                                                   Santa María Tlahuitoltepec
#> 438                                                        Santa María Tlalixtac
#> 439                                                         Santa María Tonameca
#> 440                                                      Santa María Totolapilla
#> 441                                                           Santa María Xadani
#> 442                                                           Santa María Yalina
#> 443                                                          Santa María Yavesía
#> 444                                                        Santa María Yolotepec
#> 445                                                          Santa María Yosoyúa
#> 446                                                         Santa María Yucuhiti
#> 447                                                        Santa María Zacatepec
#> 448                                                           Santa María Zaniza
#> 449                                                        Santa María Zoquitlán
#> 450                                                           Santiago Amoltepec
#> 451                                                              Santiago Apoala
#> 452                                                             Santiago Apóstol
#> 453                                                              Santiago Astata
#> 454                                                             Santiago Atitlán
#> 455                                                         Santiago Ayuquililla
#> 456                                                        Santiago Cacaloxtepec
#> 457                                                            Santiago Camotlán
#> 458                                                          Santiago Comaltepec
#> 459                                                   Villa de Santiago Chazumba
#> 460                                                             Santiago Choápam
#> 461                                                             Santiago del Río
#> 462                                                       Santiago Huajolotitlán
#> 463                                                          Santiago Huauclilla
#> 464                                                     Santiago Ihuitlán Plumas
#> 465                                                         Santiago Ixcuintepec
#> 466                                                           Santiago Ixtayutla
#> 467                                                          Santiago Jamiltepec
#> 468                                                           Santiago Jocotepec
#> 469                                                         Santiago Juxtlahuaca
#> 470                                                          Santiago Lachiguiri
#> 471                                                              Santiago Lalopa
#> 472                                                            Santiago Laollaga
#> 473                                                              Santiago Laxopa
#> 474                                                        Santiago Llano Grande
#> 475                                                            Santiago Matatlán
#> 476                                                            Santiago Miltepec
#> 477                                                               Santiago Minas
#> 478                                                          Santiago Nacaltepec
#> 479                                                           Santiago Nejapilla
#> 480                                                            Santiago Nundiche
#> 481                                                               Santiago Nuyoó
#> 482                                                   Santiago Pinotepa Nacional
#> 483                                                      Santiago Suchilquitongo
#> 484                                                            Santiago Tamazola
#> 485                                                            Santiago Tapextla
#> 486                                                    Villa Tejúpam de la Unión
#> 487                                                             Santiago Tenango
#> 488                                                           Santiago Tepetlapa
#> 489                                                             Santiago Tetepec
#> 490                                                         Santiago Texcalcingo
#> 491                                                           Santiago Textitlán
#> 492                                                          Santiago Tilantongo
#> 493                                                               Santiago Tillo
#> 494                                                       Santiago Tlazoyaltepec
#> 495                                                              Santiago Xanica
#> 496                                                              Santiago Xiacuí
#> 497                                                            Santiago Yaitepec
#> 498                                                               Santiago Yaveo
#> 499                                                          Santiago Yolomécatl
#> 500                                                            Santiago Yosondúa
#> 501                                                           Santiago Yucuyachi
#> 502                                                           Santiago Zacatepec
#> 503                                                            Santiago Zoochila
#> 504                                                              Nuevo Zoquiápam
#> 505                                                        Santo Domingo Ingenio
#> 506                                                     Santo Domingo Albarradas
#> 507                                                        Santo Domingo Armenta
#> 508                                                      Santo Domingo Chihuitán
#> 509                                                     Santo Domingo de Morelos
#> 510                                                       Santo Domingo Ixcatlán
#> 511                                                          Santo Domingo Nuxaá
#> 512                                                     Santo Domingo Ozolotepec
#> 513                                                         Santo Domingo Petapa
#> 514                                                        Santo Domingo Roayaga
#> 515                                                    Santo Domingo Tehuantepec
#> 516                                                     Santo Domingo Teojomulco
#> 517                                                     Santo Domingo Tepuxtepec
#> 518                                                     Santo Domingo Tlatayápam
#> 519                                                     Santo Domingo Tomaltepec
#> 520                                                         Santo Domingo Tonalá
#> 521                                                     Santo Domingo Tonaltepec
#> 522                                                        Santo Domingo Xagacía
#> 523                                                     Santo Domingo Yanhuitlán
#> 524                                                       Santo Domingo Yodohino
#> 525                                                      Santo Domingo Zanatepec
#> 526                                                          Santos Reyes Nopala
#> 527                                                          Santos Reyes Pápalo
#> 528                                                       Santos Reyes Tepejillo
#> 529                                                          Santos Reyes Yucuná
#> 530                                                          Santo Tomás Jalieza
#> 531                                                       Santo Tomás Mazaltepec
#> 532                                                         Santo Tomás Ocotepec
#> 533                                                      Santo Tomás Tamazulapan
#> 534                                                          San Vicente Coatlán
#> 535                                                         San Vicente Lachixío
#> 536                                                             San Vicente Nuñú
#> 537                                                                 Silacayoápam
#> 538                                                          Sitio de Xitlapehua
#> 539                                                                 Soledad Etla
#> 540                                            Villa de Tamazulápam del Progreso
#> 541                                                          Tanetze de Zaragoza
#> 542                                                                      Taniche
#> 543                                                         Tataltepec de Valdés
#> 544                                                  Teococuilco de Marcos Pérez
#> 545                                                    Teotitlán de Flores Magón
#> 546                                                          Teotitlán del Valle
#> 547                                                                     Teotongo
#> 548                                                   Tepelmeme Villa de Morelos
#> 549 Heroica Villa Tezoatlán de Segura y Luna, Cuna de la Independencia de Oaxaca
#> 550                                                   San Jerónimo Tlacochahuaya
#> 551                                                       Tlacolula de Matamoros
#> 552                                                            Tlacotepec Plumas
#> 553                                                         Tlalixtac de Cabrera
#> 554                                                  Totontepec Villa de Morelos
#> 555                                                            Trinidad Zaachila
#> 556                                                    La Trinidad Vista Hermosa
#> 557                                                                Unión Hidalgo
#> 558                                                              Valerio Trujano
#> 559                                             San Juan Bautista Valle Nacional
#> 560                                                             Villa Díaz Ordaz
#> 561                                                                         Yaxe
#> 562                                          Magdalena Yodocono de Porfirio Díaz
#> 563                                                                       Yogana
#> 564                                                       Yutanduchi de Guerrero
#> 565                                                            Villa de Zaachila
#> 566                                                         San Mateo Yucutindoo
#> 567                                                           Zapotitlán Lagunas
#> 568                                                            Zapotitlán Palmas
#> 569                                                       Santa Inés de Zaragoza
#> 570                                                          Zimatlán de Álvarez
#>     viviendas ocupantes_por_vivienda pct_viv_agua_entubada pct_viv_drenaje
#> 1         210                   3.35                100.00           97.14
#> 2       13313                   3.12                 95.69           95.22
#> 3         771                   3.13                 89.75           45.78
#> 4         306                   3.13                 99.67           90.20
#> 5        5126                   2.79                 98.73           99.04
#> 6        6441                   3.27                 90.96           91.76
#> 7         737                   2.90                 95.25           76.93
#> 8         262                   2.69                100.00           98.09
#> 9        2157                   3.27                 93.93           95.32
#> 10       4552                   2.91                 96.57           99.12
#> 11        324                   3.94                 99.69           90.74
#> 12       2636                   4.07                 94.99           73.75
#> 13        943                   3.06                 99.68           96.92
#> 14       9332                   2.94                 99.71           99.37
#> 15       1319                   4.22                 94.16           47.31
#> 16       1766                   5.15                 98.53           40.83
#> 17       1026                   3.30                 95.52           75.24
#> 18        273                   3.02                 93.77           91.58
#> 19        817                   3.04                 99.88           94.74
#> 20       1058                   4.17                 98.58           96.41
#> 21       4314                   3.20                 97.57           98.19
#> 22        280                   2.51                 95.00           85.71
#> 23       9495                   3.56                 69.08           91.36
#> 24        959                   3.31                 97.81           87.49
#> 25       3388                   3.20                 74.09           99.03
#> 26       2761                   3.28                 94.42           77.36
#> 27        678                   2.82                 97.20           72.71
#> 28       6165                   3.45                 91.97           91.71
#> 29       1064                   3.58                 96.33           86.84
#> 30       2748                   3.07                 99.49           99.85
#> 31       2381                   3.12                 99.71           79.29
#> 32        324                   3.12                 94.14           96.60
#> 33        834                   3.52                 97.60           97.84
#> 34        327                   3.17                 82.26           99.08
#> 35        185                   2.98                100.00           98.92
#> 36       1703                   3.23                 99.47           85.26
#> 37       1113                   3.51                 98.83           91.46
#> 38        504                   3.27                 99.80           92.06
#> 39      22910                   3.37                 96.11           98.64
#> 40       1597                   3.79                 64.12           65.00
#> 41       8547                   3.39                 77.45           82.23
#> 42       2461                   3.38                 99.72           95.86
#> 43      32059                   3.54                 96.79           99.39
#> 44      13768                   2.98                 98.05           98.77
#> 45       2558                   3.38                 96.44           98.67
#> 46        978                   2.92                 86.96           85.52
#> 47         32                   2.62                100.00           93.75
#> 48        275                   4.70                 99.27            6.55
#> 49        328                   3.58                 86.89           28.96
#> 50        996                   3.32                 99.20           29.42
#> 51       1079                   4.52                 89.25           63.58
#> 52       2279                   2.90                 87.19           96.58
#> 53        437                   2.78                 99.54           98.86
#> 54        153                   3.01                100.00           99.35
#> 55       1052                   3.37                 98.57           96.67
#> 56        396                   3.24                 99.75           98.23
#> 57      11842                   3.10                 87.16           97.37
#> 58       3436                   3.41                 92.96           87.46
#> 59      15254                   3.48                 96.29           86.44
#> 60        694                   3.80                 98.56           71.76
#> 61        851                   3.45                 94.12           88.37
#> 62        147                   2.90                100.00           97.96
#> 63       1250                   3.43                 97.44           98.00
#> 64       2648                   3.27                 95.77           97.02
#> 65        305                   3.02                 99.02           94.75
#> 66       1934                   2.84                 94.83           99.43
#> 67      82017                   3.20                 97.51           99.67
#> 68       7966                   3.53                 78.61           84.85
#> 69        809                   3.75                 78.00           67.74
#> 70       1736                   3.53                 93.32           94.18
#> 71        899                   3.37                 91.55           88.65
#> 72       2280                   3.75                 76.40           37.37
#> 73      10968                   3.20                 99.27           93.55
#> 74        131                   3.17                100.00           95.42
#> 75       1010                   2.58                 99.90           99.11
#> 76        888                   3.42                 99.77           89.75
#> 77       1241                   3.60                 93.23           96.45
#> 78        382                   3.19                 96.60           94.24
#> 79      27253                   3.08                 92.93           99.31
#> 80        511                   2.82                 99.22           96.09
#> 81        575                   3.03                 98.43           96.17
#> 82       1162                   3.32                 98.28           95.27
#> 83       3405                   3.44                 98.30           99.18
#> 84       1391                   3.08                 99.86           97.84
#> 85       5256                   4.65                 99.12           60.81
#> 86        338                   2.66                 99.41           35.50
#> 87       1811                   3.42                 79.79           95.58
#> 88        746                   3.28                 94.91           79.36
#> 89        609                   3.45                 99.51           97.04
#> 90       1941                   3.28                 88.05           98.51
#> 91       2054                   3.11                 98.05           99.03
#> 92        480                   3.43                 96.04           73.33
#> 93        169                   2.86                 98.82           66.86
#> 94        608                   2.94                 95.56           42.27
#> 95       1158                   3.91                 91.62           33.85
#> 96        252                   3.15                 98.02           97.22
#> 97        470                   3.28                 99.79          100.00
#> 98       1142                   3.62                 98.34           56.83
#> 99        112                   3.49                 84.82           91.07
#> 100       114                   2.61                100.00           96.49
#> 101       218                   3.45                100.00           77.52
#> 102      1794                   3.35                 84.11           97.94
#> 103      1632                   3.60                 72.18           96.94
#> 104       758                   3.46                 98.81           13.85
#> 105      1899                   3.69                 99.95           76.41
#> 106        79                   3.00                100.00          100.00
#> 107      7238                   3.57                 91.17           98.07
#> 108       868                   3.23                 96.27           93.03
#> 109       362                   3.43                 98.62           98.07
#> 110       475                   3.61                 98.32           19.16
#> 111      1149                   3.82                 85.90           85.64
#> 112       940                   2.74                 99.36           97.98
#> 113       871                   3.50                 98.97           62.46
#> 114       206                   2.73                100.00           97.57
#> 115      3370                   3.20                 97.03           97.98
#> 116      1092                   3.49                 96.52           89.65
#> 117       577                   3.61                 98.44           74.18
#> 118       698                   3.12                 99.28           93.98
#> 119       128                   2.61                100.00           65.62
#> 120        91                   3.12                100.00           97.80
#> 121       208                   2.74                 98.08           77.40
#> 122       213                   2.99                 99.06           97.65
#> 123       708                   3.46                 95.90           55.79
#> 124      5978                   3.53                 93.43           98.29
#> 125      3417                   3.85                 98.19           86.48
#> 126      1421                   3.67                 94.02           41.73
#> 127       389                   3.21                 96.66           23.14
#> 128       475                   2.60                 99.79           99.16
#> 129       109                   2.75                100.00          100.00
#> 130      1950                   3.04                 82.46           97.95
#> 131      2908                   3.89                 96.94           92.54
#> 132       355                   3.45                 92.39           81.97
#> 133      1149                   3.09                 95.04           37.60
#> 134      7283                   3.76                 81.00           89.17
#> 135      2202                   3.79                 87.87           58.27
#> 136      3302                   3.90                 95.76           69.78
#> 137       900                   3.55                 96.11           44.44
#> 138       181                   2.49                100.00           97.79
#> 139       544                   3.53                 97.06           72.61
#> 140       259                   3.05                    NA              NA
#> 141      2714                   3.34                 78.63           97.24
#> 142       250                   2.91                100.00           96.80
#> 143      3346                   2.90                 98.51           98.66
#> 144       357                   2.77                 96.92           66.11
#> 145      1906                   3.16                 82.37           96.69
#> 146       663                   3.90                 97.29           41.33
#> 147       138                   2.82                 92.03           60.14
#> 148       497                   3.90                 97.38           74.04
#> 149       522                   3.61                 98.85           86.21
#> 150      3939                   3.97                 95.23           92.79
#> 151       100                   2.74                 99.00           94.00
#> 152       520                   4.35                 70.77           69.23
#> 153      1420                   3.35                 96.06           93.17
#> 154       646                   3.47                 99.23           71.21
#> 155       268                   4.11                 91.42           85.82
#> 156      1164                   3.02                 99.91           98.97
#> 157      5741                   3.15                 99.29           99.70
#> 158       584                   3.52                 98.97           75.86
#> 159      1269                   3.80                 98.90           92.20
#> 160       439                   3.15                 97.49           91.80
#> 161       841                   2.94                 81.09           81.09
#> 162       594                   3.54                 60.10           85.69
#> 163       437                   3.09                 98.63           82.38
#> 164       790                   3.49                 92.91           98.10
#> 165       478                   3.26                 94.77           84.52
#> 166      2938                   3.31                 99.25           94.93
#> 167       551                   3.82                 97.46           32.12
#> 168       295                   2.73                 98.31           95.59
#> 169      1077                   3.30                 41.04           89.42
#> 170       858                   3.85                 82.40           19.46
#> 171      4775                   3.54                 45.76           57.57
#> 172       167                   2.46                 98.80           98.80
#> 173       504                   2.88                 99.60           98.02
#> 174      1405                   3.38                 98.58           99.15
#> 175       364                   3.82                 99.45           82.42
#> 176       852                   3.07                 80.16           93.78
#> 177      3132                   3.27                 99.52           90.16
#> 178      2099                   3.35                 97.24           97.38
#> 179       433                   3.23                 98.61           94.46
#> 180       764                   3.01                 98.04           93.98
#> 181       147                   2.60                 98.64           97.96
#> 182       537                   3.54                 89.39           63.87
#> 183       396                   3.42                 95.45           97.47
#> 184     51983                   3.04                 97.37           98.25
#> 185      2441                   3.37                 88.90           95.70
#> 186       143                   3.12                 99.30           97.90
#> 187       550                   3.23                 92.73           76.91
#> 188      2763                   3.51                 90.30           96.53
#> 189       730                   4.11                 99.59           52.19
#> 190      7328                   3.30                 89.45           92.71
#> 191       112                   2.91                100.00           85.71
#> 192       447                   3.24                 98.43           98.21
#> 193       765                   3.63                 99.74           98.95
#> 194       446                   2.98                 99.55           99.55
#> 195       372                   2.59                 82.80           51.08
#> 196       141                   2.99                100.00           98.58
#> 197      1018                   3.16                 95.28           95.68
#> 198      9767                   3.06                 91.89           95.31
#> 199       125                   3.08                 78.40           92.80
#> 200      1056                   3.19                 99.34           92.61
#> 201       582                   3.03                 98.45           91.58
#> 202      1182                   3.93                 96.11           73.52
#> 203       856                   4.09                 99.18           38.20
#> 204       196                   2.98                 98.47           98.98
#> 205      5267                   3.53                 94.70           72.83
#> 206       699                   3.27                 99.14           96.42
#> 207      6081                   3.52                 95.28           93.52
#> 208      2570                   2.76                 95.41           64.44
#> 209       181                   2.88                100.00           97.24
#> 210      1772                   3.20                 99.55           22.91
#> 211       743                   4.03                 73.62           49.39
#> 212       833                   3.90                 96.52           31.81
#> 213       955                   4.08                 99.69           85.13
#> 214       548                   3.25                 99.81           97.40
#> 215       255                   3.17                 98.82           83.92
#> 216       351                   3.23                100.00           98.86
#> 217       884                   3.34                 47.85           55.32
#> 218       149                   3.12                 99.33           77.18
#> 219       768                   3.46                 94.92           93.62
#> 220       778                   3.15                 99.61           87.15
#> 221       424                   3.19                 96.23           83.02
#> 222       440                   2.95                 98.18           97.50
#> 223       132                   3.31                100.00          100.00
#> 224       196                   3.17                100.00           88.78
#> 225      1832                   3.29                 89.63           89.41
#> 226       898                   3.26                 98.00           94.54
#> 227      6143                   3.39                 92.28           96.73
#> 228       168                   4.14                 97.62           89.88
#> 229      1634                   5.14                 99.39           36.72
#> 230       270                   3.21                 99.63           98.15
#> 231       859                   3.85                 96.62           87.43
#> 232      5734                   3.79                 87.48           84.88
#> 233       454                   3.61                 99.78           95.37
#> 234      1808                   3.47                 87.44           79.42
#> 235      1125                   3.28                 97.60           80.98
#> 236       323                   3.67                 99.69           15.48
#> 237       379                   3.04                 98.42           97.89
#> 238       273                   3.64                 99.63           98.53
#> 239       325                   2.67                 95.08           58.46
#> 240       651                   3.93                 89.40            7.53
#> 241       337                   3.09                100.00           81.01
#> 242      2384                   4.97                 98.99           63.88
#> 243       513                   3.75                 95.91           80.51
#> 244      1098                   3.57                 98.00           97.45
#> 245       361                   3.50                 46.26           93.07
#> 246       195                   3.14                100.00          100.00
#> 247       462                   3.21                100.00           99.35
#> 248      3998                   3.99                 63.38           84.22
#> 249       992                   3.62                 95.67           94.86
#> 250       396                   3.22                 97.73           85.61
#> 251       282                   3.70                 97.52           98.94
#> 252       645                   3.44                 97.83           26.05
#> 253       574                   2.89                 71.43           74.22
#> 254      1016                   3.50                 96.65           76.48
#> 255       576                   3.42                 97.92           79.69
#> 256        66                   3.24                100.00           98.48
#> 257       322                   3.12                 98.76           92.86
#> 258       219                   2.86                 98.17           88.13
#> 259       571                   3.74                 97.72           91.59
#> 260       526                   3.37                 98.86           99.24
#> 261      1868                   3.74                 88.06           78.80
#> 262       291                   2.98                 99.31           70.79
#> 263       831                   3.40                 99.28           83.03
#> 264       659                   3.07                 96.97           55.39
#> 265      2065                   3.19                 77.63           93.51
#> 266      2639                   3.25                 96.67           92.27
#> 267        75                   2.67                100.00           89.33
#> 268       320                   3.52                 98.44           97.19
#> 269      1234                   2.99                 99.11           55.07
#> 270       383                   3.08                 80.94           40.73
#> 271       612                   4.73                 94.12           26.96
#> 272      1389                   4.31                 98.99           93.81
#> 273       783                   3.93                 93.74           38.06
#> 274       377                   3.27                 70.82            5.57
#> 275      2290                   3.55                 88.38           90.13
#> 276       222                   3.00                100.00           89.64
#> 277      3544                   3.61                 96.67           61.20
#> 278     12280                   3.38                 75.30           87.96
#> 279       709                   3.80                 98.73           24.54
#> 280       689                   2.64                 99.56           98.98
#> 281       122                   2.57                100.00           99.18
#> 282       238                   2.85                 97.06           92.44
#> 283       333                   3.18                 97.30           96.70
#> 284       665                   3.86                 94.44           83.31
#> 285      1050                   3.38                 94.38           90.67
#> 286       935                   3.16                 97.33           97.11
#> 287       114                   2.64                 99.12           99.12
#> 288       195                   3.38                100.00           98.46
#> 289       333                   3.24                 99.10           97.60
#> 290       289                   3.44                 95.50           96.19
#> 291      1172                   3.50                 98.72           76.02
#> 292       306                   3.92                 92.16           70.26
#> 293      5924                   3.07                 97.16           97.81
#> 294      2281                   3.29                 95.53           89.87
#> 295      2901                   3.53                 98.07           98.59
#> 296       263                   2.99                100.00           99.24
#> 297       633                   3.73                 99.53           35.39
#> 298      4119                   3.43                 91.55           89.75
#> 299       361                   3.10                100.00           98.89
#> 300      2233                   3.26                 93.55           90.15
#> 301       453                   3.35                 97.79           99.78
#> 302      1173                   3.67                 91.73           82.86
#> 303       385                   2.80                100.00           98.96
#> 304       216                   2.93                 97.69           96.30
#> 305      1479                   2.80                 99.80           99.66
#> 306       974                   3.97                 99.49           83.98
#> 307      3651                   2.92                 95.12           95.97
#> 308       967                   3.57                 98.97           97.83
#> 309      2866                   3.32                 79.38           90.40
#> 310      4539                   3.61                 70.10           89.12
#> 311       169                   2.92                 98.82           13.02
#> 312      2977                   3.77                 75.78           90.53
#> 313       290                   2.51                 99.31           56.55
#> 314       499                   3.29                 99.40           99.00
#> 315       436                   3.72                 88.53           36.93
#> 316       208                   3.01                 99.52           85.58
#> 317       433                   2.79                 91.45           51.04
#> 318     18674                   3.09                 98.06           98.95
#> 319       276                   2.92                 98.55           94.93
#> 320       224                   2.84                 99.55           59.82
#> 321       196                   3.16                 98.98           96.43
#> 322       233                   3.18                 97.85           96.57
#> 323       477                   3.55                 99.16           81.76
#> 324     15384                   3.35                 94.64           95.48
#> 325      3462                   3.58                 94.25           87.84
#> 326      1238                   3.92                 95.15           72.29
#> 327      5135                   3.05                 94.06           97.92
#> 328       408                   3.56                 98.28           42.16
#> 329       411                   3.04                 96.59           83.70
#> 330      1198                   3.44                 98.91           87.56
#> 331       356                   2.55                 99.44           89.61
#> 332       120                   2.68                100.00           99.17
#> 333       988                   3.31                 99.60           97.87
#> 334     15262                   3.18                 94.83           94.52
#> 335       275                   3.08                 99.27           99.64
#> 336       503                   3.14                 99.60           94.63
#> 337      1544                   3.14                 96.96           72.99
#> 338      3086                   3.45                 94.39           95.69
#> 339      1648                   2.71                 96.84           91.44
#> 340       613                   2.46                 97.06           97.72
#> 341        79                   3.11                 98.73           96.20
#> 342      1600                   3.08                 98.94           97.38
#> 343       593                   3.29                 95.78           80.10
#> 344       935                   3.23                 99.47           84.92
#> 345      1204                   3.21                 85.30           96.76
#> 346       504                   2.95                100.00           99.21
#> 347      1081                   3.85                 99.63           30.06
#> 348      2686                   3.33                 96.98           87.30
#> 349       683                   3.29                 70.42           60.91
#> 350      5835                   3.05                 99.78           99.90
#> 351       835                   3.21                 97.01           86.11
#> 352       698                   5.33                 92.41           52.87
#> 353       612                   3.57                 95.10           59.15
#> 354       126                   3.33                100.00           99.21
#> 355       181                   3.17                 99.45           59.12
#> 356       620                   3.24                 87.74           96.45
#> 357       253                   2.77                 98.81           75.89
#> 358       592                   3.21                 95.27           88.01
#> 359       213                   2.44                100.00           72.30
#> 360      1218                   3.19                 97.78           71.59
#> 361       223                   3.27                100.00           56.95
#> 362       459                   3.19                 96.95           98.47
#> 363       772                   3.53                 98.96           88.99
#> 364      4614                   4.01                 98.89           78.59
#> 365       385                   2.83                 99.22           95.84
#> 366       884                   3.73                 99.10           85.97
#> 367      1263                   3.73                 83.69           96.28
#> 368       614                   3.44                 95.28           47.07
#> 369       682                   3.08                 99.71           99.41
#> 370       234                   2.94                 99.57           60.68
#> 371       385                   2.56                 98.18           57.14
#> 372       392                   2.71                 92.07           24.04
#> 373       131                   2.74                 98.47           96.95
#> 374       406                   3.87                 97.54           70.69
#> 375      4280                   3.34                 98.86           99.72
#> 376        86                   3.30                100.00           95.35
#> 377      3032                   3.27                 92.38           43.47
#> 378      1021                   3.52                 96.67           74.93
#> 379       818                   3.24                 95.72           24.08
#> 380       655                   3.34                 96.95           81.22
#> 381       791                   3.49                 99.49           94.94
#> 382       336                   3.22                 98.81           58.04
#> 383       172                   3.22                 98.84           68.02
#> 384      1125                   4.10                 97.87           87.64
#> 385     34637                   3.30                 89.59           97.94
#> 386      4285                   4.08                 98.13           34.26
#> 387       805                   3.23                 98.26           96.15
#> 388       681                   4.02                 92.95           41.85
#> 389       226                   3.64                 99.56           90.27
#> 390     15104                   2.99                 99.58           99.86
#> 391       802                   3.80                 98.50           44.64
#> 392      1404                   3.23                 88.46           27.71
#> 393      1085                   3.90                 96.87           68.11
#> 394       837                   3.35                 98.33           86.86
#> 395       449                   2.95                 87.53           26.73
#> 396       912                   3.13                 93.64           83.33
#> 397     13028                   3.29                 92.48           78.92
#> 398      1510                   3.28                 99.47           90.99
#> 399     13628                   3.32                 92.79           98.52
#> 400       541                   3.00                 98.89           96.12
#> 401      9057                   3.48                 96.59           97.11
#> 402       344                   2.74                 97.09           94.77
#> 403      1138                   3.35                 96.31           96.92
#> 404       262                   2.82                 98.85           80.15
#> 405       577                   2.95                 99.31           98.96
#> 406      5771                   3.53                 60.37           69.23
#> 407      3065                   3.30                    NA              NA
#> 408       159                   3.11                 95.60           55.35
#> 409      2662                   3.26                 97.86           99.81
#> 410       954                   3.61                 85.95           95.39
#> 411       249                   3.41                 97.99           97.99
#> 412       972                   3.33                 98.15           93.31
#> 413     20634                   3.02                 92.70           97.14
#> 414      3710                   3.04                 96.01           96.71
#> 415      1306                   3.43                 99.85           98.47
#> 416       168                   2.82                 95.83           99.40
#> 417      2814                   3.45                 97.62           78.25
#> 418      3947                   2.93                 97.62           98.58
#> 419       199                   3.14                 99.50           93.47
#> 420       422                   4.00                 98.34           38.39
#> 421      1638                   2.96                 98.29           98.66
#> 422       212                   2.50                 98.58           86.79
#> 423       144                   2.80                 97.92           92.36
#> 424       973                   3.46                 99.08           69.27
#> 425       629                   3.20                 98.57           40.22
#> 426      1637                   4.88                 92.00            9.84
#> 427      5644                   3.11                 91.67           98.14
#> 428       536                   3.97                 97.57           80.97
#> 429       452                   3.24                 97.79           74.34
#> 430        88                   2.77                 97.73           89.77
#> 431       494                   3.54                 96.15           83.60
#> 432       307                   2.84                100.00          100.00
#> 433       641                   4.00                 97.35           64.27
#> 434      1126                   3.44                 96.80           92.98
#> 435       947                   3.58                 99.47           76.87
#> 436       281                   3.07                 86.12           63.70
#> 437      2654                   3.61                 98.38           30.44
#> 438       481                   3.54                 98.96           89.81
#> 439      8040                   3.55                 91.95           84.12
#> 440       252                   2.63                 99.21           77.38
#> 441      2531                   3.92                 95.18           96.80
#> 442        85                   2.76                 98.82           94.12
#> 443       146                   2.86                100.00           94.52
#> 444       160                   2.99                 99.38           50.62
#> 445       432                   4.35                 98.38           12.50
#> 446      1891                   3.17                 96.56           45.37
#> 447      4256                   3.47                 99.69           97.70
#> 448       570                   4.53                 99.82           50.35
#> 449      1015                   3.16                 95.86           96.16
#> 450      2894                   4.36                 84.21           15.20
#> 451       335                   2.73                 74.33           47.16
#> 452      1182                   3.52                 95.35           94.42
#> 453      1339                   2.85                 98.06           96.79
#> 454       945                   3.37                 96.40           53.86
#> 455       826                   3.40                 89.35           73.85
#> 456       559                   3.30                 97.85           96.06
#> 457       864                   3.34                 99.65           92.25
#> 458       323                   3.23                 99.07           97.52
#> 459      1711                   2.74                 94.27           95.38
#> 460      1616                   3.56                 98.08           51.67
#> 461       208                   2.88                 97.60           95.67
#> 462      1287                   3.33                 98.21           95.57
#> 463       196                   2.57                 98.98           90.82
#> 464       144                   2.85                 97.22           97.22
#> 465       432                   3.55                 99.54           96.53
#> 466      3627                   3.63                 94.04           63.50
#> 467      5722                   3.01                 96.91           93.92
#> 468      3742                   3.80                 94.95           79.74
#> 469      9275                   4.08                 96.77           82.58
#> 470      1478                   2.87                 98.65           76.93
#> 471       131                   3.06                100.00           99.24
#> 472      1053                   2.91                 98.86           98.10
#> 473       364                   3.33                100.00           93.41
#> 474      1049                   2.89                 98.57           95.81
#> 475      3137                   3.67                 96.84           97.55
#> 476       135                   2.99                 98.52           89.63
#> 477       377                   3.50                 90.45           88.06
#> 478       519                   2.78                 93.83           68.02
#> 479        74                   2.12                100.00           81.08
#> 480       309                   2.98                 96.76           44.34
#> 481       538                   3.06                 99.44           35.13
#> 482     17028                   3.17                 90.06           94.46
#> 483      3557                   3.49                 91.43           85.04
#> 484      1152                   3.64                 89.76           94.62
#> 485       781                   3.51                 90.52           88.35
#> 486       753                   3.30                 93.76           94.95
#> 487       601                   3.35                 92.01           62.56
#> 488        42                   3.10                100.00           92.86
#> 489      1379                   3.42                 97.61           86.73
#> 490       740                   3.64                 94.86           91.76
#> 491       708                   4.76                 97.03           54.80
#> 492       946                   2.77                 85.73           46.83
#> 493       165                   3.10                 99.39           92.12
#> 494      1360                   4.03                 96.10           18.90
#> 495       748                   3.52                 92.65           25.40
#> 496       524                   3.21                 99.43           84.54
#> 497       944                   4.20                 99.68           82.94
#> 498      2528                   3.45                 55.02           91.18
#> 499       748                   2.87                 97.33           97.86
#> 500      2260                   3.03                 99.25           73.10
#> 501       329                   2.85                 97.87           95.74
#> 502      1479                   3.52                 94.46           46.79
#> 503       131                   2.91                100.00           99.24
#> 504       436                   3.39                 99.77           99.31
#> 505      2700                   2.81                 99.11           99.22
#> 506       240                   3.25                100.00           98.75
#> 507       976                   2.94                 97.13           88.42
#> 508       570                   2.78                 97.37           99.12
#> 509      2587                   4.36                 95.40           53.88
#> 510       226                   2.99                 90.27           85.40
#> 511       986                   3.23                 77.18           56.29
#> 512       258                   3.79                 99.61           84.11
#> 513      2966                   3.19                 98.62           98.11
#> 514       300                   3.43                 98.33           86.00
#> 515     22180                   3.20                 96.70           98.38
#> 516      1319                   3.65                 99.70           90.90
#> 517      1616                   3.60                 98.02           29.15
#> 518        46                   2.78                100.00           82.61
#> 519       990                   3.45                 95.96           97.98
#> 520      2484                   3.29                 97.10           97.50
#> 521        87                   2.77                 97.70           96.55
#> 522       345                   3.34                 99.13           94.49
#> 523       535                   2.95                 97.76           94.95
#> 524        98                   2.93                100.00          100.00
#> 525      4332                   3.01                 88.41           97.25
#> 526      4827                   3.52                 98.14           91.57
#> 527       559                   3.86                 99.11           38.46
#> 528       258                   2.77                 99.61           99.22
#> 529       311                   4.41                 86.17           88.75
#> 530       868                   3.84                 78.57           52.19
#> 531       748                   3.48                 95.99           94.39
#> 532      1208                   3.30                 95.86           37.50
#> 533       787                   3.55                 98.09           94.03
#> 534       929                   3.65                 97.52           46.82
#> 535       565                   4.06                100.00           17.52
#> 536       150                   2.80                 98.00           96.00
#> 537      1977                   3.44                 98.74           97.27
#> 538       213                   3.51                 99.06           90.61
#> 539      2477                   3.43                 90.35           94.91
#> 540      2645                   3.24                 98.15           99.02
#> 541       519                   2.84                 99.81           99.04
#> 542       257                   3.45                 99.22           55.25
#> 543      1460                   3.73                 99.18           69.45
#> 544       211                   3.40                100.00           98.10
#> 545      2863                   3.32                 93.85           98.04
#> 546      2011                   3.57                 94.38           86.28
#> 547       358                   2.93                 98.60           98.04
#> 548       625                   3.14                 77.92           93.28
#> 549      3444                   3.18                 98.52           90.24
#> 550      1807                   3.43                 91.53           81.35
#> 551      9406                   3.24                 95.25           95.24
#> 552       145                   2.59                 97.93           97.93
#> 553      3487                   3.52                 94.58           98.31
#> 554      1790                   3.73                 99.50           62.12
#> 555       914                   3.54                 86.76           91.90
#> 556        94                   3.06                100.00           98.94
#> 557      4545                   3.15                 99.47           99.36
#> 558       426                   3.34                 99.06           82.86
#> 559      7063                   3.43                 94.14           94.87
#> 560      2159                   3.43                 98.80           92.82
#> 561       939                   3.07                 96.59            7.14
#> 562       526                   3.27                100.00           93.16
#> 563       376                   3.16                 99.20           77.93
#> 564       403                   2.71                 87.34           64.27
#> 565     13744                   3.65                 76.19           89.68
#> 566       748                   3.38                 95.59           56.28
#> 567       897                   3.74                 78.15           96.66
#> 568       383                   3.22                 95.56           94.26
#> 569       499                   2.61                 64.73           64.73
#> 570      7205                   3.40                 92.60           91.37
#>     pct_viv_internet pct_viv_computadora pct_viv_auto pct_viv_agua_dentro
#> 1              70.48               20.48        15.71               14.29
#> 2              54.99               11.82        30.96               37.47
#> 3              58.11               10.89        20.75                7.91
#> 4              59.48               17.97        22.55               21.90
#> 5              62.80               23.35        32.15               58.56
#> 6              60.04               27.22        33.63               48.56
#> 7              19.95                5.56        30.80               35.41
#> 8              56.49                9.54        17.18               43.51
#> 9              52.39                7.00        12.10               66.67
#> 10             58.73               32.07        42.53               68.43
#> 11             30.86                8.95        27.47                8.02
#> 12             64.72               11.84        12.11               41.20
#> 13             67.97               24.18        47.30               75.72
#> 14             78.60               34.83        33.84               77.93
#> 15             32.75                2.65        29.95                4.02
#> 16             20.10                2.77        24.24               21.74
#> 17             44.15                4.68        31.29               14.62
#> 18             42.12                5.49        34.07               32.97
#> 19             33.54                4.53        14.20               29.25
#> 20             45.56               21.74        34.03               49.15
#> 21             61.43               18.10        25.22               63.84
#> 22             45.00               11.07        27.86               45.36
#> 23             60.75               29.30        36.40               38.55
#> 24             34.93                5.32        11.05               54.95
#> 25             48.88               14.02        27.13               34.00
#> 26             60.56               15.61        39.37               25.28
#> 27             27.88                5.16         8.26               41.30
#> 28             45.29               13.48        35.84               58.80
#> 29             52.82                6.58         6.48               14.38
#> 30             80.41               41.01        44.65               92.18
#> 31             62.54               17.47        29.99               60.31
#> 32             42.28                4.32        39.20               43.52
#> 33             76.62               41.73        56.24               69.06
#> 34             33.03                7.03        41.59               27.22
#> 35             76.22               47.57        45.95               82.70
#> 36             79.15                8.69         7.99               54.55
#> 37             43.13                7.19        28.84               40.34
#> 38             48.61                7.74        11.11               64.09
#> 39             65.78               38.02        46.94               71.33
#> 40             37.45                3.19         4.26                8.77
#> 41             38.80               15.40        11.64               28.98
#> 42             68.06               27.79        23.77               83.58
#> 43             72.39               26.34        21.56               61.86
#> 44             57.83               18.15        24.17               72.16
#> 45             74.28               47.03        47.97               63.37
#> 46             64.68               12.22        37.17               29.67
#> 47             43.75               18.75        43.75               87.50
#> 48             49.82                2.18        25.45               37.45
#> 49             35.98                9.15        17.38               41.46
#> 50             53.87               10.64        26.00                5.22
#> 51             29.56                6.21        46.15               33.36
#> 52             58.32               21.68        25.84               55.24
#> 53             59.95               21.97        32.95               17.62
#> 54             67.97               18.30        36.60               59.48
#> 55             25.38               10.93        31.46               32.13
#> 56             17.42                5.30        16.92               13.64
#> 57             60.93               19.35        28.29               47.59
#> 58             27.21                4.07         6.61                9.55
#> 59             60.77               24.82        34.25               46.85
#> 60             41.79                5.62        14.99               45.10
#> 61             46.77                9.40        42.54               17.63
#> 62             81.63               19.05        21.77               83.67
#> 63             77.60               42.40        44.00               59.60
#> 64             49.02               13.63        27.91               20.96
#> 65             20.07                8.52        39.34               24.59
#> 66             37.44               13.91        23.27               33.35
#> 67             83.32               56.29        47.62               87.62
#> 68             62.55               26.35        36.29               58.94
#> 69             15.95                1.24        15.82               32.63
#> 70             61.98               10.71        11.41               34.04
#> 71             36.71               11.79        15.46               47.50
#> 72             47.85               13.73        28.55               22.15
#> 73             48.00               20.98        28.03               57.51
#> 74             40.46                0.00         4.58                6.87
#> 75             39.41               12.67        23.27               55.54
#> 76             68.47               12.27        29.05               40.20
#> 77             66.53               30.65        38.15               38.31
#> 78             72.25               31.94        50.26               34.82
#> 79             75.35               34.18        39.07               67.38
#> 80             36.01                5.68        33.27               70.65
#> 81             26.61                4.52        33.91               41.57
#> 82             37.52                8.09        14.89               18.16
#> 83             73.13               41.47        38.21               71.92
#> 84             80.81               50.04        51.76               78.58
#> 85             31.26                5.35         9.06               34.13
#> 86             53.25               14.20        33.73               14.50
#> 87             60.35               30.37        49.53               54.45
#> 88             44.37                6.84        28.02                8.85
#> 89             28.57                9.20        25.62               21.51
#> 90             33.38               16.54        25.24               20.45
#> 91             85.49               62.76        65.00               87.29
#> 92             56.88               23.33        39.38               28.75
#> 93             35.50               11.24        26.63               27.81
#> 94             56.74                3.95        15.13                3.95
#> 95             25.39                5.35        20.81                8.38
#> 96             67.46               22.22        48.41               66.27
#> 97             49.15                7.66         9.38               64.47
#> 98             24.87                6.22         5.17               36.34
#> 99             26.79                5.36        16.96                3.57
#> 100            33.33                9.65        11.40               57.89
#> 101            50.00               11.01        32.11               69.27
#> 102            67.67               33.22        35.23               44.15
#> 103            54.17               21.14        43.08               54.60
#> 104            64.64                8.05        14.12               12.80
#> 105            64.14                6.95        30.70               10.58
#> 106            36.71                5.06        58.23               72.15
#> 107            75.15               40.13        36.31               60.28
#> 108            59.08                9.45        14.05               15.42
#> 109            60.50               17.68        22.65               24.31
#> 110            31.58                4.42        28.84                3.16
#> 111            30.81                3.48         5.57               18.36
#> 112            38.19               17.34        24.79               23.94
#> 113            44.78                8.74        15.17               29.85
#> 114            61.17               20.39        25.73               53.40
#> 115            79.35               48.52        46.71               69.47
#> 116            25.82                5.40         4.95               60.90
#> 117            25.13                7.45         7.28                3.47
#> 118            47.28                9.46        43.41               35.10
#> 119            65.62                6.25        13.28                6.25
#> 120            39.56                7.69        10.99               67.03
#> 121            68.75                8.21        35.10               16.83
#> 122            55.40                9.39        22.54               34.27
#> 123            64.83                9.89        29.94               35.88
#> 124            37.87               10.19        10.40               57.01
#> 125            34.24                4.62        14.81               13.90
#> 126            21.67                6.40         9.78               24.07
#> 127            38.30                5.66        17.48                2.83
#> 128            69.05               20.42        16.63               89.89
#> 129            55.96                7.34        48.62               51.38
#> 130            47.23                9.13        14.31               12.56
#> 131            43.41               10.90        27.41               27.92
#> 132            51.55               20.28        42.54               62.25
#> 133            41.86                7.40        22.28                9.31
#> 134            13.70                5.88         5.62               36.56
#> 135            67.48               16.44        26.20               21.25
#> 136            32.95                8.69         7.03               43.73
#> 137            37.67                1.67         9.22               24.44
#> 138            61.33               15.47        19.89               50.83
#> 139            52.57                6.62        10.66               15.44
#> 140               NA                  NA           NA                  NA
#> 141            41.53                8.59        14.44               10.98
#> 142            32.00                4.40        14.40               23.20
#> 143            44.62               13.09        20.11               30.96
#> 144            53.50                2.80        25.21                7.56
#> 145            75.39               46.96        54.20               65.42
#> 146            39.06                3.77        10.11               35.90
#> 147            49.28               13.04        15.22               18.12
#> 148            47.69                6.04         8.05               16.90
#> 149            53.07               14.18        25.29               27.39
#> 150            70.83               28.46        29.96               57.10
#> 151            59.00                3.00        23.00                8.00
#> 152            30.38                5.58        25.58               13.46
#> 153            57.11               21.76        19.72               49.58
#> 154            42.26                6.35        27.24                6.04
#> 155            51.87                7.46        15.30                8.21
#> 156            62.80               16.84        18.13               91.24
#> 157            86.93               60.96        52.99               86.15
#> 158            59.08                5.99        26.71               18.15
#> 159            45.00                5.91        19.31               13.48
#> 160            40.09                6.38        24.60               15.03
#> 161            31.99                7.37        17.84                4.52
#> 162            28.28                5.22        12.79               24.58
#> 163            31.35               13.04         9.61               16.48
#> 164            26.33                5.19        26.96                8.99
#> 165            14.23               10.04        22.59                6.28
#> 166            48.81               14.84        21.89               38.80
#> 167            37.39                5.63        44.46                9.07
#> 168            44.41                9.83        21.69                6.10
#> 169            12.16                3.99         3.16                9.38
#> 170            47.90                3.61        11.66                8.97
#> 171            52.34                5.89         7.96               15.10
#> 172            68.86               19.16        40.12               19.76
#> 173            78.37               13.89        21.03               32.14
#> 174            77.94               45.84        47.19               67.90
#> 175            72.53                7.97        18.41               39.29
#> 176            42.96               10.21        30.05               17.14
#> 177            52.62               17.92        21.47               39.49
#> 178            75.66               41.02        46.55               69.80
#> 179            43.42                8.78        20.79               17.78
#> 180            33.38                7.20        29.71                9.16
#> 181            34.69                6.80        19.73               25.85
#> 182            37.62                6.15         8.19               46.37
#> 183            33.84                4.80        30.56                9.60
#> 184            69.85               25.90        29.59               74.16
#> 185            47.81               18.76        25.07               48.59
#> 186            41.96               13.99        31.47               52.45
#> 187            68.00                4.00        10.36                6.55
#> 188            62.98                6.41         8.76               39.63
#> 189            46.99                3.70        11.78               17.53
#> 190            38.02               10.81        23.39               36.78
#> 191            48.21               19.64        28.57               42.86
#> 192            75.17               37.58        45.86               60.18
#> 193            60.86               28.14        40.45               59.69
#> 194            55.16               10.54        32.06               87.00
#> 195            25.81                3.76         9.68                6.99
#> 196            92.91               24.82        41.84               63.12
#> 197            48.43               16.90        31.34               38.70
#> 198            43.65                9.07        13.63               27.41
#> 199            31.20                5.60        30.40               28.80
#> 200            53.60                8.71        12.41               22.63
#> 201            56.01                7.56         7.56               54.64
#> 202            66.16               14.72        18.10               61.42
#> 203            41.82                2.22        36.68                0.58
#> 204            37.76                2.55        29.59               17.86
#> 205            36.64                4.88        11.64               59.84
#> 206            49.93                9.59        20.17               32.62
#> 207            39.85                5.20        15.59               33.84
#> 208            37.67                8.75        42.22               22.14
#> 209            24.86                2.76         6.08                7.73
#> 210            81.43                6.04        34.99                6.94
#> 211            30.82                2.69         5.38                4.17
#> 212            39.98                2.16         3.48               26.05
#> 213            35.01                8.90        37.17               59.79
#> 214            55.58               10.78        22.86               79.74
#> 215            42.35               24.71        45.88               29.41
#> 216            72.08               11.11         8.26               83.19
#> 217            38.01                3.51        16.74                2.83
#> 218            69.80                2.68        10.07               13.42
#> 219            58.33               11.20        27.21               43.23
#> 220            32.43                3.86         7.33               13.62
#> 221            47.64               12.97        35.38               12.26
#> 222            48.18               12.05         5.68               73.86
#> 223            59.09                5.30         9.85              100.00
#> 224            59.69               24.49        45.41               49.49
#> 225            32.37                4.42         5.79               17.14
#> 226            54.90                9.24        34.30               33.63
#> 227            76.53               44.13        51.05               60.48
#> 228            23.21                4.17         6.55               70.83
#> 229            48.41                2.26        11.87                8.63
#> 230            39.63                7.78        26.67               11.85
#> 231             6.75                1.75         3.61               25.38
#> 232            16.95                4.87         7.78               34.53
#> 233            50.22               13.44        36.56               33.04
#> 234            11.01                4.20         5.59                7.74
#> 235            53.07                9.42        35.73               17.51
#> 236            11.46                2.79         7.12               14.55
#> 237            52.24               11.61        32.72               59.10
#> 238            45.42               17.95        26.74               16.48
#> 239            83.08               18.46        39.38                4.62
#> 240            40.55                5.53        21.20               25.96
#> 241            42.43               11.61        22.85               49.55
#> 242             9.77                2.73        35.99               37.71
#> 243            77.39               23.59        38.40               46.39
#> 244            52.55               14.21        20.22               24.68
#> 245            21.33                5.54        35.73               16.34
#> 246            50.26                4.10        10.77               29.74
#> 247            84.42               48.48        49.57               92.86
#> 248            31.84                7.33         4.43               29.34
#> 249            30.54                9.58         8.67               33.57
#> 250            43.69               14.65        34.85               28.79
#> 251            47.87                2.13        21.28                9.57
#> 252            52.56               10.85        15.81                5.74
#> 253            22.47                2.79         7.32               17.07
#> 254            39.57               14.67        30.61               39.07
#> 255            82.29               13.89        16.67               12.67
#> 256            48.48                9.09        30.30               27.27
#> 257            39.75                4.97         6.52               78.57
#> 258            67.58               11.42        27.40               15.07
#> 259            33.27                7.01        20.18               15.41
#> 260            69.39               10.27        44.49               64.07
#> 261            46.09                6.58        18.84               10.44
#> 262            68.04                9.28        35.40               67.35
#> 263            32.37                6.26        16.25               36.58
#> 264            75.87                9.86        29.89                4.10
#> 265            54.82                9.98         9.35               15.06
#> 266            45.81               10.77        17.28               38.95
#> 267            32.00               16.00        32.00               68.00
#> 268            50.31               14.69        40.31               50.00
#> 269            67.15               26.36        48.58               24.33
#> 270            30.29                2.61        12.01                3.13
#> 271            56.86                3.27        22.71               11.60
#> 272            80.78               17.42        19.94               71.71
#> 273            45.85                2.94        20.95               13.15
#> 274            43.50                7.69        11.94                3.18
#> 275            39.13                3.89        11.48               38.12
#> 276            21.62                0.90         5.88               13.96
#> 277            53.39                9.71        27.08               29.43
#> 278            24.24                9.03        15.92               18.37
#> 279            72.36               15.94        31.73               21.30
#> 280            66.28               14.80        12.50               91.15
#> 281            73.77               17.21        48.36               87.70
#> 282            28.99                5.46        22.27               15.55
#> 283            49.25               10.51        38.14               14.41
#> 284            35.79                3.91        11.28               28.57
#> 285            28.10               10.29        21.24               16.95
#> 286            30.80               18.40        35.51               25.35
#> 287            83.33               13.16        35.09               35.09
#> 288            27.18                5.13         3.08               89.23
#> 289            22.82                3.60        16.22               27.63
#> 290            28.03               14.19        44.98               17.30
#> 291            42.49                6.74        19.28                9.81
#> 292            47.71                5.88        30.07               10.13
#> 293            83.12               57.75        54.76               72.03
#> 294            69.66               34.72        37.70               51.34
#> 295            71.22               37.99        48.33               61.29
#> 296            62.74               16.73        19.01               73.76
#> 297            35.23                7.58        33.02                1.90
#> 298            55.57               21.00        27.12               41.39
#> 299            63.71               10.53        24.10               54.85
#> 300            24.99               10.21        15.36               40.48
#> 301            56.95               21.63        45.92               48.79
#> 302            17.14                3.67         9.55                9.38
#> 303            58.07               11.43        16.62               67.27
#> 304            36.11                4.63        20.83                4.17
#> 305            65.90               31.51        30.63               59.91
#> 306            34.70                7.91        16.84               20.02
#> 307            48.84               14.19        17.34               27.25
#> 308            50.98               18.41        17.68               72.29
#> 309             9.04                6.77         6.45               34.02
#> 310            61.56               25.51        32.54               31.90
#> 311            39.64                3.55         6.51                5.33
#> 312            20.71                7.22         8.20               28.49
#> 313            23.10                8.62        13.45               10.69
#> 314            51.50               17.43        27.25               78.56
#> 315            21.79                9.63        30.96               16.97
#> 316            68.27                5.77        25.96               28.85
#> 317            63.19                9.01        33.49               12.24
#> 318            64.60               31.70        34.26               65.81
#> 319            21.38                1.09         3.62               45.65
#> 320            63.84               12.95        28.57                7.14
#> 321            11.22                1.03        19.39               23.47
#> 322            54.08                6.01         9.87               14.59
#> 323            63.73                5.66        10.27               51.15
#> 324            53.59               19.60        23.00               54.02
#> 325            32.99                5.83        17.42               38.39
#> 326            31.83                4.28        11.39               33.04
#> 327            48.47               12.17        24.21               37.88
#> 328            52.94                3.43        18.38                2.45
#> 329            45.50                3.41        14.11               32.85
#> 330            19.20                6.43         7.60               60.52
#> 331            58.99               10.67        17.70                9.27
#> 332            46.67                8.33        21.67               35.00
#> 333            75.20               17.21        38.66               68.52
#> 334            48.81               15.65        30.24               30.75
#> 335            28.00                3.27         5.82               41.09
#> 336            73.11               12.92        28.03               73.76
#> 337            43.85               16.00        27.98               50.19
#> 338            79.10               46.31        50.13               72.29
#> 339            74.50               40.13        32.06               47.06
#> 340            40.78                8.97        24.47               50.57
#> 341            74.68               11.39        40.51               35.44
#> 342            73.38               52.94        47.38               67.69
#> 343            65.94               21.92        28.84               31.70
#> 344            36.04               14.01        20.32               10.27
#> 345            44.27                9.14        22.01               42.03
#> 346            59.52                6.75        23.21               15.48
#> 347            67.90                8.33        31.45                8.33
#> 348            43.00               13.74        37.04               27.03
#> 349            67.79               21.82        25.48               30.60
#> 350            90.55               68.81        57.82               94.84
#> 351            37.49                7.66        30.54               19.76
#> 352            11.19                2.15        15.62                2.87
#> 353            63.89               12.25        39.38               28.92
#> 354            15.87                2.38         3.97               26.19
#> 355            17.68                5.52        12.71               26.52
#> 356            58.87               17.58        27.42               48.71
#> 357            24.11                5.93        11.86                5.93
#> 358            51.35               12.16        28.55               18.75
#> 359            48.83                4.23        23.47               33.80
#> 360            61.08               13.05        24.79               36.37
#> 361            43.95                4.04         8.52                8.52
#> 362            55.34               22.88        29.85               53.81
#> 363            62.44               23.32        50.39               52.07
#> 364            60.58               13.83        24.32               61.12
#> 365            72.21                5.97        32.99               43.64
#> 366            34.84                8.82        10.86               34.05
#> 367            20.98                9.03         9.18               13.46
#> 368            62.54               19.38        26.22               32.08
#> 369            68.77               21.99        33.28               63.93
#> 370            86.75               15.81        34.62               13.25
#> 371            50.91                8.57        23.12               11.17
#> 372            34.78                5.12        29.67                6.39
#> 373            70.23                0.76        29.77                6.87
#> 374            35.47                7.88         6.65               21.92
#> 375            83.41               47.97        41.68               81.85
#> 376            33.72                8.14        40.70               19.77
#> 377            53.56                6.93        29.09               10.95
#> 378            68.85               14.30        28.31               13.12
#> 379            34.96                7.21        27.63                7.21
#> 380            61.37               20.34        28.09               50.99
#> 381            27.18               13.15        39.70               37.17
#> 382            64.88               12.20        20.54               11.01
#> 383            63.37                7.56        16.86               15.12
#> 384            37.99               11.91        31.29               52.80
#> 385            83.07               54.44        47.21               74.55
#> 386            37.13                5.55        12.14               10.08
#> 387            54.91               15.53        40.87               38.26
#> 388            17.33                7.05        22.61                5.29
#> 389            26.11               10.62        24.34               10.62
#> 390            85.86               59.61        45.76               84.49
#> 391            43.52                3.99         8.85                2.74
#> 392            25.71                7.83        13.75                6.62
#> 393            31.71                8.20        27.28               28.11
#> 394            46.24               11.47        16.01               43.37
#> 395            34.08                6.24        10.69                2.23
#> 396            28.84                3.51         3.18               27.74
#> 397            57.25               32.20        43.89               52.22
#> 398            42.85               16.36        32.32               42.25
#> 399            78.27               47.70        45.14               71.78
#> 400            39.63               14.79        26.62               56.93
#> 401            64.20               23.20        36.05               57.43
#> 402            19.48                5.52        31.69                6.40
#> 403            75.88               38.52        42.39               62.01
#> 404            65.65               14.12        45.42               57.25
#> 405            66.38               12.82        35.88               58.58
#> 406            45.36                5.49         7.40               20.88
#> 407               NA                  NA           NA                  NA
#> 408            71.07               10.06        28.30                6.92
#> 409            79.56               54.96        56.12               81.18
#> 410            52.20                8.70        18.55                8.60
#> 411            70.68               21.29        40.96               52.61
#> 412            82.51                9.16        16.05               39.92
#> 413            63.79               32.44        30.92               72.00
#> 414            34.07                9.65        20.11               34.18
#> 415            54.90               10.64        25.27               33.84
#> 416             5.36                3.57        12.50                7.74
#> 417            48.59               10.06        17.91               59.74
#> 418            64.18               25.45        29.69               50.52
#> 419            84.42               24.12        39.70               81.41
#> 420            45.02                8.53        19.43                3.55
#> 421            54.88               19.72        26.56               63.37
#> 422            42.92               13.68        28.30               23.58
#> 423            56.25                3.47        24.31               20.14
#> 424            45.02                5.14         9.87               27.03
#> 425            31.32                5.72         6.68               13.83
#> 426            47.16                3.30        13.19                2.20
#> 427            49.95               17.53        21.21               35.05
#> 428            18.66                5.22        14.37                7.09
#> 429            59.29                8.85        24.12               48.23
#> 430            15.91                1.14        20.45                2.27
#> 431            67.81               15.18        24.49               47.57
#> 432            62.21                4.56        11.40              100.00
#> 433            70.83                4.68        17.78               36.35
#> 434            10.12                2.75        10.21               23.09
#> 435            62.51                9.71        27.98               33.69
#> 436            35.94                4.98         8.19                3.20
#> 437            57.01               22.72        20.61               34.55
#> 438            43.66                5.82         7.90               38.25
#> 439            52.74               12.54        26.36               38.73
#> 440            73.41                9.52         9.92                6.75
#> 441            52.07               10.67        10.00               13.63
#> 442            37.65               10.59        21.18               94.12
#> 443            69.86               23.97        38.36               45.89
#> 444            47.50                9.38        26.88               29.38
#> 445            47.22                6.94        15.05                3.01
#> 446            44.47                9.62        16.39               26.39
#> 447            36.39               10.01        27.02               52.14
#> 448            64.04                0.53         5.79                9.65
#> 449            76.45                8.77        32.71               67.59
#> 450            38.11                3.28         9.09               22.43
#> 451             9.25                2.39        11.34                5.37
#> 452            38.92               13.45        20.73               40.27
#> 453            33.83               14.12        17.03               40.85
#> 454            55.13                7.51        10.48               15.98
#> 455            19.61                6.90        16.46                4.60
#> 456            38.64               15.56        33.99               25.94
#> 457            43.40                5.79         6.25               71.88
#> 458            58.20               11.76        27.24               79.88
#> 459            63.12               19.46        34.60               32.20
#> 460            36.32                4.46         8.29               34.96
#> 461            27.88                3.37        33.17               23.56
#> 462            53.22               20.28        44.06               47.09
#> 463            46.94                8.16        19.39               24.49
#> 464            50.69                8.33        39.58               31.25
#> 465            64.27                7.64         9.72               50.23
#> 466            27.32                2.29         7.55               16.40
#> 467            43.15               15.82        28.53               49.00
#> 468            48.96                5.85         9.01               45.38
#> 469            51.13               13.26        38.46               40.33
#> 470            74.90               12.92         9.13               26.73
#> 471            51.15               16.03         5.34               63.36
#> 472            66.00               26.59        28.68               29.06
#> 473            69.23               13.19        16.48               47.53
#> 474            39.37               10.88        24.50                9.53
#> 475            58.56               21.29        47.91               52.69
#> 476            25.19                5.93        34.07               16.30
#> 477            67.11                7.69        36.87               68.97
#> 478            46.24                3.66        15.61               31.98
#> 479            55.41                2.70         6.76               12.16
#> 480            52.75                3.56        14.24                7.12
#> 481            30.30                7.06        13.20               21.75
#> 482            45.93               21.30        27.05               41.33
#> 483            63.06               26.90        30.39               33.60
#> 484            42.45               10.68        28.21               38.89
#> 485            40.97                5.38        29.58                9.09
#> 486            45.68               17.53        41.17               23.24
#> 487            48.42               14.98        19.63                8.49
#> 488            50.00               19.05        40.48               11.90
#> 489            46.92                4.57        18.93               16.10
#> 490            20.54                1.62         9.32               17.57
#> 491            62.57                4.80        24.15                3.53
#> 492            43.13                6.55        15.03                7.51
#> 493            74.55               20.00        43.03               72.73
#> 494            63.46                5.81        30.44                2.87
#> 495            29.95                3.21         4.95               33.29
#> 496            69.08               21.76        28.44               55.73
#> 497            60.17                7.63        32.42               39.41
#> 498            32.40                5.54        24.25               13.09
#> 499            73.80               43.18        35.83               61.23
#> 500            54.73                5.97        26.59               23.67
#> 501            25.84                6.38        33.43               30.70
#> 502            31.24                5.61         6.63               16.09
#> 503            78.63                7.63        21.37               61.07
#> 504            84.17               18.58        50.46               33.72
#> 505            53.93               18.19        25.00               54.48
#> 506            58.75               13.33        27.92               42.08
#> 507            31.15                7.48        25.92               14.14
#> 508            66.84               24.74        27.89               67.02
#> 509            48.13               11.44        21.80               50.21
#> 510            59.73               19.47        34.96               11.06
#> 511            64.91                3.04        16.84                2.23
#> 512            36.05                3.10        17.05                5.43
#> 513            40.20               13.92        13.96               59.47
#> 514            20.33                2.33         7.67               27.67
#> 515            63.73               25.32        29.11               66.39
#> 516            49.20                8.49        24.34               42.38
#> 517            37.81                7.80        34.41               25.12
#> 518            89.13               23.91        50.00               19.57
#> 519            64.14               31.21        42.73               89.09
#> 520            38.37               19.24        45.53               40.90
#> 521            37.93               11.63        21.84                5.75
#> 522            44.06                4.93        10.72               29.86
#> 523            69.35               22.24        36.45               47.48
#> 524            41.84                4.08        29.59               80.61
#> 525            55.68               14.67        25.32               32.99
#> 526            62.59               14.80        14.90               41.21
#> 527            28.98                4.65         4.83               17.89
#> 528            20.93                6.98        34.50               33.72
#> 529             5.79                0.96        25.40               30.23
#> 530            78.46               16.94        35.14               36.41
#> 531            51.47               20.32        27.67               38.37
#> 532            31.71                3.31        22.52                3.64
#> 533            66.96               20.33        40.79               37.48
#> 534            12.06                4.09        35.63               60.82
#> 535            31.33                7.26        22.34                7.61
#> 536            59.33               15.33        18.00               40.67
#> 537            28.93               10.22        35.10               35.41
#> 538            38.97                8.92        39.91               36.15
#> 539            75.09               32.82        41.30               41.91
#> 540            79.24               33.16        44.76               63.74
#> 541            60.12               12.91        13.71               92.49
#> 542            42.41                9.34        28.02               17.90
#> 543            35.14                5.41        12.53               19.52
#> 544            88.63               10.90        33.65               45.02
#> 545            65.25               29.51        25.92               59.87
#> 546            68.97               29.64        45.25               65.49
#> 547            63.69               18.44        52.23               46.09
#> 548            55.52               10.08        39.36               26.88
#> 549            31.30               10.78        33.22               22.30
#> 550            63.03               34.48        34.98               47.26
#> 551            70.91               36.15        35.81               71.34
#> 552            53.79                8.97        31.03               31.72
#> 553            67.68               40.41        47.29               72.81
#> 554            50.25                7.88        11.23               30.67
#> 555            60.50               17.72        28.67               31.84
#> 556            62.77               19.15        58.51               67.02
#> 557            67.04               29.15        26.27               40.59
#> 558            44.84               13.15        17.37               70.42
#> 559            56.97               14.72        22.21               62.59
#> 560            55.77               12.41        22.09               39.60
#> 561            23.22                5.32        14.48                2.24
#> 562            81.37               14.26        28.90               26.62
#> 563            31.65                5.59        30.05               27.39
#> 564            31.76                3.23         6.95               14.39
#> 565            65.37               30.22        32.28               44.18
#> 566            59.63                3.21        20.99               10.56
#> 567            63.55               11.26        42.03               16.72
#> 568            14.62                6.01        44.91               25.59
#> 569            71.14                6.21        20.44                3.81
#> 570            58.11               24.86        35.36               50.85
#>     pct_viv_sin_agua_entubada pct_viv_piso_tierra
#> 1                        0.00                8.10
#> 2                        4.31                6.28
#> 3                       10.25               22.05
#> 4                        0.33                3.59
#> 5                        1.27                1.46
#> 6                        9.04                8.12
#> 7                        4.75               22.80
#> 8                        0.00                6.49
#> 9                        6.07                4.73
#> 10                       3.43                1.16
#> 11                       0.31                7.72
#> 12                       5.01               20.94
#> 13                       0.32               23.44
#> 14                       0.29                2.33
#> 15                       5.84               15.69
#> 16                       1.47               38.00
#> 17                       4.48               25.73
#> 18                       6.23               16.12
#> 19                       0.12               12.00
#> 20                       1.42               15.97
#> 21                       2.43                5.24
#> 22                       5.00                5.71
#> 23                      30.92                8.94
#> 24                       2.19               13.35
#> 25                      25.91                3.28
#> 26                       5.58               12.60
#> 27                       2.80               10.18
#> 28                       8.03               11.91
#> 29                       3.67               16.73
#> 30                       0.51                0.62
#> 31                       0.29               11.59
#> 32                       5.86                3.09
#> 33                       2.40                2.16
#> 34                      17.74                1.83
#> 35                       0.00                2.70
#> 36                       0.53                5.75
#> 37                       1.17               11.68
#> 38                       0.20               14.48
#> 39                       3.89                3.37
#> 40                      35.88               13.21
#> 41                      22.55               20.36
#> 42                       0.28               11.30
#> 43                       3.21                3.57
#> 44                       1.95                4.26
#> 45                       3.56                3.28
#> 46                      13.04                5.85
#> 47                       0.00                0.00
#> 48                       0.73               32.36
#> 49                      13.11               19.82
#> 50                       0.80                7.53
#> 51                      10.75               24.37
#> 52                      12.81                5.70
#> 53                       0.46                2.52
#> 54                       0.00                3.92
#> 55                       1.43                2.57
#> 56                       0.25                6.31
#> 57                      12.84                3.11
#> 58                       7.04               29.83
#> 59                       3.71               11.08
#> 60                       1.44               16.71
#> 61                       5.88                7.99
#> 62                       0.00                4.76
#> 63                       2.56                1.84
#> 64                       4.23               11.10
#> 65                       0.98                9.84
#> 66                       5.17                1.60
#> 67                       2.49                2.03
#> 68                      21.39                7.38
#> 69                      22.00               12.11
#> 70                       6.68               12.62
#> 71                       8.45               15.57
#> 72                      23.60               10.09
#> 73                       0.73                6.11
#> 74                       0.00                4.58
#> 75                       0.10                0.79
#> 76                       0.23               11.49
#> 77                       6.77                3.87
#> 78                       3.40                2.62
#> 79                       7.07                1.49
#> 80                       0.78               16.44
#> 81                       1.57                4.87
#> 82                       1.72                9.21
#> 83                       1.70                3.23
#> 84                       0.14                2.80
#> 85                       0.88               45.38
#> 86                       0.59                7.10
#> 87                      20.21                5.91
#> 88                       5.09               13.27
#> 89                       0.49                5.42
#> 90                      11.95                7.83
#> 91                       1.95                2.48
#> 92                       3.96                8.33
#> 93                       1.18                4.73
#> 94                       4.44                2.63
#> 95                       8.38               19.60
#> 96                       1.98                5.16
#> 97                       0.21               21.28
#> 98                       1.66               18.39
#> 99                      15.18               14.29
#> 100                      0.00                6.14
#> 101                      0.00               11.01
#> 102                     15.89                5.96
#> 103                     27.82               19.67
#> 104                      1.19               16.75
#> 105                      0.05                8.06
#> 106                      0.00                0.00
#> 107                      8.83                6.51
#> 108                      3.73               10.20
#> 109                      1.38                8.01
#> 110                      1.68               15.37
#> 111                     14.10               13.40
#> 112                      0.64                4.15
#> 113                      1.03               10.79
#> 114                      0.00                6.80
#> 115                      2.97                4.48
#> 116                      3.48               16.48
#> 117                      1.56                8.32
#> 118                      0.72               11.75
#> 119                      0.00               11.72
#> 120                      0.00               13.19
#> 121                      1.92                4.33
#> 122                      0.94                2.35
#> 123                      4.10               11.16
#> 124                      6.57               29.24
#> 125                      1.81               17.65
#> 126                      5.98               27.45
#> 127                      3.34               13.11
#> 128                      0.21                3.16
#> 129                      0.00                3.67
#> 130                     17.54                2.97
#> 131                      3.06               16.47
#> 132                      7.61                6.48
#> 133                      4.96               25.41
#> 134                     19.00               16.55
#> 135                     12.13                7.40
#> 136                      4.24               13.51
#> 137                      3.89               34.67
#> 138                      0.00               14.36
#> 139                      2.94               13.60
#> 140                        NA                  NA
#> 141                     21.37                3.39
#> 142                      0.00               10.80
#> 143                      1.49                1.85
#> 144                      3.08               12.04
#> 145                     17.63                4.83
#> 146                      2.71               13.12
#> 147                      7.97               10.14
#> 148                      2.62                8.05
#> 149                      1.15               21.26
#> 150                      4.77                9.42
#> 151                      1.00               13.00
#> 152                     29.23                9.81
#> 153                      3.94                7.46
#> 154                      0.77                6.97
#> 155                      8.58               20.15
#> 156                      0.09                4.21
#> 157                      0.71                1.57
#> 158                      1.03                8.90
#> 159                      1.10               21.12
#> 160                      2.51                2.28
#> 161                     18.91                7.37
#> 162                     39.90               19.70
#> 163                      1.37               14.87
#> 164                      7.09                7.09
#> 165                      5.23                4.18
#> 166                      0.75                2.65
#> 167                      2.54               16.52
#> 168                      1.69                7.46
#> 169                     58.96               54.69
#> 170                     17.60               31.00
#> 171                     54.24               47.60
#> 172                      1.20                4.79
#> 173                      0.40               20.24
#> 174                      1.42                2.99
#> 175                      0.55                9.62
#> 176                     19.84                8.57
#> 177                      0.48               11.02
#> 178                      2.76                3.33
#> 179                      1.39               14.32
#> 180                      1.96                7.98
#> 181                      1.36                8.84
#> 182                     10.61               11.17
#> 183                      4.55                8.59
#> 184                      2.63                3.35
#> 185                     11.10                8.44
#> 186                      0.70                8.39
#> 187                      7.27                7.45
#> 188                      9.70               19.15
#> 189                      0.41               11.92
#> 190                     10.55                8.88
#> 191                      0.00               15.18
#> 192                      1.57                6.94
#> 193                      0.26                7.20
#> 194                      0.45                1.35
#> 195                     17.20               18.01
#> 196                      0.00               12.06
#> 197                      4.72                4.03
#> 198                      8.11                3.79
#> 199                     21.60                6.40
#> 200                      0.66               14.02
#> 201                      1.55               30.76
#> 202                      3.89                6.43
#> 203                      0.82               17.41
#> 204                      1.53               16.33
#> 205                      5.30                9.53
#> 206                      0.86               12.73
#> 207                      4.72               14.52
#> 208                      4.59                9.30
#> 209                      0.00               16.02
#> 210                      0.45                8.63
#> 211                     26.38               12.25
#> 212                      3.48               26.05
#> 213                      0.31                3.77
#> 214                      0.19                5.95
#> 215                      1.18                2.35
#> 216                      0.00               25.93
#> 217                     52.15               21.83
#> 218                      0.67               10.74
#> 219                      5.08               21.88
#> 220                      0.39               16.32
#> 221                      3.77                5.42
#> 222                      1.82               15.00
#> 223                      0.00                0.00
#> 224                      0.00                3.57
#> 225                     10.37               22.54
#> 226                      2.00                2.12
#> 227                      7.72                2.33
#> 228                      2.38                5.36
#> 229                      0.61               34.15
#> 230                      0.37                2.59
#> 231                      3.38               26.89
#> 232                     12.52               21.50
#> 233                      0.22                9.91
#> 234                     12.56               27.65
#> 235                      2.40                8.09
#> 236                      0.31               20.74
#> 237                      1.58                3.69
#> 238                      0.37                6.96
#> 239                      4.92                9.54
#> 240                     10.60               15.51
#> 241                      0.00               16.02
#> 242                      1.01               22.57
#> 243                      4.09               13.84
#> 244                      2.00               13.11
#> 245                     53.74                3.60
#> 246                      0.00                8.21
#> 247                      0.00                3.03
#> 248                     36.62               45.30
#> 249                      4.33               12.10
#> 250                      2.27               12.88
#> 251                      2.48                6.38
#> 252                      2.17               13.33
#> 253                     28.57               33.80
#> 254                      3.35               12.89
#> 255                      2.08               13.54
#> 256                      0.00                1.52
#> 257                      1.24               15.84
#> 258                      1.83               11.87
#> 259                      2.28               12.26
#> 260                      1.14               13.88
#> 261                     11.94                2.89
#> 262                      0.69                6.87
#> 263                      0.72               14.08
#> 264                      3.03               11.68
#> 265                     22.37                5.13
#> 266                      3.33                8.56
#> 267                      0.00                6.67
#> 268                      1.56                5.94
#> 269                      0.89               10.54
#> 270                     19.06               33.42
#> 271                      5.88                9.48
#> 272                      1.01                8.93
#> 273                      6.26               38.44
#> 274                     29.18               22.28
#> 275                     11.62               17.86
#> 276                      0.00               10.81
#> 277                      3.33               30.76
#> 278                     24.70               11.69
#> 279                      1.27                6.91
#> 280                      0.44               11.47
#> 281                      0.00                0.82
#> 282                      2.94                9.24
#> 283                      2.70                3.60
#> 284                      5.56                7.82
#> 285                      5.62               11.05
#> 286                      2.67                7.91
#> 287                      0.88                1.75
#> 288                      0.00                8.72
#> 289                      0.90                5.11
#> 290                      4.50                2.42
#> 291                      1.28               12.71
#> 292                      7.84                9.80
#> 293                      2.84                1.77
#> 294                      4.47                3.46
#> 295                      1.93               10.38
#> 296                      0.00                4.56
#> 297                      0.47               12.64
#> 298                      8.45                7.53
#> 299                      0.00                8.03
#> 300                      6.45                8.20
#> 301                      2.21               12.80
#> 302                      8.27                9.04
#> 303                      0.00               17.40
#> 304                      2.31               17.13
#> 305                      0.20                0.47
#> 306                      0.51               10.78
#> 307                      4.88                4.68
#> 308                      1.03                9.41
#> 309                     20.62               27.25
#> 310                     29.90               11.46
#> 311                      1.18               20.71
#> 312                     24.22               14.65
#> 313                      0.69               11.03
#> 314                      0.60                6.21
#> 315                     11.47               36.01
#> 316                      0.48               14.42
#> 317                      8.55               11.32
#> 318                      1.94                3.25
#> 319                      1.45               26.45
#> 320                      0.45               13.39
#> 321                      1.02               12.24
#> 322                      2.15               13.30
#> 323                      0.84                6.92
#> 324                      5.36                8.49
#> 325                      5.75               19.32
#> 326                      4.85               16.24
#> 327                      5.94                6.11
#> 328                      1.72               25.49
#> 329                      3.41               21.17
#> 330                      1.09               10.60
#> 331                      0.56               10.11
#> 332                      0.00                5.00
#> 333                      0.40                9.72
#> 334                      5.17                9.21
#> 335                      0.73               29.09
#> 336                      0.40                7.95
#> 337                      3.04               17.36
#> 338                      5.61                4.57
#> 339                      3.16                4.55
#> 340                      2.94                3.59
#> 341                      1.27                5.06
#> 342                      1.06                4.44
#> 343                      4.22                7.59
#> 344                      0.53                4.17
#> 345                     14.70                5.32
#> 346                      0.00                6.15
#> 347                      0.37                6.85
#> 348                      3.02               13.66
#> 349                     29.58               12.74
#> 350                      0.22                0.57
#> 351                      2.99                6.11
#> 352                      7.59                2.29
#> 353                      4.90                7.03
#> 354                      0.00                4.76
#> 355                      0.55                4.97
#> 356                     12.26                9.68
#> 357                      1.19                9.49
#> 358                      4.73                6.59
#> 359                      0.00               23.00
#> 360                      2.22               20.61
#> 361                      0.00                4.04
#> 362                      3.05                6.75
#> 363                      1.04                9.97
#> 364                      1.11               11.25
#> 365                      0.78               12.73
#> 366                      0.90               14.59
#> 367                     16.31               15.52
#> 368                      4.72                4.72
#> 369                      0.29                2.20
#> 370                      0.43                6.41
#> 371                      1.82                9.87
#> 372                      7.93                9.97
#> 373                      1.53                6.11
#> 374                      2.46               35.71
#> 375                      1.14                2.29
#> 376                      0.00                3.49
#> 377                      7.62               17.74
#> 378                      3.33                7.15
#> 379                      4.28               22.49
#> 380                      3.05                8.09
#> 381                      0.51                2.40
#> 382                      1.19                6.85
#> 383                      1.16               20.35
#> 384                      2.13               19.73
#> 385                     10.41                4.02
#> 386                      1.87               32.64
#> 387                      1.74               18.51
#> 388                      7.05                9.84
#> 389                      0.44                5.75
#> 390                      0.42                1.41
#> 391                      1.50               26.31
#> 392                     11.54               21.01
#> 393                      3.13                9.68
#> 394                      1.67               16.13
#> 395                     12.47               18.93
#> 396                      6.36               13.05
#> 397                      7.52                5.30
#> 398                      0.53                8.21
#> 399                      7.21                3.24
#> 400                      1.11                2.40
#> 401                      3.41                7.95
#> 402                      2.91                4.36
#> 403                      3.69                4.13
#> 404                      1.15                4.58
#> 405                      0.69                6.41
#> 406                     39.63               31.03
#> 407                        NA                  NA
#> 408                      4.40               12.58
#> 409                      2.14                2.18
#> 410                     14.05                6.08
#> 411                      2.01                6.43
#> 412                      1.85                7.72
#> 413                      7.30                5.76
#> 414                      3.99                6.33
#> 415                      0.15                4.59
#> 416                      4.17               25.60
#> 417                      2.38                6.93
#> 418                      2.38                6.23
#> 419                      0.50                7.04
#> 420                      1.66               19.67
#> 421                      1.71                4.09
#> 422                      1.42                4.72
#> 423                      2.08               13.19
#> 424                      0.92               13.57
#> 425                      1.43               15.90
#> 426                      8.00               19.98
#> 427                      8.33                2.37
#> 428                      2.43               17.54
#> 429                      2.21               15.71
#> 430                      2.27                6.82
#> 431                      3.85               13.36
#> 432                      0.00                3.26
#> 433                      2.65               13.57
#> 434                      3.20               10.04
#> 435                      0.53               27.56
#> 436                     13.88               15.30
#> 437                      1.62               32.22
#> 438                      1.04               22.66
#> 439                      8.05               13.63
#> 440                      0.79                3.97
#> 441                      4.82                4.23
#> 442                      1.18                8.24
#> 443                      0.00                2.05
#> 444                      0.62               10.00
#> 445                      1.62               11.11
#> 446                      3.44               11.90
#> 447                      0.31                9.82
#> 448                      0.18               50.88
#> 449                      4.14                7.19
#> 450                     15.79               62.75
#> 451                     25.67               14.93
#> 452                      4.65               37.06
#> 453                      1.94                3.36
#> 454                      3.60               26.88
#> 455                     10.65                6.42
#> 456                      2.15                2.86
#> 457                      0.35               18.40
#> 458                      0.93                4.33
#> 459                      5.73                2.22
#> 460                      1.92               24.07
#> 461                      2.40                8.65
#> 462                      1.79                3.11
#> 463                      1.02               10.71
#> 464                      2.78                7.64
#> 465                      0.46               13.66
#> 466                      5.96               37.28
#> 467                      3.09                5.87
#> 468                      5.05               10.85
#> 469                      3.23               15.17
#> 470                      1.35               11.50
#> 471                      0.00                6.11
#> 472                      1.14                3.51
#> 473                      0.00               22.80
#> 474                      1.43                4.96
#> 475                      3.16               12.37
#> 476                      1.48                5.93
#> 477                      9.55               10.61
#> 478                      6.17                8.86
#> 479                      0.00                4.05
#> 480                      3.24               14.24
#> 481                      0.56               10.59
#> 482                      9.94                6.89
#> 483                      8.57                4.47
#> 484                     10.24                3.47
#> 485                      9.48               12.93
#> 486                      6.24                6.91
#> 487                      7.99               12.15
#> 488                      0.00                0.00
#> 489                      2.39                9.28
#> 490                      5.14                5.68
#> 491                      2.97               34.18
#> 492                     14.27               15.33
#> 493                      0.61                4.24
#> 494                      3.90               22.06
#> 495                      7.35               20.19
#> 496                      0.57                9.16
#> 497                      0.32                5.51
#> 498                     44.98                9.69
#> 499                      2.67                2.67
#> 500                      0.75               13.41
#> 501                      2.13                5.17
#> 502                      5.54               44.15
#> 503                      0.00                7.63
#> 504                      0.23               18.58
#> 505                      0.89                0.59
#> 506                      0.00                6.25
#> 507                      2.87                9.12
#> 508                      2.63                4.21
#> 509                      4.60               14.88
#> 510                      9.73               11.95
#> 511                     22.82                7.51
#> 512                      0.39               12.02
#> 513                      1.38                9.07
#> 514                      1.67               17.67
#> 515                      3.30                7.33
#> 516                      0.30                6.90
#> 517                      1.98               35.95
#> 518                      0.00               13.04
#> 519                      4.04                7.78
#> 520                      2.90                1.73
#> 521                      2.30               11.49
#> 522                      0.87               27.25
#> 523                      2.24                7.48
#> 524                      0.00                1.02
#> 525                     11.59                3.07
#> 526                      1.86                9.51
#> 527                      0.89               19.68
#> 528                      0.39                5.81
#> 529                     13.83                4.50
#> 530                     21.43               10.02
#> 531                      4.01                4.41
#> 532                      4.14               18.63
#> 533                      1.91                9.91
#> 534                      2.48               19.70
#> 535                      0.00               13.45
#> 536                      2.00                9.33
#> 537                      1.26                9.21
#> 538                      0.94                3.76
#> 539                      9.65                3.19
#> 540                      1.85                5.67
#> 541                      0.19               16.96
#> 542                      0.78                8.95
#> 543                      0.82               14.11
#> 544                      0.00               13.74
#> 545                      6.15                6.57
#> 546                      5.62                8.25
#> 547                      1.40                7.82
#> 548                     22.08                8.96
#> 549                      1.48                5.34
#> 550                      8.47                5.76
#> 551                      4.75                5.29
#> 552                      2.07                8.97
#> 553                      5.42                8.20
#> 554                      0.50               20.73
#> 555                     13.24               10.18
#> 556                      0.00                2.13
#> 557                      0.53                1.14
#> 558                      0.94               15.26
#> 559                      5.86                4.76
#> 560                      1.20               13.80
#> 561                      3.41               15.02
#> 562                      0.00                2.66
#> 563                      0.80               17.82
#> 564                     12.66               28.29
#> 565                     23.81               13.40
#> 566                      4.41               22.46
#> 567                     21.85               13.71
#> 568                      4.44                3.92
#> 569                     35.27                4.81
#> 570                      7.40               15.74
```
