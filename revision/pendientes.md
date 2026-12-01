# Trabajo pendiente del libro

## Antes de empezar los capítulos

- Lista de referencias bibliográficas base (la entrega el autor).
- Contenido, nivel y lista de capítulos (la entrega el autor).
- Cambios futuros de estética que decida el autor. La portada usa `assets/img/portada.png`, elegida por el autor (propuesta E2, neón de inferencia, solo estadística). Se regenera con `node herramientas/portada.js E2 petroleo_ambar x.svg` y `node herramientas/portada_png.js x.svg assets/img/portada.png`.

## Parte I (R y RStudio)

- Capturas de pantalla de RStudio, CRAN y Posit: integradas en los capítulos 1, 3 y 5 (RStudio 2026.11.1, R 4.6.2), con la dirección de descarga vigente de RStudio. Si cambia la versión que se usa en el curso, conviene repetirlas.
- Revisión del autor de los capítulos 1 a 6, ampliados el 2026-11-25 (más contenido, cinco interactivos nuevos y ejemplos resueltos).
- Los interactivos usan HTML y JavaScript propios; conviene probarlos en el navegador del autor y en modo oscuro.

- Referencias agregadas en la segunda ampliación de la Parte I que no estaban en la lista base del autor: `mcgill1978variations`, `hintze1998violin`, `cleveland1984graphical`, `wickham2014tidy`, `wickham2011split`, `broman2018data`, `xie2016bookdown` y `zhu2024kableextra`, y en el ejemplo de pestañas del capítulo 5 (2026-12-01), `xie2020rmarkdowncookbook`. Confirmar si se mantienen.
- La Parte I usa conjuntos de datos que vienen con R (`airquality`, `faithful`, `mtcars` y otros), citados con `rcoreteam2025r`.

## Parte II (estadística descriptiva)

- Revisión del autor de los capítulos 7 a 9.
- Revisar la reorganización de gráficos del 2026-11-25: el capítulo 4 quedó con el código y la parte conceptual pasó a los capítulos 8 y 9 (límites inferior y superior de Tukey en lugar de vallas).
## Parte III (Probabilidad)

- Revisión del autor de los capítulos 10 a 12, ampliados el 2026-11-25 (secciones nuevas, cinco interactivos nuevos, cuatro ejemplos nuevos y errores frecuentes por capítulo).
- Referencias nuevas de la ampliación (Ang y Tang, 2007; Benjamin y Cornell, 1970; Chow et al., 1988; Feller, 1968; Friendly, 1994; Gigerenzer y Hoffrage, 1995): se citan por capítulo o sin página. Si el autor tiene los libros a mano, conviene precisar capítulo o página.
- Los datos de atrasos de obra, de varillas, de plantas de concreto y de ensayos en pilotes son hipotéticos. Si el autor tiene datos reales publicables (por ejemplo, de un informe de laboratorio con permiso), se pueden sustituir.
- `laneintroduction` y `watkinsintroduction` no tienen año de publicación en el PDF; salen como "s. f.". Confirmar si el autor prefiere otra edición fechada.

## Parte VI (Correlación y regresión)

