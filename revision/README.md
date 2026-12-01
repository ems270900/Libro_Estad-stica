# Registro de cambios por capítulo

Cada capítulo tiene su propio registro en esta carpeta (`NN-tema.md`), con lo que se escribió, las fuentes verificadas, las figuras y los ejemplos, y lo que queda pendiente para el autor. Este cuadro resume el estado de todos los capítulos y se actualiza en cada entrega.

Estados: **Por escribir**, **Borrador**, **Revisado** (revisión completa con `GUIA_ESTILO.md`), **Aprobado por el autor**.

| Capítulo | Estado | Registro | Pull requests |
|:--|:--|:--|:--|
| Plantilla del repositorio | Lista | — | (este PR) |
| Estética de la interfaz (paleta petróleo y ámbar, favicon ∮, tabla de contenidos web como hidrología, botón de inicio, autor y correo en la portada) | Lista | — | rama claude/project-thread-f8e1p8 |
| Publicación web (GitHub Pages) y proyecto de presentaciones en `clases/` | Lista | [clases/README.md](../clases/README.md) | Flujo `.github/workflows/publicar.yml`, índice de clases y convención para los temas 1 a 6 (2026-11-30); resultados congelados de los capítulos 12 y 16 a 19 actualizados |
| Presentaciones reorganizadas en 8 temas, `clases/NN-tema/` | Borrador | [clases/README.md](../clases/README.md) | Carpetas nombradas por tema (sin "semana"), índice sin columna de semana, direcciones antiguas `semana-0N/` redirigidas; tema 2 titulado "Probabilidad condicional y técnicas de conteo" y tema 6 "Prueba de hipótesis" (2026-12-01) |
| Presentación del tema 7, Regresión lineal (`clases/07-regresion-lineal/`) | Borrador | [clases/07-regresion-lineal/index.qmd](../clases/07-regresion-lineal/index.qmd) | 80 diapositivas en seis clases (correlación, recta de mínimos cuadrados, ajuste e inferencia, múltiple con matrices y proyección, diagnóstico y medidas remediales, ejercicios resueltos); dos interactivos (2026-12-01) |
| Presentación del tema 8, Diseño de experimentos (`clases/08-diseno-experimentos/`) | Borrador | [clases/08-diseno-experimentos/index.qmd](../clases/08-diseno-experimentos/index.qmd) | 76 diapositivas en seis clases (principios del diseño, ANOVA de un factor, comparaciones múltiples y supuestos, bloques, factorial de dos factores, 2^k con ejercicios resueltos); cuatro interactivos (2026-12-01) |
| Presentación del tema 4 (Distribuciones de probabilidad), `clases/04-distribuciones-probabilidad/` | Borrador | — | 69 diapositivas basadas en el capítulo 13, dos interactivos y 19 errores del material de la Semana 4 corregidos; ejemplos repartidos entre las seis ramas, con menos concreto (2026-11-30) |
| Presentación del tema 1 (Introducción y conceptos básicos), `clases/01-introduccion/` | Borrador | — | 85 diapositivas en 7 clases basadas en los capítulos 7, 10 y 12, cinco interactivos (muestreo, clasificar variables, operaciones en el diagrama de Venn, regla de la suma y ley de los grandes números) y los errores del material de la Semana 1 corregidos; ejemplos repartidos entre las ramas, con menos concreto (2026-11-30) |
| Presentación del tema 2 (Probabilidad condicional y técnicas de conteo), `clases/02-probabilidad-condicional/` | Borrador | — | 83 diapositivas en 5 clases basadas en los capítulos 11 y 12, tres interactivos (independencia, Bayes y fórmulas de conteo) y los errores del material de la Semana 2 corregidos; ejemplos repartidos entre las ramas, con menos concreto (2026-11-30) |
| Presentaciones de los temas 3, 5 y 6, `clases/03-estadistica-descriptiva/`, `05-distribuciones-parametricas/` y `06-prueba-hipotesis/` | Borrador | — | Estadística descriptiva (PR #63), distribuciones paramétricas (PR #59) y prueba de hipótesis (PR #66); detalle en `revision/pendientes.md` y en la descripción de cada PR (2026-11-30) |
| Portada, prefacio, introducción y palabras finales | Borrador | — | Prefacio, introducción y palabras finales; imagen de portada generada por código; diagramas con estilo común; observaciones del autor (2026-11-30): frase del concreto en las palabras finales |
| 1. R y RStudio | Borrador | [01-r_rstudio.md](01-r_rstudio.md) | Parte I; ampliación |
| 2. Objetos, tipos de datos y operadores | Borrador | [02-objetos_operadores.md](02-objetos_operadores.md) | Parte I; ampliación |
| 3. Datos y data frames | Borrador | [03-datos_dataframes.md](03-datos_dataframes.md) | Parte I; ampliación |
| 4. Gráficos en R | Borrador | [04-graficos.md](04-graficos.md) | Parte I; ampliación; límites de Tukey y reorganización de gráficos (2026-11-25) |
| 5. Documentos reproducibles con R Markdown | Borrador | [05-rmarkdown.md](05-rmarkdown.md) | Parte I; ampliación |
| 6. Programación y simulación en R | Borrador | [06-programacion_simulacion.md](06-programacion_simulacion.md) | Parte I; ampliación; diversificación de ramas |
| 7. La estadística en la ingeniería civil | Borrador | [07-estadistica_ingenieria.md](07-estadistica_ingenieria.md) | Parte II; ampliación |
| 8. Presentación de datos: cuadros y gráficos | Borrador | [08-presentacion_datos.md](08-presentacion_datos.md) | Parte II; ampliación; límites de Tukey y reorganización de gráficos (2026-11-25) |
| 9. Medidas de tendencia central, posición y variabilidad | Borrador | [09-medidas_descriptivas.md](09-medidas_descriptivas.md) | Parte II; ampliación; límites de Tukey y reorganización de gráficos (2026-11-25) |
| 10. Experimentos, eventos y axiomas de la probabilidad | Borrador (ampliado 2026-11-25) | [10-experimentos_eventos.md](10-experimentos_eventos.md) | Parte III |
| 11. Técnicas de conteo | Borrador (ampliado 2026-11-25) | [11-tecnicas_conteo.md](11-tecnicas_conteo.md) | Parte III; diversificación de ramas |
| 12. Probabilidad condicional, independencia y teorema de Bayes | Borrador (ampliado 2026-11-25) | [12-probabilidad_condicional.md](12-probabilidad_condicional.md) | Parte III; diversificación de ramas |
| 13. Variables aleatorias | Borrador | [13-variables_aleatorias.md](13-variables_aleatorias.md) | Parte IV |
| 14. Distribuciones discretas | Borrador | [14-distribuciones_discretas.md](14-distribuciones_discretas.md) | Parte IV; diversificación de ramas |
| 15. Distribuciones continuas | Borrador | [15-distribuciones_continuas.md](15-distribuciones_continuas.md) | Parte IV |
| 16. La distribución normal y sus aproximaciones | Borrador | [16-distribucion_normal.md](16-distribucion_normal.md) | Parte IV; diversificación de ramas |
| 17. Muestreo, distribuciones muestrales y teorema del límite central | Borrador | [17-distribuciones_muestrales.md](17-distribuciones_muestrales.md) | Parte IV |
| 24. Asociación y correlación | Borrador | [24-correlacion.md](24-correlacion.md) | Parte VI; diversificación de ramas |
| 25. Regresión lineal simple | Borrador | [25-regresion_simple.md](25-regresion_simple.md) | Parte VI; diversificación de ramas; residuos junto a la recta movible (2026-11-25) |
| 26. Regresión lineal múltiple | Borrador | [26-regresion_multiple.md](26-regresion_multiple.md) | Parte VI; la regresión como proyección, sección visible con figura (2026-12-01) |
| 27. Supuestos, diagnóstico y medidas remediales | Borrador | [27-diagnostico_regresion.md](27-diagnostico_regresion.md) | Parte VI; diversificación de ramas; residuos al capítulo 25 (2026-11-25); lectura porcentual del logaritmo y más medidas remediales (2026-12-01) |
| 28. Principios del diseño experimental y ANOVA de un factor | Borrador | [28-anova_un_factor.md](28-anova_un_factor.md) | Parte VII; diversificación de ramas; ampliación |
| 29. Comparaciones múltiples y diseño en bloques | Borrador | [29-comparaciones_bloques.md](29-comparaciones_bloques.md) | Parte VII; diversificación de ramas; ampliación |
| 30. Diseños factoriales | Borrador | [30-factoriales.md](30-factoriales.md) | Parte VII; diversificación de ramas; ampliación |
| Apéndices A, B y C (tablas, funciones de R, glosario) | Borrador | [apendices.md](apendices.md) | Apéndices |
| 18. Estimación puntual | Borrador (ampliado 2026-11-30) | [18-estimacion_puntual.md](18-estimacion_puntual.md) | Parte V |
| 19. Intervalos de confianza, de predicción y de tolerancia | Borrador (ampliado 2026-11-30) | [19-intervalos.md](19-intervalos.md) | Parte V; diversificación de ramas |
| 20. Pruebas de hipótesis: fundamentos | Borrador (ampliado 2026-11-30) | [20-pruebas_fundamentos.md](20-pruebas_fundamentos.md) | Parte V |
| 21. Pruebas para una población | Borrador (ampliado 2026-11-30) | [21-pruebas_una_poblacion.md](21-pruebas_una_poblacion.md) | Parte V; diversificación de ramas |
| 22. Pruebas para dos poblaciones | Borrador (ampliado 2026-11-30) | [22-pruebas_dos_poblaciones.md](22-pruebas_dos_poblaciones.md) | Parte V; diversificación de ramas |
| 23. Pruebas chi-cuadrado | Borrador (ampliado 2026-11-30) | [23-pruebas_chi_cuadrado.md](23-pruebas_chi_cuadrado.md) | Parte V; diversificación de ramas |
