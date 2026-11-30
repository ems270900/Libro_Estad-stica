# Capítulo 18. Estimación puntual

Fecha: 2026-11-25. Estado: borrador.

- Escrito: parámetro, estimador y estimación (cuadro de estimadores); sesgo, con demostración de por qué se divide entre n − 1 (recuadro plegable) y simulación del sesgo de la varianza; error estándar de la media y de la proporción; error cuadrático medio, eficiencia y consistencia; máxima verosimilitud para una proporción y para la exponencial, con Newton-Raphson y cuadro de iteraciones; método de los momentos.
- Ejemplos: estimaciones puntuales de un lote de 25 cilindros (a mano, base R); tiempo medio entre fallas de 20 bombas por máxima verosimilitud (fórmula exacta, Newton-Raphson, `optimize()` y `MASS::fitdistr()`).
- Interactivo: función de verosimilitud binomial con controles de n y x.
- Figuras propias (R): sesgo de los dos estimadores de la varianza, log-verosimilitud de la exponencial.
- Datos: `lote_cilindros_hipotetico.csv`, `tiempo_falla_bombas_hipotetico.csv`.
- Fuentes: Montgomery y Runger (2014), Walpole et al. (2012), Wasserman (2004), Illowsky y Dean (2018), Fisher (1922).
- Sin epígrafe: el libro no los lleva (decisión del autor, 2026-11-25).

## Ampliación didáctica (2026-11-25)

- Secciones nuevas: por qué se estima (población y muestra), sesgo y varianza con la analogía de la diana, consistencia, lluvias máximas y la distribución de Gumbel (momentos y máxima verosimilitud con `precipitacion_maxima_diaria.csv`, lluvia de 50 años), errores comunes.
- Interactivos nuevos: diana de sesgo y varianza; error estándar de la media según n (tiempos de viaje lognormales).
- Figuras nuevas: población y muestra, dianas, consistencia (simulación en caché), ajuste de Gumbel.
- Ejercicios 7 a 10.
- Fuentes nuevas: Chow, Maidment y Mays (1988); Gumbel (1958).
- Leyendas cortas, títulos sin la forma "De X a Y", ejemplos nuevos fuera del concreto.
- Las dianas de sesgo y varianza usan `dg_dianas` de `R/diagramas.R`, igual que el capítulo 7.

## Teorema del límite central sin repetición (2026-11-30)

- La sección del error estándar volvía a presentar como nuevas las fórmulas de σ/√n y de la proporción, y la regla de cuadruplicar n, que ya se deducen en el capítulo 17. Ahora se presentan como recordatorio con referencia a `@sec-muestreo-media` y `@sec-muestreo-proporcion`. Se conservan las ecuaciones `eq-est-ee-media` y `eq-est-ee-proporcion` porque se citan en el ejemplo y en el ejercicio 8.
- La figura `fig-est-int-ee` se mantiene porque su foco es distinto (desviación de los datos contra error estándar); el texto ahora la distingue de `fig-muestreo-interactivo` y remite a `@sec-muestreo-tlc`.

## Menos ejemplos de concreto (2026-11-30)

- Ejercicio 2: tubos de concreto pasan a hidrantes con fugas. Cambio solo de contexto: los números y el código dan los mismos resultados.

## Ampliación con la presentación de la semana 6 (2026-11-30)

- Sección nueva: estimar a mano, paso a paso, con el ejemplo de las diez varillas (cuadro de desviaciones y cuadrados, varianza con n − 1, desviación estándar y error estándar, a mano y con R). El ejemplo termina con la pregunta que abren los capítulos 19 y 20.
- Sección nueva: el error de estimación, con figura de 20 controles simulados y la franja de ± 2 errores estándar que prepara la idea del intervalo de confianza.
- Ejercicios 11 y 12. `datos/LEEME.md` registra que las varillas se usan también en el capítulo 18.
