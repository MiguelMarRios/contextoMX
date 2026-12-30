# Flujos de trabajo entre municipios

Cuántas personas viven en un municipio y trabajan en otro, según el
cuestionario ampliado del Censo 2020, ponderado con su factor de
expansión. Sólo cuenta a quien dijo en qué municipio trabaja: en el
Estado de México, por ejemplo, cerca de un tercio de quienes trabajan en
la capital no dijo la alcaldía. Esa parte está en
`pct_destino_no_especificado` de
[`obtener_contexto()`](https://miguelmarrios.github.io/contextoMX/reference/obtener_contexto.md).
Filtra por estado o municipio de origen o de destino, en cualquier forma
que acepte territorioMX (nombres con o sin acentos, claves,
abreviaturas).

## Usage

``` r
obtener_flujos(origen = NULL, destino = NULL, minimo = 100, mensajes = TRUE)
```

## Arguments

- origen, destino:

  Estados (por ejemplo `"Edomex"`) o municipios (por ejemplo
  `"Ecatepec"`, o claves como `"15033"`). Con `NULL`, todos.

- minimo:

  Personas mínimas por flujo. Los flujos con pocos casos en la muestra
  son imprecisos: por omisión se piden al menos 100 personas.

- mensajes:

  Si es `TRUE`, resume lo que trae la tabla.

## Value

Un data frame con una fila por par origen-destino, ordenado de mayor a
menor: claves y nombres de origen y destino, `personas` (estimadas),
`casos` (personas en la muestra) y `pct_de_ocupados_origen`.

## Examples

``` r
obtener_flujos(origen = "Edomex", destino = "CDMX")
#> ✔ 413 flujos con 848,882 personas que trabajan fuera de su municipio.
#> ℹ Estimaciones de la muestra del Censo 2020: con menos de 30 casos, tómalas con
#>   cuidado.
#> ℹ No incluye a quien no dijo su municipio de trabajo (variable
#>   pct_destino_no_especificado).
#>     origen               nombre_origen estado_origen destino
#> 1    15033         Ecatepec de Morelos        México   09015
#> 2    15033         Ecatepec de Morelos        México   09005
#> 3    15058              Nezahualcóyotl        México   09015
#> 4    15057         Naucalpan de Juárez        México   09016
#> 5    15058              Nezahualcóyotl        México   09007
#> 6    15033         Ecatepec de Morelos        México   09016
#> 7    15058              Nezahualcóyotl        México   09017
#> 8    15033         Ecatepec de Morelos        México   09017
#> 9    15058              Nezahualcóyotl        México   09016
#> 10   15104         Tlalnepantla de Baz        México   09002
#> 11   15104         Tlalnepantla de Baz        México   09005
#> 12   15122 Valle de Chalco Solidaridad        México   09007
#> 13   15033         Ecatepec de Morelos        México   09014
#> 14   15104         Tlalnepantla de Baz        México   09015
#> 15   15033         Ecatepec de Morelos        México   09002
#> 16   15081                     Tecámac        México   09005
#> 17   15058              Nezahualcóyotl        México   09005
#> 18   15081                     Tecámac        México   09015
#> 19   15057         Naucalpan de Juárez        México   09015
#> 20   15039                  Ixtapaluca        México   09007
#> 21   15039                  Ixtapaluca        México   09015
#> 22   15058              Nezahualcóyotl        México   09014
#> 23   15104         Tlalnepantla de Baz        México   09016
#> 24   15070                      La Paz        México   09007
#> 25   15058              Nezahualcóyotl        México   09006
#> 26   15031                Chimalhuacán        México   09007
#> 27   15037                Huixquilucan        México   09016
#> 28   15070                      La Paz        México   09015
#> 29   15025                      Chalco        México   09007
#> 30   15031                Chimalhuacán        México   09015
#> 31   15122 Valle de Chalco Solidaridad        México   09015
#> 32   15058              Nezahualcóyotl        México   09010
#> 33   15033         Ecatepec de Morelos        México   09010
#> 34   15121          Cuautitlán Izcalli        México   09016
#> 35   15122 Valle de Chalco Solidaridad        México   09011
#> 36   15013        Atizapán de Zaragoza        México   09016
#> 37   15058              Nezahualcóyotl        México   09003
#> 38   15033         Ecatepec de Morelos        México   09003
#> 39   15057         Naucalpan de Juárez        México   09002
#> 40   15039                  Ixtapaluca        México   09017
#> 41   15033         Ecatepec de Morelos        México   09007
#> 42   15104         Tlalnepantla de Baz        México   09014
#> 43   15081                     Tecámac        México   09016
#> 44   15039                  Ixtapaluca        México   09016
#> 45   15029                 Chicoloapan        México   09007
#> 46   15058              Nezahualcóyotl        México   09012
#> 47   15039                  Ixtapaluca        México   09014
#> 48   15058              Nezahualcóyotl        México   09002
#> 49   15039                  Ixtapaluca        México   09006
#> 50   15057         Naucalpan de Juárez        México   09004
#> 51   15037                Huixquilucan        México   09004
#> 52   15122 Valle de Chalco Solidaridad        México   09017
#> 53   15122 Valle de Chalco Solidaridad        México   09003
#> 54   15122 Valle de Chalco Solidaridad        México   09014
#> 55   15025                      Chalco        México   09015
#> 56   15060              Nicolás Romero        México   09016
#> 57   15070                      La Paz        México   09017
#> 58   15081                     Tecámac        México   09002
#> 59   15057         Naucalpan de Juárez        México   09014
#> 60   15031                Chimalhuacán        México   09017
#> 61   15013        Atizapán de Zaragoza        México   09002
#> 62   15121          Cuautitlán Izcalli        México   09002
#> 63   15057         Naucalpan de Juárez        México   09010
#> 64   15122 Valle de Chalco Solidaridad        México   09016
#> 65   15029                 Chicoloapan        México   09015
#> 66   15031                Chimalhuacán        México   09016
#> 67   15109                   Tultitlán        México   09016
#> 68   15033         Ecatepec de Morelos        México   09006
#> 69   15051                       Lerma        México   09004
#> 70   15104         Tlalnepantla de Baz        México   09010
#> 71   15031                Chimalhuacán        México   09006
#> 72   15070                      La Paz        México   09016
#> 73   15033         Ecatepec de Morelos        México   09012
#> 74   15060              Nicolás Romero        México   09002
#> 75   15109                   Tultitlán        México   09002
#> 76   15121          Cuautitlán Izcalli        México   09005
#> 77   15122 Valle de Chalco Solidaridad        México   09006
#> 78   15013        Atizapán de Zaragoza        México   09015
#> 79   15039                  Ixtapaluca        México   09003
#> 80   15031                Chimalhuacán        México   09014
#> 81   15039                  Ixtapaluca        México   09005
#> 82   15081                     Tecámac        México   09017
#> 83   15020     Coacalco de Berriozábal        México   09015
#> 84   15070                      La Paz        México   09006
#> 85   15081                     Tecámac        México   09014
#> 86   15025                      Chalco        México   09003
#> 87   15020     Coacalco de Berriozábal        México   09016
#> 88   15109                   Tultitlán        México   09005
#> 89   15121          Cuautitlán Izcalli        México   09015
#> 90   15020     Coacalco de Berriozábal        México   09005
#> 91   15039                  Ixtapaluca        México   09010
#> 92   15058              Nezahualcóyotl        México   09004
#> 93   15025                      Chalco        México   09011
#> 94   15025                      Chalco        México   09017
#> 95   15070                      La Paz        México   09014
#> 96   15051                       Lerma        México   09010
#> 97   15025                      Chalco        México   09014
#> 98   15120                    Zumpango        México   09005
#> 99   15033         Ecatepec de Morelos        México   09004
#> 100  15121          Cuautitlán Izcalli        México   09014
#> 101  15109                   Tultitlán        México   09015
#> 102  15051                       Lerma        México   09016
#> 103  15031                Chimalhuacán        México   09003
#> 104  15122 Valle de Chalco Solidaridad        México   09010
#> 105  15081                     Tecámac        México   09003
#> 106  15037                Huixquilucan        México   09010
#> 107  15020     Coacalco de Berriozábal        México   09002
#> 108  15057         Naucalpan de Juárez        México   09005
#> 109  15104         Tlalnepantla de Baz        México   09004
#> 110  15057         Naucalpan de Juárez        México   09012
#> 111  15031                Chimalhuacán        México   09010
#> 112  15121          Cuautitlán Izcalli        México   09010
#> 113  15099                     Texcoco        México   09007
#> 114  15099                     Texcoco        México   09015
#> 115  15025                      Chalco        México   09016
#> 116  15057         Naucalpan de Juárez        México   09003
#> 117  15025                      Chalco        México   09006
#> 118  15039                  Ixtapaluca        México   09012
#> 119  15081                     Tecámac        México   09010
#> 120  15039                  Ixtapaluca        México   09011
#> 121  15060              Nicolás Romero        México   09015
#> 122  15024                  Cuautitlán        México   09016
#> 123  15070                      La Paz        México   09003
#> 124  15031                Chimalhuacán        México   09012
#> 125  15070                      La Paz        México   09010
#> 126  15031                Chimalhuacán        México   09005
#> 127  15029                 Chicoloapan        México   09017
#> 128  15037                Huixquilucan        México   09015
#> 129  15122 Valle de Chalco Solidaridad        México   09012
#> 130  15013        Atizapán de Zaragoza        México   09010
#> 131  15024                  Cuautitlán        México   09015
#> 132  15039                  Ixtapaluca        México   09002
#> 133  15002                     Acolman        México   09005
#> 134  15029                 Chicoloapan        México   09016
#> 135  15104         Tlalnepantla de Baz        México   09017
#> 136  15120                    Zumpango        México   09015
#> 137  15013        Atizapán de Zaragoza        México   09005
#> 138  15081                     Tecámac        México   09012
#> 139  15013        Atizapán de Zaragoza        México   09004
#> 140  15029                 Chicoloapan        México   09006
#> 141  15070                      La Paz        México   09005
#> 142  15120                    Zumpango        México   09002
#> 143  15058              Nezahualcóyotl        México   09011
#> 144  15104         Tlalnepantla de Baz        México   09012
#> 145  15109                   Tultitlán        México   09014
#> 146  15120                    Zumpango        México   09016
#> 147  15060              Nicolás Romero        México   09005
#> 148  15024                  Cuautitlán        México   09002
#> 149  15122 Valle de Chalco Solidaridad        México   09005
#> 150  15104         Tlalnepantla de Baz        México   09007
#> 151  15081                     Tecámac        México   09007
#> 152  15104         Tlalnepantla de Baz        México   09003
#> 153  15060              Nicolás Romero        México   09010
#> 154  15020     Coacalco de Berriozábal        México   09010
#> 155  15020     Coacalco de Berriozábal        México   09014
#> 156  15108                    Tultepec        México   09016
#> 157  15025                      Chalco        México   09010
#> 158  15031                Chimalhuacán        México   09002
#> 159  15029                 Chicoloapan        México   09010
#> 160  15121          Cuautitlán Izcalli        México   09004
#> 161  15070                      La Paz        México   09012
#> 162  15122 Valle de Chalco Solidaridad        México   09013
#> 163  15108                    Tultepec        México   09002
#> 164  15109                   Tultitlán        México   09010
#> 165  15121          Cuautitlán Izcalli        México   09003
#> 166  15025                      Chalco        México   09012
#> 167  15029                 Chicoloapan        México   09014
#> 168  15058              Nezahualcóyotl        México   09013
#> 169  15120                    Zumpango        México   09014
#> 170  15002                     Acolman        México   09015
#> 171  15013        Atizapán de Zaragoza        México   09012
#> 172  15099                     Texcoco        México   09003
#> 173  15051                       Lerma        México   09015
#> 174  15099                     Texcoco        México   09016
#> 175  15029                 Chicoloapan        México   09003
#> 176  15070                      La Paz        México   09002
#> 177  15122 Valle de Chalco Solidaridad        México   09002
#> 178  15054                     Metepec        México   09010
#> 179  15108                    Tultepec        México   09015
#> 180  15025                      Chalco        México   09005
#> 181  15033         Ecatepec de Morelos        México   09011
#> 182  15081                     Tecámac        México   09006
#> 183  15099                     Texcoco        México   09017
#> 184  15057         Naucalpan de Juárez        México   09007
#> 185  15020     Coacalco de Berriozábal        México   09004
#> 186  15060              Nicolás Romero        México   09014
#> 187  15033         Ecatepec de Morelos        México   09013
#> 188  15035                  Huehuetoca        México   09016
#> 189  15120                    Zumpango        México   09010
#> 190  15070                      La Paz        México   09011
#> 191  15013        Atizapán de Zaragoza        México   09003
#> 192  15120                    Zumpango        México   09017
#> 193  15120                    Zumpango        México   09007
#> 194  15025                      Chalco        México   09013
#> 195  15099                     Texcoco        México   09006
#> 196  15062                   Ocoyoacac        México   09004
#> 197  15037                Huixquilucan        México   09014
#> 198  15051                       Lerma        México   09014
#> 199  15013        Atizapán de Zaragoza        México   09014
#> 200  15025                      Chalco        México   09002
#> 201  15099                     Texcoco        México   09005
#> 202  15109                   Tultitlán        México   09017
#> 203  15106                      Toluca        México   09010
#> 204  15109                   Tultitlán        México   09003
#> 205  15029                 Chicoloapan        México   09011
#> 206  15081                     Tecámac        México   09004
#> 207  15121          Cuautitlán Izcalli        México   09012
#> 208  15020     Coacalco de Berriozábal        México   09003
#> 209  15002                     Acolman        México   09016
#> 210  15042                  Ixtlahuaca        México   09010
#> 211  15099                     Texcoco        México   09014
#> 212  15033         Ecatepec de Morelos        México   09008
#> 213  15106                      Toluca        México   09004
#> 214  15031                Chimalhuacán        México   09011
#> 215  15029                 Chicoloapan        México   09005
#> 216  15037                Huixquilucan        México   09002
#> 217  15108                    Tultepec        México   09005
#> 218  15020     Coacalco de Berriozábal        México   09017
#> 219  15054                     Metepec        México   09004
#> 220  15029                 Chicoloapan        México   09012
#> 221  15039                  Ixtapaluca        México   09004
#> 222  15057         Naucalpan de Juárez        México   09017
#> 223  15057         Naucalpan de Juárez        México   09013
#> 224  15039                  Ixtapaluca        México   09013
#> 225  15120                    Zumpango        México   09003
#> 226  15024                  Cuautitlán        México   09010
#> 227  15054                     Metepec        México   09016
#> 228  15013        Atizapán de Zaragoza        México   09007
#> 229  15002                     Acolman        México   09002
#> 230  15121          Cuautitlán Izcalli        México   09007
#> 231  15120                    Zumpango        México   09006
#> 232  15035                  Huehuetoca        México   09002
#> 233  15024                  Cuautitlán        México   09014
#> 234  15037                Huixquilucan        México   09003
#> 235  15120                    Zumpango        México   09012
#> 236  15121          Cuautitlán Izcalli        México   09017
#> 237  15013        Atizapán de Zaragoza        México   09017
#> 238  15070                      La Paz        México   09004
#> 239  15122 Valle de Chalco Solidaridad        México   09004
#> 240  15024                  Cuautitlán        México   09004
#> 241  15002                     Acolman        México   09017
#> 242  15109                   Tultitlán        México   09007
#> 243  15062                   Ocoyoacac        México   09010
#> 244  15020     Coacalco de Berriozábal        México   09007
#> 245  15042                  Ixtlahuaca        México   09016
#> 246  15104         Tlalnepantla de Baz        México   09011
#> 247  15109                   Tultitlán        México   09004
#> 248  15025                      Chalco        México   09004
#> 249  15074     San Felipe del Progreso        México   09010
#> 250  15099                     Texcoco        México   09010
#> 251  15039                  Ixtapaluca        México   09008
#> 252  15081                     Tecámac        México   09011
#> 253  15024                  Cuautitlán        México   09005
#> 254  15070                      La Paz        México   09013
#> 255  15029                 Chicoloapan        México   09004
#> 256  15054                     Metepec        México   09015
#> 257  15060              Nicolás Romero        México   09004
#> 258  15011                      Atenco        México   09005
#> 259  15104         Tlalnepantla de Baz        México   09013
#> 260  15104         Tlalnepantla de Baz        México   09006
#> 261  15057         Naucalpan de Juárez        México   09008
#> 262  15114              Villa Victoria        México   09010
#> 263  15011                      Atenco        México   09015
#> 264  15060              Nicolás Romero        México   09017
#> 265  15109                   Tultitlán        México   09006
#> 266  15035                  Huehuetoca        México   09005
#> 267  15042                  Ixtlahuaca        México   09007
#> 268  15099                     Texcoco        México   09011
#> 269  15108                    Tultepec        México   09010
#> 270  15025                      Chalco        México   09009
#> 271  15044                    Jaltenco        México   09015
#> 272  15057         Naucalpan de Juárez        México   09006
#> 273  15051                       Lerma        México   09003
#> 274  15002                     Acolman        México   09010
#> 275  15024                  Cuautitlán        México   09003
#> 276  15031                Chimalhuacán        México   09013
#> 277  15042                  Ixtlahuaca        México   09004
#> 278  15029                 Chicoloapan        México   09002
#> 279  15002                     Acolman        México   09014
#> 280  15108                    Tultepec        México   09014
#> 281  15051                       Lerma        México   09002
#> 282  15035                  Huehuetoca        México   09015
#> 283  15062                   Ocoyoacac        México   09016
#> 284  15101               Tianguistenco        México   09004
#> 285  15059                  Nextlalpan        México   09015
#> 286  15114              Villa Victoria        México   09016
#> 287  15037                Huixquilucan        México   09005
#> 288  15103                 Tlalmanalco        México   09015
#> 289  15109                   Tultitlán        México   09012
#> 290  15020     Coacalco de Berriozábal        México   09012
#> 291  15087                     Temoaya        México   09004
#> 292  15060              Nicolás Romero        México   09012
#> 293  15103                 Tlalmanalco        México   09017
#> 294  15057         Naucalpan de Juárez        México   09011
#> 295  15122 Valle de Chalco Solidaridad        México   09008
#> 296  15035                  Huehuetoca        México   09014
#> 297  15059                  Nextlalpan        México   09005
#> 298  15031                Chimalhuacán        México   09004
#> 299  15103                 Tlalmanalco        México   09014
#> 300  15124         San José del Rincón        México   09010
#> 301  15076            San Mateo Atenco        México   09010
#> 302  15101               Tianguistenco        México   09016
#> 303  15002                     Acolman        México   09007
#> 304  15074     San Felipe del Progreso        México   09004
#> 305  15081                     Tecámac        México   09008
#> 306  15108                    Tultepec        México   09017
#> 307  15108                    Tultepec        México   09012
#> 308  15047                  Jiquipilco        México   09010
#> 309  15059                  Nextlalpan        México   09016
#> 310  15060              Nicolás Romero        México   09003
#> 311  15014                 Atlacomulco        México   09012
#> 312  15037                Huixquilucan        México   09011
#> 313  15059                  Nextlalpan        México   09002
#> 314  15100                    Tezoyuca        México   09005
#> 315  15099                     Texcoco        México   09012
#> 316  15076            San Mateo Atenco        México   09004
#> 317  15101               Tianguistenco        México   09010
#> 318  15122 Valle de Chalco Solidaridad        México   09009
#> 319  15099                     Texcoco        México   09002
#> 320  15103                 Tlalmanalco        México   09007
#> 321  15114              Villa Victoria        México   09014
#> 322  15025                      Chalco        México   09008
#> 323  15108                    Tultepec        México   09003
#> 324  15029                 Chicoloapan        México   09008
#> 325  15037                Huixquilucan        México   09012
#> 326  15036                  Hueypoxtla        México   09005
#> 327  15035                  Huehuetoca        México   09010
#> 328  15042                  Ixtlahuaca        México   09014
#> 329  15087                     Temoaya        México   09010
#> 330  15011                      Atenco        México   09007
#> 331  15095                 Tepotzotlán        México   09002
#> 332  15114              Villa Victoria        México   09004
#> 333  15047                  Jiquipilco        México   09015
#> 334  15120                    Zumpango        México   09004
#> 335  15106                      Toluca        México   09015
#> 336  15020     Coacalco de Berriozábal        México   09006
#> 337  15058              Nezahualcóyotl        México   09008
#> 338  15051                       Lerma        México   09012
#> 339  15002                     Acolman        México   09003
#> 340  15011                      Atenco        México   09016
#> 341  15020     Coacalco de Berriozábal        México   09011
#> 342  15047                  Jiquipilco        México   09016
#> 343  15095                 Tepotzotlán        México   09010
#> 344  15118                Zinacantepec        México   09016
#> 345  15024                  Cuautitlán        México   09007
#> 346  15043                   Xalatlaco        México   09016
#> 347  15103                 Tlalmanalco        México   09010
#> 348  15100                    Tezoyuca        México   09015
#> 349  15060              Nicolás Romero        México   09011
#> 350  15044                    Jaltenco        México   09016
#> 351  15047                  Jiquipilco        México   09012
#> 352  15074     San Felipe del Progreso        México   09007
#> 353  15087                     Temoaya        México   09015
#> 354  15044                    Jaltenco        México   09005
#> 355  15060              Nicolás Romero        México   09007
#> 356  15011                      Atenco        México   09002
#> 357  15011                      Atenco        México   09017
#> 358  15054                     Metepec        México   09014
#> 359  15109                   Tultitlán        México   09011
#> 360  15037                Huixquilucan        México   09007
#> 361  15108                    Tultepec        México   09004
#> 362  15103                 Tlalmanalco        México   09016
#> 363  15115                  Xonacatlán        México   09016
#> 364  15051                       Lerma        México   09007
#> 365  15060              Nicolás Romero        México   09006
#> 366  15059                  Nextlalpan        México   09017
#> 367  15101               Tianguistenco        México   09007
#> 368  15111            Villa de Allende        México   09010
#> 369  15109                   Tultitlán        México   09013
#> 370  15095                 Tepotzotlán        México   09005
#> 371  15118                Zinacantepec        México   09010
#> 372  15024                  Cuautitlán        México   09017
#> 373  15053              Melchor Ocampo        México   09016
#> 374  15043                   Xalatlaco        México   09004
#> 375  15112            Villa del Carbón        México   09002
#> 376  15024                  Cuautitlán        México   09012
#> 377  15043                   Xalatlaco        México   09015
#> 378  15053              Melchor Ocampo        México   09015
#> 379  15106                      Toluca        México   09016
#> 380  15121          Cuautitlán Izcalli        México   09006
#> 381  15044                    Jaltenco        México   09002
#> 382  15062                   Ocoyoacac        México   09015
#> 383  15042                  Ixtlahuaca        México   09015
#> 384  15058              Nezahualcóyotl        México   09009
#> 385  15095                 Tepotzotlán        México   09014
#> 386  15059                  Nextlalpan        México   09014
#> 387  15070                      La Paz        México   09008
#> 388  15115                  Xonacatlán        México   09015
#> 389  15035                  Huehuetoca        México   09012
#> 390  15035                  Huehuetoca        México   09007
#> 391  15043                   Xalatlaco        México   09010
#> 392  15084                 Temascalapa        México   09015
#> 393  15125                   Tonanitla        México   09015
#> 394  15036                  Hueypoxtla        México   09015
#> 395  15106                      Toluca        México   09003
#> 396  15013        Atizapán de Zaragoza        México   09006
#> 397  15095                 Tepotzotlán        México   09015
#> 398  15015                    Atlautla        México   09007
#> 399  15108                    Tultepec        México   09007
#> 400  15036                  Hueypoxtla        México   09007
#> 401  15047                  Jiquipilco        México   09007
#> 402  15100                    Tezoyuca        México   09002
#> 403  15011                      Atenco        México   09014
#> 404  15013        Atizapán de Zaragoza        México   09011
#> 405  15103                 Tlalmanalco        México   09012
#> 406  15037                Huixquilucan        México   09006
#> 407  15124         San José del Rincón        México   09004
#> 408  15036                  Hueypoxtla        México   09014
#> 409  15044                    Jaltenco        México   09014
#> 410  15095                 Tepotzotlán        México   09016
#> 411  15125                   Tonanitla        México   09005
#> 412  15044                    Jaltenco        México   09010
#> 413  15074     San Felipe del Progreso        México   09016
#>             nombre_destino   estado_destino personas casos
#> 1               Cuauhtémoc Ciudad de México    40014   525
#> 2        Gustavo A. Madero Ciudad de México    37192   497
#> 3               Cuauhtémoc Ciudad de México    30108   508
#> 4           Miguel Hidalgo Ciudad de México    26158   515
#> 5               Iztapalapa Ciudad de México    20270   347
#> 6           Miguel Hidalgo Ciudad de México    18622   241
#> 7      Venustiano Carranza Ciudad de México    15685   266
#> 8      Venustiano Carranza Ciudad de México    14422   188
#> 9           Miguel Hidalgo Ciudad de México    14033   238
#> 10            Azcapotzalco Ciudad de México    13654   282
#> 11       Gustavo A. Madero Ciudad de México    13523   303
#> 12              Iztapalapa Ciudad de México    12938   750
#> 13           Benito Juárez Ciudad de México    12924   172
#> 14              Cuauhtémoc Ciudad de México    12742   283
#> 15            Azcapotzalco Ciudad de México    11195   150
#> 16       Gustavo A. Madero Ciudad de México    10963   343
#> 17       Gustavo A. Madero Ciudad de México    10828   181
#> 18              Cuauhtémoc Ciudad de México    10663   324
#> 19              Cuauhtémoc Ciudad de México    10609   197
#> 20              Iztapalapa Ciudad de México    10597   447
#> 21              Cuauhtémoc Ciudad de México     9916   413
#> 22           Benito Juárez Ciudad de México     9782   166
#> 23          Miguel Hidalgo Ciudad de México     8909   187
#> 24              Iztapalapa Ciudad de México     8576   556
#> 25               Iztacalco Ciudad de México     8345   143
#> 26              Iztapalapa Ciudad de México     7585   286
#> 27          Miguel Hidalgo Ciudad de México     7328   321
#> 28              Cuauhtémoc Ciudad de México     7025   480
#> 29              Iztapalapa Ciudad de México     7004   419
#> 30              Cuauhtémoc Ciudad de México     6909   257
#> 31              Cuauhtémoc Ciudad de México     6901   394
#> 32          Álvaro Obregón Ciudad de México     6444   109
#> 33          Álvaro Obregón Ciudad de México     6106    80
#> 34          Miguel Hidalgo Ciudad de México     5841   161
#> 35                 Tláhuac Ciudad de México     5786   439
#> 36          Miguel Hidalgo Ciudad de México     5762   210
#> 37                Coyoacán Ciudad de México     5752    98
#> 38                Coyoacán Ciudad de México     5192    75
#> 39            Azcapotzalco Ciudad de México     5160    95
#> 40     Venustiano Carranza Ciudad de México     5037   212
#> 41              Iztapalapa Ciudad de México     4975    65
#> 42           Benito Juárez Ciudad de México     4716   102
#> 43          Miguel Hidalgo Ciudad de México     4712   146
#> 44          Miguel Hidalgo Ciudad de México     4522   195
#> 45              Iztapalapa Ciudad de México     4438   192
#> 46                 Tlalpan Ciudad de México     4093    69
#> 47           Benito Juárez Ciudad de México     3965   165
#> 48            Azcapotzalco Ciudad de México     3936    67
#> 49               Iztacalco Ciudad de México     3891   162
#> 50   Cuajimalpa de Morelos Ciudad de México     3860    73
#> 51   Cuajimalpa de Morelos Ciudad de México     3854   190
#> 52     Venustiano Carranza Ciudad de México     3752   209
#> 53                Coyoacán Ciudad de México     3685   209
#> 54           Benito Juárez Ciudad de México     3665   200
#> 55              Cuauhtémoc Ciudad de México     3655   209
#> 56          Miguel Hidalgo Ciudad de México     3628   140
#> 57     Venustiano Carranza Ciudad de México     3518   232
#> 58            Azcapotzalco Ciudad de México     3459   101
#> 59           Benito Juárez Ciudad de México     3429    61
#> 60     Venustiano Carranza Ciudad de México     3424   142
#> 61            Azcapotzalco Ciudad de México     3406   125
#> 62            Azcapotzalco Ciudad de México     3397    94
#> 63          Álvaro Obregón Ciudad de México     3373    62
#> 64          Miguel Hidalgo Ciudad de México     3364   185
#> 65              Cuauhtémoc Ciudad de México     3334   149
#> 66          Miguel Hidalgo Ciudad de México     3308   122
#> 67          Miguel Hidalgo Ciudad de México     3288   208
#> 68               Iztacalco Ciudad de México     3249    42
#> 69   Cuajimalpa de Morelos Ciudad de México     3223   132
#> 70          Álvaro Obregón Ciudad de México     3089    66
#> 71               Iztacalco Ciudad de México     3034   105
#> 72          Miguel Hidalgo Ciudad de México     3024   214
#> 73                 Tlalpan Ciudad de México     2981    40
#> 74            Azcapotzalco Ciudad de México     2958   114
#> 75            Azcapotzalco Ciudad de México     2943   193
#> 76       Gustavo A. Madero Ciudad de México     2886    88
#> 77               Iztacalco Ciudad de México     2846   156
#> 78              Cuauhtémoc Ciudad de México     2840   104
#> 79                Coyoacán Ciudad de México     2641   110
#> 80           Benito Juárez Ciudad de México     2624    98
#> 81       Gustavo A. Madero Ciudad de México     2623   104
#> 82     Venustiano Carranza Ciudad de México     2609    79
#> 83              Cuauhtémoc Ciudad de México     2510   151
#> 84               Iztacalco Ciudad de México     2497   182
#> 85           Benito Juárez Ciudad de México     2489    84
#> 86                Coyoacán Ciudad de México     2450   135
#> 87          Miguel Hidalgo Ciudad de México     2435   144
#> 88       Gustavo A. Madero Ciudad de México     2431   147
#> 89              Cuauhtémoc Ciudad de México     2409    68
#> 90       Gustavo A. Madero Ciudad de México     2355   140
#> 91          Álvaro Obregón Ciudad de México     2344    99
#> 92   Cuajimalpa de Morelos Ciudad de México     2248    38
#> 93                 Tláhuac Ciudad de México     2131   128
#> 94     Venustiano Carranza Ciudad de México     2112   110
#> 95           Benito Juárez Ciudad de México     2072   142
#> 96          Álvaro Obregón Ciudad de México     2061   106
#> 97           Benito Juárez Ciudad de México     2018   108
#> 98       Gustavo A. Madero Ciudad de México     2010    65
#> 99   Cuajimalpa de Morelos Ciudad de México     2002    26
#> 100          Benito Juárez Ciudad de México     1999    52
#> 101             Cuauhtémoc Ciudad de México     1995   128
#> 102         Miguel Hidalgo Ciudad de México     1957   105
#> 103               Coyoacán Ciudad de México     1935    71
#> 104         Álvaro Obregón Ciudad de México     1925   109
#> 105               Coyoacán Ciudad de México     1920    57
#> 106         Álvaro Obregón Ciudad de México     1890   106
#> 107           Azcapotzalco Ciudad de México     1875   111
#> 108      Gustavo A. Madero Ciudad de México     1873    35
#> 109  Cuajimalpa de Morelos Ciudad de México     1869    41
#> 110                Tlalpan Ciudad de México     1864    35
#> 111         Álvaro Obregón Ciudad de México     1837    71
#> 112         Álvaro Obregón Ciudad de México     1792    53
#> 113             Iztapalapa Ciudad de México     1779    67
#> 114             Cuauhtémoc Ciudad de México     1749    89
#> 115         Miguel Hidalgo Ciudad de México     1743    91
#> 116               Coyoacán Ciudad de México     1743    31
#> 117              Iztacalco Ciudad de México     1664    91
#> 118                Tlalpan Ciudad de México     1638    70
#> 119         Álvaro Obregón Ciudad de México     1634    49
#> 120                Tláhuac Ciudad de México     1618    69
#> 121             Cuauhtémoc Ciudad de México     1618    59
#> 122         Miguel Hidalgo Ciudad de México     1571    84
#> 123               Coyoacán Ciudad de México     1547   112
#> 124                Tlalpan Ciudad de México     1532    55
#> 125         Álvaro Obregón Ciudad de México     1531   108
#> 126      Gustavo A. Madero Ciudad de México     1515    57
#> 127    Venustiano Carranza Ciudad de México     1513    68
#> 128             Cuauhtémoc Ciudad de México     1496    71
#> 129                Tlalpan Ciudad de México     1486    86
#> 130         Álvaro Obregón Ciudad de México     1483    54
#> 131             Cuauhtémoc Ciudad de México     1465    79
#> 132           Azcapotzalco Ciudad de México     1440    60
#> 133      Gustavo A. Madero Ciudad de México     1413    81
#> 134         Miguel Hidalgo Ciudad de México     1384    57
#> 135    Venustiano Carranza Ciudad de México     1377    30
#> 136             Cuauhtémoc Ciudad de México     1375    40
#> 137      Gustavo A. Madero Ciudad de México     1329    47
#> 138                Tlalpan Ciudad de México     1311    37
#> 139  Cuajimalpa de Morelos Ciudad de México     1296    47
#> 140              Iztacalco Ciudad de México     1278    51
#> 141      Gustavo A. Madero Ciudad de México     1255    88
#> 142           Azcapotzalco Ciudad de México     1253    32
#> 143                Tláhuac Ciudad de México     1245    21
#> 144                Tlalpan Ciudad de México     1229    27
#> 145          Benito Juárez Ciudad de México     1200    71
#> 146         Miguel Hidalgo Ciudad de México     1185    51
#> 147      Gustavo A. Madero Ciudad de México     1181    46
#> 148           Azcapotzalco Ciudad de México     1169    62
#> 149      Gustavo A. Madero Ciudad de México     1161    65
#> 150             Iztapalapa Ciudad de México     1145    25
#> 151             Iztapalapa Ciudad de México     1138    39
#> 152               Coyoacán Ciudad de México     1072    22
#> 153         Álvaro Obregón Ciudad de México     1069    40
#> 154         Álvaro Obregón Ciudad de México     1051    61
#> 155          Benito Juárez Ciudad de México     1045    62
#> 156         Miguel Hidalgo Ciudad de México     1023   101
#> 157         Álvaro Obregón Ciudad de México     1015    56
#> 158           Azcapotzalco Ciudad de México     1013    40
#> 159         Álvaro Obregón Ciudad de México      997    40
#> 160  Cuajimalpa de Morelos Ciudad de México      991    27
#> 161                Tlalpan Ciudad de México      966    72
#> 162             Xochimilco Ciudad de México      959    59
#> 163           Azcapotzalco Ciudad de México      945    91
#> 164         Álvaro Obregón Ciudad de México      944    59
#> 165               Coyoacán Ciudad de México      937    24
#> 166                Tlalpan Ciudad de México      934    51
#> 167          Benito Juárez Ciudad de México      897    43
#> 168             Xochimilco Ciudad de México      876    15
#> 169          Benito Juárez Ciudad de México      863    25
#> 170             Cuauhtémoc Ciudad de México      862    50
#> 171                Tlalpan Ciudad de México      856    32
#> 172               Coyoacán Ciudad de México      855    26
#> 173             Cuauhtémoc Ciudad de México      851    45
#> 174         Miguel Hidalgo Ciudad de México      840    45
#> 175               Coyoacán Ciudad de México      837    37
#> 176           Azcapotzalco Ciudad de México      836    60
#> 177           Azcapotzalco Ciudad de México      824    48
#> 178         Álvaro Obregón Ciudad de México      823    56
#> 179             Cuauhtémoc Ciudad de México      802    84
#> 180      Gustavo A. Madero Ciudad de México      777    42
#> 181                Tláhuac Ciudad de México      768    11
#> 182              Iztacalco Ciudad de México      762    24
#> 183    Venustiano Carranza Ciudad de México      760    40
#> 184             Iztapalapa Ciudad de México      743    19
#> 185  Cuajimalpa de Morelos Ciudad de México      734    44
#> 186          Benito Juárez Ciudad de México      726    28
#> 187             Xochimilco Ciudad de México      725    12
#> 188         Miguel Hidalgo Ciudad de México      718    46
#> 189         Álvaro Obregón Ciudad de México      717    27
#> 190                Tláhuac Ciudad de México      708    44
#> 191               Coyoacán Ciudad de México      704    26
#> 192    Venustiano Carranza Ciudad de México      696    20
#> 193             Iztapalapa Ciudad de México      684    21
#> 194             Xochimilco Ciudad de México      682    31
#> 195              Iztacalco Ciudad de México      682    30
#> 196  Cuajimalpa de Morelos Ciudad de México      672    61
#> 197          Benito Juárez Ciudad de México      656    29
#> 198          Benito Juárez Ciudad de México      647    28
#> 199          Benito Juárez Ciudad de México      631    23
#> 200           Azcapotzalco Ciudad de México      627    40
#> 201      Gustavo A. Madero Ciudad de México      624    45
#> 202    Venustiano Carranza Ciudad de México      614    36
#> 203         Álvaro Obregón Ciudad de México      603    14
#> 204               Coyoacán Ciudad de México      595    40
#> 205                Tláhuac Ciudad de México      593    25
#> 206  Cuajimalpa de Morelos Ciudad de México      588    22
#> 207                Tlalpan Ciudad de México      569    17
#> 208               Coyoacán Ciudad de México      567    34
#> 209         Miguel Hidalgo Ciudad de México      560    32
#> 210         Álvaro Obregón Ciudad de México      549    38
#> 211          Benito Juárez Ciudad de México      541    33
#> 212 La Magdalena Contreras Ciudad de México      535     7
#> 213  Cuajimalpa de Morelos Ciudad de México      533    15
#> 214                Tláhuac Ciudad de México      531    22
#> 215      Gustavo A. Madero Ciudad de México      530    22
#> 216           Azcapotzalco Ciudad de México      527    25
#> 217      Gustavo A. Madero Ciudad de México      525    57
#> 218    Venustiano Carranza Ciudad de México      514    30
#> 219  Cuajimalpa de Morelos Ciudad de México      514    42
#> 220                Tlalpan Ciudad de México      507    23
#> 221  Cuajimalpa de Morelos Ciudad de México      500    21
#> 222    Venustiano Carranza Ciudad de México      500    15
#> 223             Xochimilco Ciudad de México      496     9
#> 224             Xochimilco Ciudad de México      489    20
#> 225               Coyoacán Ciudad de México      489    16
#> 226         Álvaro Obregón Ciudad de México      485    25
#> 227         Miguel Hidalgo Ciudad de México      479    36
#> 228             Iztapalapa Ciudad de México      471    16
#> 229           Azcapotzalco Ciudad de México      463    29
#> 230             Iztapalapa Ciudad de México      458    13
#> 231              Iztacalco Ciudad de México      457    12
#> 232           Azcapotzalco Ciudad de México      456    29
#> 233          Benito Juárez Ciudad de México      450    25
#> 234               Coyoacán Ciudad de México      450    15
#> 235                Tlalpan Ciudad de México      445    14
#> 236    Venustiano Carranza Ciudad de México      442    15
#> 237    Venustiano Carranza Ciudad de México      438    16
#> 238  Cuajimalpa de Morelos Ciudad de México      436    37
#> 239  Cuajimalpa de Morelos Ciudad de México      434    25
#> 240  Cuajimalpa de Morelos Ciudad de México      431    22
#> 241    Venustiano Carranza Ciudad de México      428    23
#> 242             Iztapalapa Ciudad de México      422    26
#> 243         Álvaro Obregón Ciudad de México      415    42
#> 244             Iztapalapa Ciudad de México      409    24
#> 245         Miguel Hidalgo Ciudad de México      391    27
#> 246                Tláhuac Ciudad de México      389    10
#> 247  Cuajimalpa de Morelos Ciudad de México      384    24
#> 248  Cuajimalpa de Morelos Ciudad de México      381    16
#> 249         Álvaro Obregón Ciudad de México      376    28
#> 250         Álvaro Obregón Ciudad de México      365    23
#> 251 La Magdalena Contreras Ciudad de México      363    15
#> 252                Tláhuac Ciudad de México      363    11
#> 253      Gustavo A. Madero Ciudad de México      360    19
#> 254             Xochimilco Ciudad de México      348    22
#> 255  Cuajimalpa de Morelos Ciudad de México      345    16
#> 256             Cuauhtémoc Ciudad de México      345    27
#> 257  Cuajimalpa de Morelos Ciudad de México      343    14
#> 258      Gustavo A. Madero Ciudad de México      339    24
#> 259             Xochimilco Ciudad de México      337     7
#> 260              Iztacalco Ciudad de México      337     8
#> 261 La Magdalena Contreras Ciudad de México      333     5
#> 262         Álvaro Obregón Ciudad de México      330    33
#> 263             Cuauhtémoc Ciudad de México      329    36
#> 264    Venustiano Carranza Ciudad de México      329    12
#> 265              Iztacalco Ciudad de México      319    22
#> 266      Gustavo A. Madero Ciudad de México      315    23
#> 267             Iztapalapa Ciudad de México      315    22
#> 268                Tláhuac Ciudad de México      314     7
#> 269         Álvaro Obregón Ciudad de México      312    29
#> 270             Milpa Alta Ciudad de México      311    14
#> 271             Cuauhtémoc Ciudad de México      310    76
#> 272              Iztacalco Ciudad de México      309     5
#> 273               Coyoacán Ciudad de México      307    12
#> 274         Álvaro Obregón Ciudad de México      293    18
#> 275               Coyoacán Ciudad de México      293    16
#> 276             Xochimilco Ciudad de México      293    16
#> 277  Cuajimalpa de Morelos Ciudad de México      292    20
#> 278           Azcapotzalco Ciudad de México      291    17
#> 279          Benito Juárez Ciudad de México      290    16
#> 280          Benito Juárez Ciudad de México      282    29
#> 281           Azcapotzalco Ciudad de México      280    12
#> 282             Cuauhtémoc Ciudad de México      271    18
#> 283         Miguel Hidalgo Ciudad de México      268    25
#> 284  Cuajimalpa de Morelos Ciudad de México      265    28
#> 285             Cuauhtémoc Ciudad de México      263   131
#> 286         Miguel Hidalgo Ciudad de México      261    26
#> 287      Gustavo A. Madero Ciudad de México      256    13
#> 288             Cuauhtémoc Ciudad de México      256    43
#> 289                Tlalpan Ciudad de México      255    17
#> 290                Tlalpan Ciudad de México      254    15
#> 291  Cuajimalpa de Morelos Ciudad de México      243    16
#> 292                Tlalpan Ciudad de México      239     9
#> 293    Venustiano Carranza Ciudad de México      237    31
#> 294                Tláhuac Ciudad de México      235     4
#> 295 La Magdalena Contreras Ciudad de México      235    12
#> 296          Benito Juárez Ciudad de México      233    12
#> 297      Gustavo A. Madero Ciudad de México      231   110
#> 298  Cuajimalpa de Morelos Ciudad de México      230    11
#> 299          Benito Juárez Ciudad de México      229    42
#> 300         Álvaro Obregón Ciudad de México      229    24
#> 301         Álvaro Obregón Ciudad de México      221    54
#> 302         Miguel Hidalgo Ciudad de México      220    27
#> 303             Iztapalapa Ciudad de México      218    13
#> 304  Cuajimalpa de Morelos Ciudad de México      217    18
#> 305 La Magdalena Contreras Ciudad de México      217     6
#> 306    Venustiano Carranza Ciudad de México      217    21
#> 307                Tlalpan Ciudad de México      212    21
#> 308         Álvaro Obregón Ciudad de México      211    26
#> 309         Miguel Hidalgo Ciudad de México      211   112
#> 310               Coyoacán Ciudad de México      208     7
#> 311                Tlalpan Ciudad de México      207     7
#> 312                Tláhuac Ciudad de México      204    10
#> 313           Azcapotzalco Ciudad de México      203    98
#> 314      Gustavo A. Madero Ciudad de México      202    40
#> 315                Tlalpan Ciudad de México      199    15
#> 316  Cuajimalpa de Morelos Ciudad de México      196    53
#> 317         Álvaro Obregón Ciudad de México      193    22
#> 318             Milpa Alta Ciudad de México      192    14
#> 319           Azcapotzalco Ciudad de México      190    18
#> 320             Iztapalapa Ciudad de México      190    34
#> 321          Benito Juárez Ciudad de México      190    19
#> 322 La Magdalena Contreras Ciudad de México      189    12
#> 323               Coyoacán Ciudad de México      189    20
#> 324 La Magdalena Contreras Ciudad de México      188     6
#> 325                Tlalpan Ciudad de México      188     6
#> 326      Gustavo A. Madero Ciudad de México      184    28
#> 327         Álvaro Obregón Ciudad de México      182    11
#> 328          Benito Juárez Ciudad de México      182    12
#> 329         Álvaro Obregón Ciudad de México      182    11
#> 330             Iztapalapa Ciudad de México      181    19
#> 331           Azcapotzalco Ciudad de México      181    20
#> 332  Cuajimalpa de Morelos Ciudad de México      180    18
#> 333             Cuauhtémoc Ciudad de México      177    20
#> 334  Cuajimalpa de Morelos Ciudad de México      176    12
#> 335             Cuauhtémoc Ciudad de México      175     5
#> 336              Iztacalco Ciudad de México      174    10
#> 337 La Magdalena Contreras Ciudad de México      174     3
#> 338                Tlalpan Ciudad de México      171    13
#> 339               Coyoacán Ciudad de México      170    10
#> 340         Miguel Hidalgo Ciudad de México      168    19
#> 341                Tláhuac Ciudad de México      165    10
#> 342         Miguel Hidalgo Ciudad de México      165    19
#> 343         Álvaro Obregón Ciudad de México      165    17
#> 344         Miguel Hidalgo Ciudad de México      165    14
#> 345             Iztapalapa Ciudad de México      163     9
#> 346         Miguel Hidalgo Ciudad de México      163    41
#> 347         Álvaro Obregón Ciudad de México      162    20
#> 348             Cuauhtémoc Ciudad de México      161    53
#> 349                Tláhuac Ciudad de México      159     6
#> 350         Miguel Hidalgo Ciudad de México      158    39
#> 351                Tlalpan Ciudad de México      158    20
#> 352             Iztapalapa Ciudad de México      158    11
#> 353             Cuauhtémoc Ciudad de México      158    13
#> 354      Gustavo A. Madero Ciudad de México      156    38
#> 355             Iztapalapa Ciudad de México      156     7
#> 356           Azcapotzalco Ciudad de México      155    12
#> 357    Venustiano Carranza Ciudad de México      154    17
#> 358          Benito Juárez Ciudad de México      153    13
#> 359                Tláhuac Ciudad de México      153    10
#> 360             Iztapalapa Ciudad de México      152     7
#> 361  Cuajimalpa de Morelos Ciudad de México      152    14
#> 362         Miguel Hidalgo Ciudad de México      148    23
#> 363         Miguel Hidalgo Ciudad de México      148    16
#> 364             Iztapalapa Ciudad de México      146     3
#> 365              Iztacalco Ciudad de México      145     5
#> 366    Venustiano Carranza Ciudad de México      144    42
#> 367             Iztapalapa Ciudad de México      143    15
#> 368         Álvaro Obregón Ciudad de México      141    24
#> 369             Xochimilco Ciudad de México      136     9
#> 370      Gustavo A. Madero Ciudad de México      134    14
#> 371         Álvaro Obregón Ciudad de México      134    19
#> 372    Venustiano Carranza Ciudad de México      133     7
#> 373         Miguel Hidalgo Ciudad de México      133    19
#> 374  Cuajimalpa de Morelos Ciudad de México      130    33
#> 375           Azcapotzalco Ciudad de México      130    22
#> 376                Tlalpan Ciudad de México      129     7
#> 377             Cuauhtémoc Ciudad de México      128    36
#> 378             Cuauhtémoc Ciudad de México      128    18
#> 379         Miguel Hidalgo Ciudad de México      128     7
#> 380              Iztacalco Ciudad de México      127     4
#> 381           Azcapotzalco Ciudad de México      126    32
#> 382             Cuauhtémoc Ciudad de México      126    10
#> 383             Cuauhtémoc Ciudad de México      125     8
#> 384             Milpa Alta Ciudad de México      125     2
#> 385          Benito Juárez Ciudad de México      124    13
#> 386          Benito Juárez Ciudad de México      123    53
#> 387 La Magdalena Contreras Ciudad de México      121     9
#> 388             Cuauhtémoc Ciudad de México      121    12
#> 389                Tlalpan Ciudad de México      119     7
#> 390             Iztapalapa Ciudad de México      118     7
#> 391         Álvaro Obregón Ciudad de México      118    32
#> 392             Cuauhtémoc Ciudad de México      118    17
#> 393             Cuauhtémoc Ciudad de México      118    61
#> 394             Cuauhtémoc Ciudad de México      116    18
#> 395               Coyoacán Ciudad de México      116     2
#> 396              Iztacalco Ciudad de México      115     4
#> 397             Cuauhtémoc Ciudad de México      115    14
#> 398             Iztapalapa Ciudad de México      114    19
#> 399             Iztapalapa Ciudad de México      114    11
#> 400             Iztapalapa Ciudad de México      113    17
#> 401             Iztapalapa Ciudad de México      113    13
#> 402           Azcapotzalco Ciudad de México      111    28
#> 403          Benito Juárez Ciudad de México      110     9
#> 404                Tláhuac Ciudad de México      109     4
#> 405                Tlalpan Ciudad de México      109    14
#> 406              Iztacalco Ciudad de México      108     6
#> 407  Cuajimalpa de Morelos Ciudad de México      104    10
#> 408          Benito Juárez Ciudad de México      103    14
#> 409          Benito Juárez Ciudad de México      103    25
#> 410         Miguel Hidalgo Ciudad de México      103    13
#> 411      Gustavo A. Madero Ciudad de México      101    53
#> 412         Álvaro Obregón Ciudad de México      100    24
#> 413         Miguel Hidalgo Ciudad de México      100     8
#>     pct_de_ocupados_origen
#> 1                     6.13
#> 2                     5.70
#> 3                     7.44
#> 4                     7.34
#> 5                     5.01
#> 6                     2.85
#> 7                     3.87
#> 8                     2.21
#> 9                     3.47
#> 10                    5.16
#> 11                    5.11
#> 12                    8.51
#> 13                    1.98
#> 14                    4.81
#> 15                    1.71
#> 16                    5.04
#> 17                    2.67
#> 18                    4.90
#> 19                    2.98
#> 20                    5.18
#> 21                    4.84
#> 22                    2.42
#> 23                    3.36
#> 24                    7.17
#> 25                    2.06
#> 26                    3.42
#> 27                    6.45
#> 28                    5.88
#> 29                    4.79
#> 30                    3.12
#> 31                    4.54
#> 32                    1.59
#> 33                    0.94
#> 34                    2.48
#> 35                    3.81
#> 36                    2.73
#> 37                    1.42
#> 38                    0.80
#> 39                    1.45
#> 40                    2.46
#> 41                    0.76
#> 42                    1.78
#> 43                    2.17
#> 44                    2.21
#> 45                    5.94
#> 46                    1.01
#> 47                    1.94
#> 48                    0.97
#> 49                    1.90
#> 50                    1.08
#> 51                    3.39
#> 52                    2.47
#> 53                    2.42
#> 54                    2.41
#> 55                    2.50
#> 56                    2.00
#> 57                    2.94
#> 58                    1.59
#> 59                    0.96
#> 60                    1.54
#> 61                    1.61
#> 62                    1.44
#> 63                    0.95
#> 64                    2.21
#> 65                    4.46
#> 66                    1.49
#> 67                    1.63
#> 68                    0.50
#> 69                    4.76
#> 70                    1.17
#> 71                    1.37
#> 72                    2.53
#> 73                    0.46
#> 74                    1.63
#> 75                    1.46
#> 76                    1.23
#> 77                    1.87
#> 78                    1.34
#> 79                    1.29
#> 80                    1.18
#> 81                    1.28
#> 82                    1.20
#> 83                    2.11
#> 84                    2.09
#> 85                    1.14
#> 86                    1.67
#> 87                    2.05
#> 88                    1.20
#> 89                    1.02
#> 90                    1.98
#> 91                    1.14
#> 92                    0.56
#> 93                    1.46
#> 94                    1.44
#> 95                    1.73
#> 96                    3.04
#> 97                    1.38
#> 98                    1.84
#> 99                    0.31
#> 100                   0.85
#> 101                   0.99
#> 102                   2.89
#> 103                   0.87
#> 104                   1.27
#> 105                   0.88
#> 106                   1.66
#> 107                   1.58
#> 108                   0.53
#> 109                   0.71
#> 110                   0.52
#> 111                   0.83
#> 112                   0.76
#> 113                   1.66
#> 114                   1.64
#> 115                   1.19
#> 116                   0.49
#> 117                   1.14
#> 118                   0.80
#> 119                   0.75
#> 120                   0.79
#> 121                   0.89
#> 122                   2.01
#> 123                   1.29
#> 124                   0.69
#> 125                   1.28
#> 126                   0.68
#> 127                   2.02
#> 128                   1.32
#> 129                   0.98
#> 130                   0.70
#> 131                   1.88
#> 132                   0.70
#> 133                   2.27
#> 134                   1.85
#> 135                   0.52
#> 136                   1.26
#> 137                   0.63
#> 138                   0.60
#> 139                   0.61
#> 140                   1.71
#> 141                   1.05
#> 142                   1.15
#> 143                   0.31
#> 144                   0.46
#> 145                   0.59
#> 146                   1.09
#> 147                   0.65
#> 148                   1.50
#> 149                   0.76
#> 150                   0.43
#> 151                   0.52
#> 152                   0.40
#> 153                   0.59
#> 154                   0.89
#> 155                   0.88
#> 156                   1.56
#> 157                   0.69
#> 158                   0.46
#> 159                   1.33
#> 160                   0.42
#> 161                   0.81
#> 162                   0.63
#> 163                   1.45
#> 164                   0.47
#> 165                   0.40
#> 166                   0.64
#> 167                   1.20
#> 168                   0.22
#> 169                   0.79
#> 170                   1.39
#> 171                   0.40
#> 172                   0.80
#> 173                   1.26
#> 174                   0.79
#> 175                   1.12
#> 176                   0.70
#> 177                   0.54
#> 178                   0.81
#> 179                   1.23
#> 180                   0.53
#> 181                   0.12
#> 182                   0.35
#> 183                   0.71
#> 184                   0.21
#> 185                   0.62
#> 186                   0.40
#> 187                   0.11
#> 188                   1.13
#> 189                   0.66
#> 190                   0.59
#> 191                   0.33
#> 192                   0.64
#> 193                   0.63
#> 194                   0.47
#> 195                   0.64
#> 196                   2.28
#> 197                   0.58
#> 198                   0.95
#> 199                   0.30
#> 200                   0.43
#> 201                   0.58
#> 202                   0.30
#> 203                   0.16
#> 204                   0.29
#> 205                   0.79
#> 206                   0.27
#> 207                   0.24
#> 208                   0.48
#> 209                   0.90
#> 210                   0.94
#> 211                   0.51
#> 212                   0.08
#> 213                   0.14
#> 214                   0.24
#> 215                   0.71
#> 216                   0.46
#> 217                   0.80
#> 218                   0.43
#> 219                   0.50
#> 220                   0.68
#> 221                   0.24
#> 222                   0.14
#> 223                   0.14
#> 224                   0.24
#> 225                   0.45
#> 226                   0.62
#> 227                   0.47
#> 228                   0.22
#> 229                   0.75
#> 230                   0.19
#> 231                   0.42
#> 232                   0.72
#> 233                   0.58
#> 234                   0.40
#> 235                   0.41
#> 236                   0.19
#> 237                   0.21
#> 238                   0.36
#> 239                   0.29
#> 240                   0.55
#> 241                   0.69
#> 242                   0.21
#> 243                   1.41
#> 244                   0.34
#> 245                   0.67
#> 246                   0.15
#> 247                   0.19
#> 248                   0.26
#> 249                   0.96
#> 250                   0.34
#> 251                   0.18
#> 252                   0.17
#> 253                   0.46
#> 254                   0.29
#> 255                   0.46
#> 256                   0.34
#> 257                   0.19
#> 258                   1.17
#> 259                   0.13
#> 260                   0.13
#> 261                   0.09
#> 262                   1.26
#> 263                   1.14
#> 264                   0.18
#> 265                   0.16
#> 266                   0.50
#> 267                   0.54
#> 268                   0.29
#> 269                   0.48
#> 270                   0.21
#> 271                   2.74
#> 272                   0.09
#> 273                   0.45
#> 274                   0.47
#> 275                   0.38
#> 276                   0.13
#> 277                   0.50
#> 278                   0.39
#> 279                   0.47
#> 280                   0.43
#> 281                   0.41
#> 282                   0.43
#> 283                   0.91
#> 284                   0.81
#> 285                   1.16
#> 286                   0.99
#> 287                   0.23
#> 288                   1.50
#> 289                   0.13
#> 290                   0.21
#> 291                   0.61
#> 292                   0.13
#> 293                   1.39
#> 294                   0.07
#> 295                   0.15
#> 296                   0.37
#> 297                   1.02
#> 298                   0.10
#> 299                   1.34
#> 300                   1.32
#> 301                   0.55
#> 302                   0.67
#> 303                   0.35
#> 304                   0.55
#> 305                   0.10
#> 306                   0.33
#> 307                   0.32
#> 308                   0.93
#> 309                   0.93
#> 310                   0.11
#> 311                   0.47
#> 312                   0.18
#> 313                   0.89
#> 314                   1.25
#> 315                   0.19
#> 316                   0.49
#> 317                   0.59
#> 318                   0.13
#> 319                   0.18
#> 320                   1.11
#> 321                   0.72
#> 322                   0.13
#> 323                   0.29
#> 324                   0.25
#> 325                   0.17
#> 326                   0.98
#> 327                   0.29
#> 328                   0.31
#> 329                   0.46
#> 330                   0.63
#> 331                   0.41
#> 332                   0.68
#> 333                   0.78
#> 334                   0.16
#> 335                   0.05
#> 336                   0.15
#> 337                   0.04
#> 338                   0.25
#> 339                   0.27
#> 340                   0.58
#> 341                   0.14
#> 342                   0.72
#> 343                   0.37
#> 344                   0.22
#> 345                   0.21
#> 346                   1.47
#> 347                   0.95
#> 348                   0.99
#> 349                   0.09
#> 350                   1.39
#> 351                   0.69
#> 352                   0.40
#> 353                   0.40
#> 354                   1.38
#> 355                   0.09
#> 356                   0.54
#> 357                   0.53
#> 358                   0.15
#> 359                   0.08
#> 360                   0.13
#> 361                   0.23
#> 362                   0.87
#> 363                   0.70
#> 364                   0.22
#> 365                   0.08
#> 366                   0.63
#> 367                   0.44
#> 368                   1.07
#> 369                   0.07
#> 370                   0.30
#> 371                   0.18
#> 372                   0.17
#> 373                   0.54
#> 374                   1.17
#> 375                   0.69
#> 376                   0.17
#> 377                   1.16
#> 378                   0.52
#> 379                   0.03
#> 380                   0.05
#> 381                   1.11
#> 382                   0.43
#> 383                   0.21
#> 384                   0.03
#> 385                   0.28
#> 386                   0.54
#> 387                   0.10
#> 388                   0.58
#> 389                   0.19
#> 390                   0.19
#> 391                   1.07
#> 392                   0.75
#> 393                   1.98
#> 394                   0.62
#> 395                   0.03
#> 396                   0.05
#> 397                   0.26
#> 398                   1.03
#> 399                   0.17
#> 400                   0.60
#> 401                   0.50
#> 402                   0.69
#> 403                   0.38
#> 404                   0.05
#> 405                   0.64
#> 406                   0.10
#> 407                   0.60
#> 408                   0.55
#> 409                   0.91
#> 410                   0.23
#> 411                   1.69
#> 412                   0.88
#> 413                   0.25
obtener_flujos(destino = "Monterrey", minimo = 1000)
#> ✔ 17 flujos con 307,385 personas que trabajan fuera de su municipio.
#> ℹ Estimaciones de la muestra del Censo 2020: con menos de 30 casos, tómalas con
#>   cuidado.
#> ℹ No incluye a quien no dijo su municipio de trabajo (variable
#>   pct_destino_no_especificado).
#>    origen            nombre_origen estado_origen destino nombre_destino
#> 1   19026                Guadalupe    Nuevo León   19039      Monterrey
#> 2   19021         General Escobedo    Nuevo León   19039      Monterrey
#> 3   19006                  Apodaca    Nuevo León   19039      Monterrey
#> 4   19046 San Nicolás de los Garza    Nuevo León   19039      Monterrey
#> 5   19031                   Juárez    Nuevo León   19039      Monterrey
#> 6   19018                   García    Nuevo León   19039      Monterrey
#> 7   19048           Santa Catarina    Nuevo León   19039      Monterrey
#> 8   19019   San Pedro Garza García    Nuevo León   19039      Monterrey
#> 9   19010                El Carmen    Nuevo León   19039      Monterrey
#> 10  19041                Pesquería    Nuevo León   19039      Monterrey
#> 11  19025           General Zuazua    Nuevo León   19039      Monterrey
#> 12  19049                 Santiago    Nuevo León   19039      Monterrey
#> 13  19045         Salinas Victoria    Nuevo León   19039      Monterrey
#> 14  19012        Ciénega de Flores    Nuevo León   19039      Monterrey
#> 15  05030                 Saltillo      Coahuila   19039      Monterrey
#> 16  19009        Cadereyta Jiménez    Nuevo León   19039      Monterrey
#> 17  19033                  Linares    Nuevo León   19039      Monterrey
#>    estado_destino personas casos pct_de_ocupados_origen
#> 1      Nuevo León    60404  1613                  21.30
#> 2      Nuevo León    45106  1532                  22.77
#> 3      Nuevo León    41525  1195                  13.59
#> 4      Nuevo León    36693  1584                  21.34
#> 5      Nuevo León    33694  1915                  16.67
#> 6      Nuevo León    31952  1675                  19.10
#> 7      Nuevo León    21715  1468                  15.85
#> 8      Nuevo León    11931   425                  20.70
#> 9      Nuevo León     5672   827                  14.01
#> 10     Nuevo León     3594   169                   5.25
#> 11     Nuevo León     2889   330                   6.99
#> 12     Nuevo León     2649   268                  14.14
#> 13     Nuevo León     2431   166                   6.61
#> 14     Nuevo León     2205   291                   7.51
#> 15     Nuevo León     1998    34                   0.55
#> 16     Nuevo León     1922    74                   3.99
#> 17     Nuevo León     1005    90                   2.99
```
