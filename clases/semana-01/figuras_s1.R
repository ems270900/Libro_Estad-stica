# =============================================================================
# figuras_s1.R
# Diagramas propios del Tema 1 (SVG). Usan el estilo común del libro
# (R/diagramas.R): petróleo y ámbar, texto dentro de las cajas.
# Uso: source("../../R/diagramas.R"); source("figuras_s1.R")
# =============================================================================

# Caja simple con varias líneas de texto centradas
.s1_caja <- function(cx, cy, w, h, lineas, tam, clase = "c1", clase_txt = "t1") {
  s <- paste0('<rect x="', .dg_f(cx - w / 2), '" y="', .dg_f(cy - h / 2), '" width="', w, '" height="', h,
              '" rx="10" class="', clase, '" stroke-width="1.6" filter="SOMBRA"/>')
  paso <- tam * 1.25; y0 <- cy - (length(lineas) - 1) * paso / 2
  for (i in seq_along(lineas)) s <- c(s, .dg_texto(cx, y0 + (i - 1) * paso, lineas[i], clase_txt, tam))
  s
}
.s1_flecha <- function(d) paste0('<path class="ln" d="', d, '" marker-end="FLECHA"/>')

# Método de la ingeniería: misma disposición que el esquema del curso
# (fila de arriba 1 a 4 con el recuadro discontinuo en 2 a 4; ida y vuelta entre 3 y 4;
# de 3 baja a 5, que queda debajo de 4; luego 6 y 7 a la derecha).
s1_metodo <- function(tam = 26) {
  w <- 240; h <- 116; ancho <- 1650; alto <- 352
  x <- c(140, 425, 710, 995, 995, 1265, 1515); y1 <- 98; y2 <- 266
  y <- c(y1, y1, y1, y1, y2, y2, y2)
  txt <- list(c("Desarrollar", "una descripción", "clara"), c("Identificar", "los factores", "importantes"),
              c("Proponer o", "refinar", "el modelo"), c("Realizar", "experimentos"),
              c("Manipular", "el modelo"), c("Confirmar", "la solución"), c("Conclusiones y", "recomendaciones"))
  s <- paste0('<rect class="gr" x="', x[2] - w / 2 - 16, '" y="', y1 - h / 2 - 18, '" width="', x[4] - x[2] + w + 32,
              '" height="', h + 36, '" rx="14"/>')
  s <- c(s, .s1_flecha(paste0("M", x[1] + w / 2 + 3, ",", y1, "H", x[2] - w / 2 - 6)),
         .s1_flecha(paste0("M", x[2] + w / 2 + 3, ",", y1, "H", x[3] - w / 2 - 6)),
         .s1_flecha(paste0("M", x[3] + w / 2 + 3, ",", y1 + 18, "H", x[4] - w / 2 - 6)),
         .s1_flecha(paste0("M", x[4] - w / 2 - 3, ",", y1 - 18, "H", x[3] + w / 2 + 6)),
         .s1_flecha(paste0("M", x[3] + 60, ",", y1 + h / 2 + 3, "L", x[5] - w / 2 - 6, ",", y2 - 20)),
         .s1_flecha(paste0("M", x[5] + w / 2 + 3, ",", y2, "H", x[6] - w / 2 - 6)),
         .s1_flecha(paste0("M", x[6] + w / 2 + 3, ",", y2, "H", x[7] - w / 2 - 6)))
  w7 <- c(rep(w, 6), 250)
  for (i in 1:7) s <- c(s, .s1_caja(x[i], y[i], w7[i], h, txt[[i]], tam, if (i %in% 2:4) "c3" else "c1"))
  .dg_svg(ancho, alto, s, "Pasos del método de la ingeniería")
}