- Revisión del autor de los capítulos 24 a 27. Se ampliaron el 2026-11-25 (secciones de intuición, errores comunes, valores $p$ y tamaño del efecto, cuatro ejemplos nuevos de otras ramas, cinco interactivos y unas veinte figuras nuevas).
- Referencias nuevas de la Parte VI por confirmar con el autor: akaike1974new, bland1986statistical, chow1988applied, duan1983smearing, fisher1915frequency, matejka2017same, pearson1897mathematical, robinson1950ecological, rodgers1988thirteen, simpson1951interpretation y wilk1968probability (todas con DOI verificado salvo el libro de Chow).
- Todos los datos son hipotéticos (`herramientas/datos_parte6.R`). Los datos de la tarea de regresión de la Semana 7 no se usaron, para que la tarea siga sirviendo en el curso. Si el autor tiene datos reales publicables de ensayos de concreto o de caudales, se pueden sustituir.
- Los capítulos 24 a 27 mencionan por su número otros capítulos (2, 9, 17, 19 a 21 y la Parte VII). Se escribieron en paralelo; conviene cambiar esas menciones por referencias cruzadas `@sec-` a medida que se unan las partes.
- Se agregó `@montgomery2012introduction` (Montgomery, Peck y Vining, *Introduction to Linear Regression Analysis*, 5.ª ed.) como referencia de las fórmulas de diagnóstico, aunque no estaba en la lista base del autor. Confirmar si se mantiene.
- `references.bib` tiene dos claves para Lane (`laneintroduction`, de la Parte III y usada en la VI, y `lanesfintroduction`, de la Parte II) y dos para Watkins (`watkinsintroduction` y `watkinssfintroduction`). No se renombran claves ya citadas; conviene que el autor elija una de cada par y se unifiquen en un PR aparte.
- Revisar la subsección nueva de Box-Cox del capítulo 27 y el párrafo del capítulo 29 (2026-11-25). Referencia nueva por confirmar: `yeo2000new`.
- Revisar el traslado de la intuición de los residuos del capítulo 27 al 25, junto a la recta movible (2026-11-25). Los residuos estandarizados y estudentizados se quedaron en el 27 porque dependen del apalancamiento.
- Paquetes nuevos en la Parte VI: car (solo `car::vif()`) y lmtest (`bptest()`, `dwtest()`). Ya están en las instrucciones de instalación de la introducción.

## Parte VII (diseño de experimentos)

- Revisión del autor de los capítulos 28 a 30.

## Parte IV (variables aleatorias y distribuciones)

- Revisión del autor de los capítulos 13 a 17.
- Todos los datos de la parte son hipotéticos (`herramientas/datos_parte4.R`). Si el autor tiene series reales publicables (llegadas de camiones, fallas de bombas, resistencias de una obra), se pueden sustituir sin cambiar el texto de los métodos.
- Las diapositivas de la semana 4 traían datos de huracanes atribuidos a la NOAA; no se usaron porque no se pudo verificar la fuente exacta.
- El capítulo 16 menciona la resistencia característica del concreto sin dar el criterio de un código; si el autor quiere, se agrega el criterio del código que use el curso, con su cita.
- Referencias nuevas de la Parte IV por confirmar con el autor: ang2007probability, benjamin1970probability, bortkiewicz1898gesetz, galton1889natural, gumbel1958statistics, weibull1951statistical, cfia2016codigo (Código Sísmico 2010, revisión 2014, segunda reimpresión de 2016) y cen2004eurocode (datos tomados de las ediciones originales; no se cotejaron páginas).
- Capítulo 21: que la elección de la prueba tenga una guía como la de las distribuciones (diagrama, cuadro, casos y cuestionario). Se pidió al hilo de la Parte V, que tiene abierto ese capítulo.
- Los esquemas de la Parte IV usan `R/diagramas_red.R` (red de cajas con coordenadas). Si `dg_decision()` de `R/diagramas.R` cubre los mismos casos, se pueden unificar.

## Apéndices

- Apéndices B y C: revisados contra las partes I a VII el 2026-11-25. Si un capítulo agrega funciones o términos, se suman ahí.
- Notación de las tablas: $z_\alpha$, $t_{\alpha,\nu}$, $\chi^2_{\alpha,\nu}$ y $F_{\alpha,\nu_1,\nu_2}$ dejan un área $\alpha$ a la derecha. Los capítulos 16 a 23 deben usar la misma convención.
- Revisión del autor de los tres apéndices.

## Parte V (inferencia estadística)

- El paquete `tolerance` (capítulo 19) debe estar instalado en el entorno donde se compila.
- Los ejemplos con datos se escribieron con datos hipotéticos. Si el autor tiene datos reales publicables (tesis, informes), se pueden sustituir.
- En el material de la Semana 6 hay dos errores que no pasaron al libro: el estadístico de las varillas (−3.2747 en lugar de −3.452) y la conclusión del ejemplo del pH.
- Revisión del autor de los capítulos 18 a 23.

## Prefacio, introducción y palabras finales

- Revisión del autor de los tres textos. El prefacio y las palabras finales van en primera persona, como en el libro de hidrología.
- Se quitaron los agradecimientos por pedido del autor (2026-11-25). La firma (Cartago, Costa Rica) queda al final del prefacio.
- El prefacio dice que el texto nació del material de un curso de la Escuela de Ingeniería Civil de la UCR, sin nombrar el código del curso. Confirmar la redacción.
- La introducción menciona R 4.6 y RStudio 2026.11 (versiones de las capturas). Actualizar si se repiten las capturas.
- Ya se agregaron car, lmtest y tolerance a las instrucciones de instalación de la introducción.

