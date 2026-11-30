# Capítulo 19. Intervalos de confianza, de predicción y de tolerancia

Fecha: 2026-11-25. Estado: borrador.

- Escrito: forma general del intervalo; interpretación del nivel de confianza; convención de valores críticos (área a la derecha, igual que el apéndice A) y aviso sobre las funciones q de R; intervalos para la media con σ conocida y desconocida, para la proporción (Wald, Wilson y Clopper-Pearson) y para la varianza; intervalos de predicción y de tolerancia (factor k con la aproximación de Howe y el exacto); tamaño de muestra para media y proporción; cuadro resumen.
- Ejemplos: media con σ conocida (36 cilindros); esfuerzo de fluencia de 10 varillas con `t.test()`; proporción de cilindros bajo la resistencia mínima (10 de 85) con tres métodos; varianza de 25 cilindros; los tres intervalos para el mismo lote, con `tolerance::normtol.int()`; tamaño de muestra.
- Interactivos: 50 intervalos de confianza con controles de confianza y n y botón de nuevas muestras; calculadora de tamaño de muestra.
- Paquete nuevo: `tolerance` (R base no calcula factores de tolerancia).
- Figuras propias (R): t contra normal, chi-cuadrado con valores críticos, comparación de los tres intervalos.
- Datos: `varillas_fluencia_hipoteticas.csv` (valores del material del curso, Semana 6), `lote_cilindros_hipotetico.csv`.
- Fuentes: Montgomery y Runger (2014), Walpole et al. (2012), Illowsky y Dean (2018), Neyman (1937), Student (1908), Wilson (1927), Clopper y Pearson (1934), Agresti y Coull (1998), Howe (1969).
- Cambio respecto del material del curso: las varillas se presentan con esfuerzo de fluencia (objetivo 300 MPa) en lugar de resistencia a la tracción, que en acero de refuerzo es bastante mayor.
- Sin epígrafe: el libro no los lleva (decisión del autor, 2026-11-25).
- Diversificación de ramas (2026-11-25): la media con σ conocida pasa a la DBO₅ del efluente de una planta de tratamiento (mismos números, en mg/L); la proporción, a vehículos que exceden el límite en una zona escolar (10 de 85); la varianza, al grado de compactación de una base granular con `compactacion_campo_hipotetica.csv` nuevo (s² = 1.457 %², σ entre 0.94 y 1.68 %); el tamaño de muestra, a medidores de agua y viviendas con fugas (23, 385 y 114). El ejemplo de los tres intervalos conserva el lote de cilindros.

## Ampliación didáctica (2026-11-25)

- Secciones nuevas: anatomía de un intervalo (analogía de la herradura), cobertura real de Wald y Wilson con la regla del tres, intervalo para la media de una exponencial (bombas, χ² con 2n g. l. y comprobación por simulación), cotas unilaterales (asentamiento de un terraplén), errores comunes con cuadro.
- Interactivos nuevos: cobertura exacta de Wald y Wilson; tres intervalos (confianza, predicción y tolerancia) según n.
- Dos filas nuevas en el cuadro resumen. Ejercicios 8 a 11.
- Fuente nueva: Hanley y Lippman-Hand (1983). 
- Leyendas cortas, títulos sin la forma "De X a Y", ejemplos nuevos fuera del concreto.
- Cita resuelta (2026-11-25): el intervalo exponencial se respalda con el NIST/SEMATECH e-Handbook of Statistical Methods, sec. 8.4.5.1 (verificada en línea), y la relación chi-cuadrado y gamma con Montgomery y Runger (2014). Se agregó la variante para ensayos detenidos en un tiempo fijo.

## Ampliación con la presentación de la semana 6 (2026-11-30)

- Sección nueva: procedimiento paso a paso para construir un intervalo (seis pasos), con la lectura de la tabla t y de la tabla Z, y la diferencia entre desviación estándar y error estándar.
- Ejemplo nuevo: caudal medio de un canal de riego con la tabla t (16 aforos hipotéticos), a mano y con R.
- Sección nueva: qué hace más ancho o más angosto un intervalo (confianza, variabilidad y tamaño de muestra), con figura de tres paneles y la advertencia de que un intervalo angosto no corrige el sesgo.
- Lista de errores de cálculo frecuentes (z con σ desconocida, s en vez de s/√n, α en vez de α/2, redondear n hacia abajo, omitir unidades o parámetro). Ejercicios 12 y 13.
- Compilación en la nube: hace falta el paquete `tolerance` (`apt-get install r-cran-tolerance`).
