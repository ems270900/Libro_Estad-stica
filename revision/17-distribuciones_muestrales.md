# Capítulo 17. Muestreo, distribuciones muestrales y teorema del límite central

Fecha: 2026-11-25. Estado: borrador. Capítulo nuevo respecto al curso.

- Escrito: población, muestra, parámetro y estadístico; muestreo aleatorio simple; distribución muestral de la media construida por simulación y error estándar; corrección por población finita; teorema del límite central para medias y para sumas, con la regla n ≥ 30 y sus límites; distribución de la proporción muestral; chi-cuadrado, t y F como distribuciones muestrales, con la notación de las tablas del apéndice A.
- Base: @illowsky2018introductory cap. 7; @wasserman2004all caps. 2 y 5.
- Ejemplos (con Solución:, pseudocódigo y R): probabilidad de un tiempo promedio alto con la población de tiempos de viaje descargable (fórmula y simulación); comprobación por simulación de la distribución de (n − 1)S²/σ².
- Figuras propias con R: población y medias muestrales, cuadrícula del teorema del límite central (tres poblaciones y cuatro tamaños), t contra normal, histograma de la chi-cuadrado simulada. Los bloques de simulación llevan `cache: true`.
- Interactivo: teorema del límite central con cinco poblaciones, n de 1 a 100 y botón para repetir el muestreo (`#fig-muestreo-interactivo`).

## Ampliación (2026-11-25)

- Agregado: cuadro de ejemplos de población, muestra y estadístico; sección de la ley de los grandes números con la falacia del jugador; error estándar según n; distribución muestral de una proporción (vehículos pesados, con fórmula, valor exacto y simulación); grados de libertad y división entre n − 1 (para profundizar, con simulación); sección de errores comunes.
- Figuras nuevas: ley de los grandes números, error estándar contra n.
- Interactivo nuevo (`#fig-muestreo-int-t`): t de Student contra normal con grados de libertad y cuantiles calculados en el navegador (comparados con `qt()`).
- Ejercicios 10 a 13 y lecturas recomendadas.

## Teorema del límite central sin repetición (2026-11-30)

- El capítulo tenía dos secciones de nivel 2 con el mismo título: "Teorema del límite central" (`#sec-muestreo-tlc`, enunciado, condiciones, figura de doce histogramas, ejemplo y teorema para sumas) y "El teorema del límite central" (`#sec-muestreo-interactivo`, la figura interactiva), separadas por la sección de la proporción.
- La figura interactiva pasó a ser la subsección "Las medias de cinco poblaciones" dentro de `#sec-muestreo-tlc`, después del ejemplo y antes del teorema para sumas. Se conservaron las etiquetas `sec-muestreo-interactivo` y `fig-muestreo-interactivo`; la leyenda pasó a "Medias muestrales de cinco poblaciones." para no repetir el título de la sección. No se quitó contenido.
- Este capítulo queda como el único lugar donde se explica el teorema. Los capítulos 16, 18 y 19 lo mencionan con un recordatorio breve y remiten a `@sec-muestreo-tlc`.

## Menos ejemplos de concreto (2026-11-30)

- Simulación de la varianza muestral: la resistencia del concreto pasa al límite líquido de un banco de préstamo (geotecnia), con los mismos parámetros. Cambio solo de contexto: los números y el código dan los mismos resultados.