## Decisiones del autor

- El libro no lleva epígrafes (2026-11-25). Se quitaron de todos los capítulos y de la plantilla.

- Publicación en la web: no se publica sin su permiso.
- Formato de salida: solo HTML por ahora.
- Título: Probabilidad e Inferencia Estadística Aplicada a la Ingeniería Civil. Subtítulo: Fundamentos, métodos y aplicaciones con R. Institución: Escuela de Ingeniería Civil, UCR (2026-11-24).
- "Material Eduardo": solo como referencia de consulta; no entra en el libro.

## Estética (2026-11-25)

- Los gráficos de R y los interactivos de los capítulos conservan sus colores propios (azul #1C6BA0 y naranja #E69F00); solo cambió la interfaz.

## Diversificación de ejemplos entre ramas (2026-11-25)

- Inventario y plan en `revision/inventario_ramas.md`. Parte VII lista (prueba de jarras en los capítulos 28 y 29). Parte VI lista (Greenshields en los capítulos 24, 25 y 27; el ejercicio 10 del capítulo 25 conserva las diez mezclas a/c con los datos escritos). Parte V lista (DBO, tránsito, compactación y medidores en el 19; coliformes en el 21; plantas de tratamiento y obras en el 22; deslizamientos en el 23). Partes III y IV listas (alcantarillado en el 11, tormentas en el 12, pozos de monitoreo en el 14, presión en una red en el 16). El capítulo 9 conserva los doce cilindros como conjunto guía, porque todo el capítulo y su interactivo dependen de ellos; la Parte II ya agregó ejemplos de otras ramas. Parte I lista: humedad de una arcilla y ángulo de fricción de un relleno en el capítulo 6. El capítulo 2 conserva el vector `resistencia` como objeto guía de todo el capítulo y de su interactivo. Diversificación terminada.
- La prueba de jarras usa dosis "recomendadas por el proveedor" sin dar valores en mg/L; si el autor quiere dosis típicas, hay que citarlas de un manual de potabilización.
- Ampliación de los capítulos 28 a 30 (2026-11-25): revisión del autor; probar los ocho interactivos nuevos en su navegador y en modo oscuro.
- Las secciones de Montgomery (2017) que se citan no se pudieron cotejar con el libro (no está en las carpetas del autor). Si lo tiene, conviene confirmarlas.
- Referencias nuevas: Box, Hunter y Hunter (2005), Lenth (1989), Welch (1951), Holm (1979) y Friedman (1937), con DOI verificado salvo Box (libro) y Holm (sin DOI, JSTOR).

## Ampliación de la Parte II (2026-11-25)

- Resuelto (2026-11-25): el percentil 85 se cita con el MUTCD 2009, sección 2B.13, y la amenaza sísmica del capítulo 7 con el Código Sísmico de Costa Rica 2010 (revisión 2014) y ASCE/SEI 7-22, como pidió el autor (normas reconocidas).
- Capítulo 9: la cita del ACI 214R-11 se usa solo para decir que la desviación estándar y el CV juzgan la uniformidad del concreto; si el autor quiere los valores de las clases de control, hay que copiarlos de la guía.

## Diagramas (2026-11-25)

- Todos los diagramas (árboles, flujos, Venn y esquemas) usan `R/diagramas.R`: SVG dentro de la página, petróleo y ámbar, con modo oscuro. Los diagramas nuevos de cualquier capítulo deben usar esas funciones (`dg_jerarquia`, `dg_decision`, `dg_flujo`, `dg_arbol`, `dg_arbol_prob`, `dg_venn`, `dg_venn3`, `dg_particion`, `dg_sistemas`, `dg_pascal`, `dg_espacios`, `dg_poblacion_muestra`, `dg_matriz`, `dg_dianas`, `dg_paneles`, `dg_flujograma` para flujos con rombos de decisión y lazos de regreso; `dg_red` de `R/diagramas_red.R` para redes con coordenadas propias) para mantener el estilo común. Los diagramas SVG propios de la Parte I (`svg.diagrama`) ya siguen la misma paleta y se conservan.

## Ampliación de la Parte V con la presentación de la semana 6 (2026-11-30)

- Capítulo 21: revisar las secciones nuevas de zonas de rechazo y hoja de solución, el interactivo de zonas y los cuatro ejemplos nuevos (todos con datos hipotéticos; el límite de SST del efluente es hipotético, no de un reglamento).
- `R/zonas_rechazo.R` (`graf_zona()`, `graf_zona_binom()`) se usa en los capítulos 20 a 23 y queda disponible para las presentaciones de `clases/`.
- Capítulos 18, 19, 20, 22 y 23: revisar las secciones y ejemplos agregados el 2026-11-30 (estimación a mano, error de estimación, procedimiento del intervalo y lectura de tablas, ancho del intervalo, vocabulario de una prueba, báscula de camiones, Welch de las rutas, zona de rechazo de la chi-cuadrado). Todos los datos nuevos son hipotéticos.

## Ampliación de la Parte V (2026-11-25)

- Capítulo 23: el ejemplo de velocidades en una ruta rural usa datos hipotéticos generados con semilla; si el autor tiene mediciones reales anonimizadas, se pueden sustituir.
- Capítulo 20: la escala de lectura del valor p sigue a Wasserman (2004); el autor puede preferir otra redacción.

## Todo el libro

- Las figuras interactivas ya no se anuncian como interactivas (2026-11-25): se quitaron los títulos "Interactivo: …" y el texto las llama figuras. Revisar que ningún título nuevo vuelva a anunciarlas (regla agregada en `GUIA_ESTILO.md`, sección 9).

## Teorema del límite central (2026-11-30)

- Se unificó la explicación en el capítulo 17 (`@sec-muestreo-tlc`). Falta compilar los capítulos 16 a 19 en la nube para refrescar `_freeze/` (el cambio es solo de texto y de orden; no cambió el código de R).

## Observaciones de la revisión del autor (2026-11-30)

- Palabras finales: la frase "un concreto que a ratos falla" se reemplazó por dos lotes con la misma media de 30 MPa y distinta dispersión, donde el de mayor dispersión deja más cilindros bajo la resistencia especificada (@aci2011guide). Se corrigió el mismo error en el capítulo 12 (errores frecuentes, punto 3). Cambio solo de texto; se compila con el libro completo.
- Por pedido del autor (2026-11-30), la frase de las palabras finales se hizo general de la ingeniería civil (río irregular y carretera con tránsito concentrado, mismo promedio y distinta variabilidad), sin cita normativa.

## Publicación web y presentaciones de clase

- El libro y las presentaciones se publican solos con `.github/workflows/publicar.yml` en cada cambio de `main` (rama `gh-pages`). Libro: https://ems270900.github.io/Libro_Estad-stica/ ; clases: https://ems270900.github.io/Libro_Estad-stica/clases/
- Si la página no aparece después de la primera publicación, en el repositorio: Settings → Pages → Source "Deploy from a branch", rama `gh-pages`, carpeta `/ (root)`.
- Los capítulos que cambien sin actualizar `_freeze/` se vuelven a ejecutar en GitHub Actions; si un capítulo nuevo usa un paquete que no está en la lista del flujo, hay que agregarlo ahí.
- Presentaciones de los temas 1 a 8, una por carpeta `clases/NN-tema/` (nombrada por tema desde el 2026-12-01; las direcciones `semana-0N/` redirigen), convención en `clases/README.md`.
- Tema 4 (`clases/04-distribuciones-probabilidad/`, 2026-11-30): revisión del autor. Todos los datos de ejemplo son hipotéticos (personas por vivienda, tiempos de reparación, accidentes, estratos, socavación, semáforo); no se usaron datos de estudiantes. Los enlaces al libro y a cada diapositiva funcionan cuando se publique `main`.
- Tema 1 (`clases/01-introduccion/`, 2026-11-30): revisión del autor. La serie de lluvia máxima diaria (1956-2020) es la del capítulo 7, anonimizada; los atrasos de obra, el mantenimiento vial, el agua de pozo, las cunetas y los tiempos de viaje en bus son hipotéticos. No se usaron datos de estudiantes. El cuadro de P100 y Q100 por modelo es un cálculo del autor sin publicar (confirmado el 2026-11-30) y se muestra como gráfico de barras con P100, Q100 y Ce (coeficiente de escorrentía, confirmado por el autor el 2026-12-01; se muestra como fracción, 0.59 en lugar de 59). La cita atribuida a "Morris Wilks" no aparece en Wilks (2019, 4.ª ed.); se usa en su lugar la frase verificada de la p. 3. La figura de Venn de la precipitación está redibujada con base en Wilks (2019, fig. 2.2); se agregó `wilks2019statistical` a `references.bib` (`wilks2011statistical`, la 3.ª edición, queda sin citar).
- Tema 6 (`clases/06-prueba-hipotesis/`, 2026-11-30): revisión del autor. Corrige los errores de la presentación original (estadístico de las varillas, zona de rechazo como unión de colas, "dentro/fuera" al revés, "aceptar H0", convención de χ², grados de libertad de Welch) y amplía la lógica de las pruebas: tipos de prueba, zonas de rechazo con `R/zonas_rechazo.R`, procedimiento en seis pasos y ejemplos resueltos con gráfica. Se quitaron el ejemplo de la nota histórica del curso y los de banco, pH, vigas y latas; todos los datos son hipotéticos o del libro. Los números de sección citados corresponden a los capítulos 18 a 22 de `main` al 2026-11-30; si se renumeran, hay que actualizarlos.
- Tema 7 (`clases/07-regresion-lineal/`, 2026-12-01): revisión del autor. Basado en la presentación de la Semana 7 y en los capítulos 24 a 27. Un solo ejemplo conductor (velocidad y densidad de un tramo, modelo de Greenshields, datos hipotéticos de `datos/greenshields_tramo_hipotetico.csv`), el relleno sobre arcilla para la regresión múltiple y las cuencas para la transformación logarítmica, todos hipotéticos y del libro. Se omitió el ejemplo de concreto (agua/cemento) de la presentación original. Dos interactivos propios (correlación de una muestra y ajuste de una recta a ojo con su SSE). Los números de sección enlazados son los de `main` al 2026-12-01.
- Tema 8 (`clases/08-diseno-experimentos/`, 2026-12-01): revisión del autor. Basado en la presentación de la Semana 8 y en los capítulos 28 a 30. Ejemplo conductor: la prueba de jarras con cuatro coagulantes (un factor y bloques con cinco muestras de agua), la adherencia de pinturas en placas de un puente (factorial 2 × 3) y la película de asfalto (2²), todos hipotéticos y del libro. Cuatro interactivos propios (aleatorización contra deriva del equipo, error familiar, entre contra dentro de los grupos e interacción). El ejemplo de control de calidad de la presentación quedó como una diapositiva y un párrafo del capítulo 30.
- Presentaciones (2026-12-01): por pedido del autor se quitó todo el código de R de los ocho temas (22 diapositivas "en R", bloques de código en ejemplos y funciones de R en texto y cuadros) y se agregó un espacio entre columnas en el estilo común. Revisión del autor.
- Tema 2 (`clases/02-probabilidad-condicional/`, 2026-11-30): revisión del autor. Todos los datos de ejemplo son hipotéticos (varillas, vigas, canteras, talud, desbordamiento, pilotes y los de conteo); no se usaron datos de estudiantes. Se agregó `barhillel1980base` a `references.bib`. Observación para el capítulo 12: el segundo ensayo del ejemplo de los pilotes da 0.8695 sin redondeos intermedios, así que el valor redondeado es 0.869 y no 0.870; la presentación usa 0.869.

## Menos ejemplos de concreto (2026-11-30)

- A pedido del autor se cambiaron siete ejemplos y seis ejercicios de concreto a otras ramas (capítulos 6, 9, 10, 11, 13, 14, 17, 18 y 23), sin cambiar los números. El detalle está en la bitácora de cada capítulo. Siguen con concreto, por ser hilos de datos de varios capítulos, los ensayos del proyecto Edificio (Parte I), los doce cilindros (caps. 7 y 9), los 60 cilindros (cap. 16), el lote de 25 cilindros (caps. 18 a 21), el aditivo (cap. 22) y los 48 cilindros (caps. 24, 26 y 27). `_freeze/` de esos capítulos se refrescó al preparar la publicación web.
