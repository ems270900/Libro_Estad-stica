# Capítulo 27. Supuestos, diagnóstico y medidas remediales

Fecha: 2026-11-25. Estado: borrador.

- Escrito: supuestos LINE y consecuencias de su falla (cuadro); residuos estandarizados y estudentizados; patrones de residuos; los cuatro gráficos de `plot()`; pruebas de Shapiro-Wilk, Breusch-Pagan (versión de Koenker) y Durbin-Watson, con sus limitaciones; atípicos, apalancamiento ($h_{ii}$) e influencia (distancia de Cook); qué hacer con un punto influyente; cuadro de medidas remediales; transformaciones y su interpretación; Box-Cox; corrección del sesgo al volver de logaritmos (recuadro para profundizar); estrategia completa de un análisis de regresión.
- Base: diapositivas de la Semana 7, @montgomery2012introduction caps. 4 a 6, @fox2019companion cap. 8, @helsel2020statistical cap. 9 y las fuentes originales (@shapiro1965analysis, @breusch1979simple, @koenker1981note, @durbin1950testing, @cook1977detection, @box1964analysis).
- Ejemplos (Solución:, pseudocódigo, base R y función de R): curvatura en el modelo de los 48 cilindros y corrección con $\ln(\text{edad})$; apalancamiento, residuos estandarizados y Cook de las diez mezclas (a mano y con `hatvalues()`, `rstandard()`, `cooks.distance()`); caudal contra área de 20 cuencas (Breusch-Pagan a mano y con `lmtest::bptest()`, `MASS::boxcox()`, modelo log-log y predicción).
- Paquete nuevo: lmtest, para `bptest()` y `dwtest()`. MASS viene con R.
- Figuras propias: patrones de residuos, `plot()` del modelo de las mezclas, residuos contra edad, tres casos de atípico, apalancamiento e influencia, residuos de las cuencas.
- Interactivo: mezcla adicional movible con recta, $h$, $r$ y distancia de Cook en vivo (`#fig-diag-interactivo`).
- Sin epígrafe: el libro no los lleva (decisión del autor, 2026-11-25).

## Cambios (2026-11-25): ejemplos de otras ramas

- A pedido del autor (menos ejemplos de concreto), el hilo de las diez mezclas agua/cemento pasa a velocidad contra densidad del tránsito en diez periodos hipotéticos de un tramo de autopista (modelo de Greenshields, `@greenshields1935study`, entrada nueva en `references.bib`). Datos: `datos/greenshields_tramo_hipotetico.csv` (semilla 1935 en `herramientas/datos_parte6.R`), que reemplaza a `mezclas_ac_hipoteticas.csv`.
- Cifras a mano verificadas con R 4.3.3: x̄ = 42, ȳ = 54.30, Sxx = 4240, Syy = 2675.92, Sxy = −3346.8, r = −0.994, t = −24.87, b0 = 87.452, b1 = −0.78934, SSE = 34.158, R² = 0.987, s = 2.066, F = 618.7, ŷ(40) = 55.88 con intervalos 54.36–57.39 (media) y 50.88–60.88 (predicción); en el capítulo 27, periodo 8 con h = 0.176, r = 1.92 y D = 0.397.
- Interactivos actualizados con los datos nuevos. Etiquetas sin renombrar (`fig-cor-mezclas`, `tbl-cor-mano`, etc.).

## Ampliación (2026-11-25)

- Secciones nuevas: interactivo de problemas vistos en los residuos, con Durbin-Watson en vivo (`#fig-diag-interactivo-patrones`); cómo leer el gráfico Q-Q con figura de cuatro patrones (@wilk1968probability); más explicación de Shapiro-Wilk; relación $DW \approx 2(1 - r_1)$; término cuadrático con cálculo a mano centrado; mínimos cuadrados ponderados; cuadro de errores comunes; cita de @duan1983smearing.
- Ejemplos nuevos: autocorrelación en un piezómetro de un talud (geotecnia, `datos/piezometro_talud_hipotetico.csv`, semilla 2771) y humedad óptima de un ensayo Proctor con una parábola (datos en el bloque).
- Ejercicios 9 a 12 nuevos.

## Cambios (2026-11-25): residuos

- La intuición de los residuos (qué son, residuo contra error, ruido sin estructura) se trasladó al capítulo 25, junto a la recta movible. La sección de residuos (`#sec-diag-residuos`) abre con un resumen y una referencia cruzada a `@sec-rls-residuos-intuicion`, y conserva los residuos estandarizados y estudentizados, que dependen del apalancamiento.
- Las figuras no se anuncian como interactivas.

## Cambios (2026-11-25): transformación de Box-Cox

- A pedido del autor, Box-Cox pasa de un párrafo a una subsección completa (`#sec-diag-boxcox`): intuición, familia (`@eq-diag-boxcox`), cuadro de valores de λ con la dispersión que corrigen (λ = 1 − α si σ ∝ μ^α), versión normalizada con la media geométrica, perfil de verosimilitud e intervalo del 95 % (máximo − 1.92), redondeo, vuelta a la escala original, cuándo no usarla y variantes (dos parámetros, Yeo-Johnson con `car::powerTransform()`).
- Ejemplo de caudales ampliado: cálculo a mano de ℓ(0.5), cuadro y figura del perfil, código a mano y con `MASS::boxcox()`. Cifras verificadas con R: ẏ = 3.753, λ̂ = 0.24, IC −0.03 a 0.49; con √Q, Breusch-Pagan p = 0.016.
- Referencia nueva: `yeo2000new` (Biometrika, DOI verificado).

## Cambios (2026-12-01): complementos de la presentación del tema 7

- `#tbl-diag-transformaciones`: la lectura del modelo $\ln y = \beta_0 + \beta_1 x$ incluye el cambio exacto $100(e^{\beta_1} - 1)$ % y la aproximación $100\beta_1$ %, con un párrafo que la deriva y un ejemplo ($\beta_1 = 0.05$ da 5.1 %; con $\beta_1 = 0.5$, 65 % contra 50 %).
- `#tbl-diag-remedios`: se agregan errores estándar robustos (embudo), modelos con errores correlacionados y la ubicación o el grupo como predictor (dependencia), y centrar $x$ antes de crear $x^2$ o interacciones y medir donde los predictores varíen por separado (multicolinealidad). Párrafo nuevo que explica las tres, con `car::hccm()` citado en @fox2019companion, cap. 5.
