# Presentaciones de clase

Presentaciones del curso, una por tema, hechas con Quarto (formato `revealjs`) y con la misma estética del libro (petróleo y ámbar). Se publican junto con el libro:

- Libro: <https://ems270900.github.io/Libro_Estad-stica/>
- Índice de clases: <https://ems270900.github.io/Libro_Estad-stica/clases/>
- Tema N: `https://ems270900.github.io/Libro_Estad-stica/clases/<carpeta del tema>/` (por ejemplo, `clases/06-prueba-hipotesis/`)

`clases/` es un proyecto de Quarto aparte del libro (tiene su propio `_quarto.yml`). El libro no lo compila y las presentaciones no tocan la configuración del libro.

## Temas

| Tema | Carpeta | Contenido |
|:--:|:--|:--|
| 1 | `01-introduccion/` | Introducción y conceptos básicos |
| 2 | `02-probabilidad-condicional/` | Probabilidad condicional y técnicas de conteo |
| 3 | `03-estadistica-descriptiva/` | Estadística descriptiva |
| 4 | `04-distribuciones-probabilidad/` | Distribuciones de probabilidad |
| 5 | `05-distribuciones-parametricas/` | Distribuciones paramétricas |
| 6 | `06-prueba-hipotesis/` | Prueba de hipótesis (estimación, intervalos y pruebas) |
| 7 | `07-regresion-lineal/` | Regresión lineal (correlación, recta, inferencia, múltiple y diagnóstico) |
| 8 | `08-diseno-experimentos/` | Diseño de experimentos (principios, ANOVA, comparaciones múltiples, bloques y factoriales) |

Las carpetas se nombran por tema, con el número adelante para que queden en orden. Las direcciones antiguas `semana-01/` a `semana-06/` solo tienen un `index.html` que redirige a la carpeta nueva y conserva la diapositiva (`#/...`); se publican como recursos en `_quarto.yml`.

## Convención

Cada tema vive en su carpeta y solo toca esa carpeta:

```
clases/
├── _quarto.yml            # formato común (no se edita desde un tema)
├── _plantilla_tema.qmd    # punto de partida de cada tema
├── index.qmd              # página índice con un enlace por tema
├── assets/                # tema de colores, barra de botones, logos (comunes)
│   ├── clases.scss
│   ├── barra-clase.html
│   ├── indice.css
│   └── img/               # logoeic.png, logoucr.png, favicon.png
├── _freeze/NN-tema/     # resultados congelados del código R de cada tema (van en git)
└── NN-tema/
    ├── index.qmd          # la presentación del tema (un solo archivo por tema)
    ├── img/               # imágenes propias del tema
    └── datos/             # CSV descargables del tema, si hay
```

Reglas:

- Un archivo `NN-tema/index.qmd` por tema, con todas sus clases. Cada clase empieza con un separador de nivel 1: `# N.k Título {#claseK .separador background-color="#0f5560"}`.
- Copiar `_plantilla_tema.qmd` y conservar sus tres primeras diapositivas: portada (`.portada-clase` con `data-capitulo` apuntando al capítulo principal del libro), índice de clases con `{#indice}` (la casita de la barra lleva ahí) y separadores.
- El formato no se repite en el `.qmd`: viene de `clases/_quarto.yml` (revealjs 1280 × 720, tema `assets/clases.scss`, barra de botones `assets/barra-clase.html`, código R oculto por defecto y gráficos en SVG).
- Rutas a lo común con `../assets/...`; bibliografía con `bibliography: ../../references.bib` y `csl: ../../assets/csl/apa.csl`. Si hace falta una referencia nueva, se agrega a `references.bib` en orden alfabético sin renombrar claves existentes.
- Enlaces al libro siempre absolutos: `https://ems270900.github.io/Libro_Estad-stica/<archivo>.html#<ancla>`, con los nombres de archivo de `_quarto.yml` del libro.
- Clases de estilo disponibles (en `assets/clases.scss`): `.idea` (idea central, ámbar), `.pregunta` (pregunta a la clase), `.formula` (recuadro de fórmula), `.nota` (fuente o aclaración en letra pequeña), `.tabla-compacta` (cuadros largos), `.fila-resultado` (fila destacada), `.explorador` y `.explorador-controles` (interactivos), `a.boton-datos` (descarga de CSV).
- Sin código de R en las diapositivas: ni bloques visibles, ni salidas de consola, ni diapositivas "en R", ni funciones de R en el texto o en los cuadros. El código queda en el libro; los gráficos y cuadros se generan con código oculto.
- Las columnas (`.columns`) llevan un espacio entre ellas definido en `assets/clases.scss`; no se quita.
- Interactivos en HTML y JS propios, sin bibliotecas externas. Todos los `id` llevan el prefijo del tema (`s1-`, `s2-`, …) para que no choquen.
- Gráficos: R con ggplot2 o base R; colores de la paleta (petróleo `#0f5560`, serie principal `#1b7f8c`, ámbar `#a26800`, naranja `#E69F00` como segunda serie). Bloques pesados con `#| cache: true`.
- Paquetes de R: solo los que ya usa el libro (lista en `.github/workflows/publicar.yml`). Si un tema necesita otro, avisar al hilo de publicación para agregarlo.
- No se editan `clases/_quarto.yml`, `clases/index.qmd`, `clases/assets/` ni nada fuera de `clases/NN-tema/` y `clases/_freeze/NN-tema/`. Un cambio común se pide al hilo de publicación.

## Compilar

```bash
export LANG=C.UTF-8 LC_ALL=C.UTF-8
cd clases
quarto render 01-introduccion/index.qmd   # un tema, queda en clases/_site/01-introduccion/
quarto render                         # índice y todos los temas
```

Después de compilar, incluir en el commit `clases/_freeze/NN-tema/`. `clases/_site/` no va en git.

## Publicación

El flujo `.github/workflows/publicar.yml` compila el libro y las presentaciones en cada cambio de `main` y publica todo en la rama `gh-pages` (GitHub Pages): el libro en la raíz y las presentaciones en `/clases/`.
