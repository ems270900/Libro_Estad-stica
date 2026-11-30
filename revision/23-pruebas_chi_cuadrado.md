# Capítulo 23. Pruebas chi-cuadrado

Fecha: 2026-11-25. Estado: borrador.

- Escrito: estadístico de Pearson; regla de Cochran para esperados pequeños; bondad de ajuste con probabilidades dadas y con parámetros estimados (grados de libertad); independencia y homogeneidad en cuadros de contingencia, residuos estandarizados; cuadros de 2 × 2 con corrección de Yates y prueba de Fisher.
- Ejemplos: accidentes por día de la semana (uniforme); llegada de camiones a una planta (Poisson con λ estimado, con la corrección de grados de libertad que `chisq.test()` no hace); tipo de falla de cilindros según la planta (3 × 3); bloques defectuosos en 2 × 2.
- Interactivo: calculadora de independencia para cuadros de hasta 3 × 3.
- Figuras propias (R): observados contra esperados de la Poisson, proporciones de tipo de falla por planta.
- Datos: `llegada_camiones_hipotetica.csv`, `tipo_falla_cilindros_hipotetico.csv`.
- Fuentes: Pearson (1900), Cochran (1954), Yates (1934), Montgomery y Runger (2014), Walpole et al. (2012), Illowsky y Dean (2018).
- Sin epígrafe: el libro no los lleva (decisión del autor, 2026-11-25).
- Diversificación de ramas (2026-11-25): la prueba de independencia pasa al mecanismo de falla de 180 deslizamientos según el material del talud, con `deslizamientos_material_hipotetico.csv` (mismos conteos, χ² = 7.997, p = 0.092); se borró `tipo_falla_cilindros_hipotetico.csv`. El cuadro de 2 × 2 usa ahora los trabajadores de las dos obras del capítulo 22. Se ajustaron la calculadora y los ejercicios 3, 5 y 6. Se conservan las etiquetas `tbl-chi-contingencia` y `fig-chi-fallas`.

## Ampliación didáctica (2026-11-25)

- Secciones nuevas: origen de la distribución chi-cuadrado (simulación interactiva), bondad de ajuste a la normal con clases equiprobables (velocidades en una ruta rural, datos hipotéticos nuevos), residuos estandarizados, V de Cramér, errores comunes.
- Datos nuevos: `datos/velocidades_ruta_rural_hipoteticas.csv`. Ejercicios 7 a 10.
- Leyendas cortas, títulos sin la forma "De X a Y", ejemplos nuevos fuera del concreto.

## Menos ejemplos de concreto (2026-11-30)

- Bondad de ajuste a Poisson: la planta de concreto pasa a camiones recolectores en un relleno sanitario (ambiental); mismo archivo de datos. Cambio solo de contexto: los números y el código dan los mismos resultados.

## Zonas de rechazo (2026-11-30)

- Sección nueva: por qué la zona de rechazo de las pruebas chi-cuadrado está siempre en la cola derecha.
- Gráfica de la zona de rechazo en los cuatro ejemplos (accidentes por día, camiones, velocidades y taludes). Ejercicio 11.