# Diagrama de Venn de los tipos de precipitación de un día (dos formas de dibujarlo)
s1_venn_precipitacion <- function(tam = 23) {
  ancho <- 1120; alto <- 400
  s <- character()
  # (a) círculos
  s <- c(s, .dg_texto(270, 22, "S", "tm", tam + 4), .dg_rect(20, 44, 500, 320, "vs", rx = 8, sombra = FALSE))
  s <- c(s, '<defs><clipPath id="s1pliq"><circle cx="370" cy="160" r="82"/></clipPath></defs>',
         '<circle cx="370" cy="270" r="82" class="vz" fill-opacity="0.55" clip-path="url(#s1pliq)"/>',
         '<circle cx="150" cy="204" r="92" class="vc"/>', '<circle cx="370" cy="160" r="82" class="vc"/>',
         '<circle cx="370" cy="270" r="82" class="vc"/>',
         .dg_texto(150, 192, "No hay", "t1", tam), .dg_texto(150, 216, "precipitación", "t1", tam),
         .dg_texto(370, 128, "Líquida", "t1", tam), .dg_texto(370, 306, "Congelada", "t1", tam),
         .dg_texto(370, 215, "ambas", "t1", tam - 3),
         .dg_texto(30, 384, "(a)", "t2", tam, "start"))
  # (b) rectángulos
  x0 <- 600; s <- c(s, .dg_texto(x0 + 250, 22, "S", "tm", tam + 4), .dg_rect(x0, 44, 500, 320, "vs", rx = 8, sombra = FALSE),
                    paste0('<rect x="', x0 + 190, '" y="158" width="310" height="92" class="vz" fill-opacity="0.55"/>'),
                    paste0('<path class="vc" d="M', x0 + 190, ',44V364M', x0 + 190, ',158H', x0 + 500, 'M', x0 + 190, ',250H', x0 + 500, '"/>'),
                    .dg_texto(x0 + 95, 192, "No hay", "t1", tam), .dg_texto(x0 + 95, 216, "precipitación", "t1", tam),
                    .dg_texto(x0 + 345, 101, "Líquida", "t1", tam), .dg_texto(x0 + 345, 192, "Líquida y", "t1", tam),
                    .dg_texto(x0 + 345, 216, "congelada", "t1", tam), .dg_texto(x0 + 345, 307, "Congelada", "t1", tam),
                    .dg_texto(x0 + 10, 384, "(b)", "t2", tam, "start"))
  .dg_svg(ancho, alto, s, "Diagrama de Venn de la precipitación de un día")
}

# Dos eventos mutuamente excluyentes (círculos separados)
s1_excluyentes <- function(tam = 22) {
  ancho <- 520; alto <- 300
  s <- c(.dg_rect(14, 14, ancho - 28, alto - 28, "vs", rx = 8, sombra = FALSE),
         '<circle cx="160" cy="140" r="82" class="v1"/>', '<circle cx="360" cy="140" r="82" class="v2"/>',
         .dg_texto(90, 52, "A", "tm", tam + 4), .dg_texto(430, 52, "B", "tm", tam + 4),
         .dg_texto(ancho - 38, alto - 36, "S", "tm", tam + 2),
         .dg_texto(260, 262, "A ∩ B = ∅", "tm", tam))
  .dg_svg(ancho, alto, s, "Dos eventos mutuamente excluyentes")
}

# A contenido en B: B se parte en A y en la parte de B que queda fuera de A
s1_inclusion <- function(tam = 21) {
  ancho <- 520; alto <- 300
  s <- c(.dg_rect(14, 14, ancho - 28, alto - 28, "vs", rx = 8, sombra = FALSE),
         '<ellipse cx="260" cy="152" rx="190" ry="115" class="v2"/>',
         '<circle cx="200" cy="152" r="70" class="v1"/>',
         .dg_texto(200, 152, "A", "tm", tam + 6), .dg_texto(372, 120, "B", "tm", tam + 6),
         .dg_texto(360, 172, "Aᶜ ∩ B", "tm", tam - 1),
         .dg_texto(ancho - 38, alto - 34, "S", "tm", tam + 2))
  .dg_svg(ancho, alto, s, "Evento A contenido en el evento B")
}

# Unión de tres eventos partida en tres piezas que no se traslapan
s1_tres_piezas <- function(tam = 19) {
  ancho <- 560; alto <- 430; r <- 100
  ca <- c(210, 160); cb <- c(350, 160); cc <- c(280, 280)
  circ <- function(p, extra = "") paste0('<circle cx="', p[1], '" cy="', p[2], '" r="', r, '"', extra, '/>')
  s <- c(.dg_rect(14, 14, ancho - 28, alto - 28, "vs", rx = 8, sombra = FALSE),
         '<defs><mask id="s1m3b" maskUnits="userSpaceOnUse"><rect x="0" y="0" width="560" height="430" fill="#fff"/>',
         circ(ca, ' fill="#000"'), '</mask>',
         '<mask id="s1m3c" maskUnits="userSpaceOnUse"><rect x="0" y="0" width="560" height="430" fill="#fff"/>',
         circ(ca, ' fill="#000"'), circ(cb, ' fill="#000"'), '</mask></defs>',
         circ(ca, ' class="vz" fill-opacity="0.75"'),
         circ(cb, ' class="vz2" mask="url(#s1m3b)"'),
         circ(cc, ' fill="#e09a1a" fill-opacity="0.45" mask="url(#s1m3c)"'),
         circ(ca, ' class="vc"'), circ(cb, ' class="vc"'), circ(cc, ' class="vc"'),
         .dg_texto(110, 64, "A", "tm", tam + 6), .dg_texto(450, 64, "B", "tm", tam + 6), .dg_texto(280, 404, "C", "tm", tam + 6),
         .dg_texto(190, 150, "A", "tm", tam), .dg_texto(392, 150, "Aᶜ ∩ B", "tm", tam),
         .dg_texto(280, 330, "Aᶜ ∩ Bᶜ ∩ C", "tm", tam),
         .dg_texto(ancho - 38, alto - 34, "S", "tm", tam + 2))
  .dg_svg(ancho, alto, s, "Unión de tres eventos en tres piezas disjuntas")
}
