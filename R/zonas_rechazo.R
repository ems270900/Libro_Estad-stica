# Gráficos de zonas de rechazo para las pruebas de hipótesis (capítulos 20 a 23).
#
# graf_zona()       curva z, t, chi-cuadrado o F con la zona de rechazo, los valores
#                   críticos y, si se da, el estadístico observado.
# graf_zona_binom() lo mismo para la prueba binomial exacta, con barras.
#
# Convención del libro: los valores críticos se nombran por el área a la DERECHA
# (z_alfa, t_alfa,nu, chi2_alfa,nu), como en el apéndice A. En R se calculan con q...().

library(ggplot2)

.zr_col <- list(
  curva = "#1C6BA0",      # curva de la distribución
  rechazo = "#E69F00",    # zona de rechazo (ámbar)
  acepta = "#1b7f8c",     # zona de no rechazo (petróleo claro)
  obs = "#B3541E",        # estadístico observado
  texto = "#333333"
)

# Densidad, cuantil y nombre del estadístico según la distribución
.zr_funciones <- function(dist, gl, gl2) {
  switch(dist,
    z = list(d = function(x) dnorm(x), q = function(p) qnorm(p), p = function(x) pnorm(x), nombre = "z"),
    t = list(d = function(x) dt(x, gl), q = function(p) qt(p, gl), p = function(x) pt(x, gl), nombre = "t"),
    chi2 = list(d = function(x) dchisq(x, gl), q = function(p) qchisq(p, gl), p = function(x) pchisq(x, gl), nombre = "χ²"),
    f = list(d = function(x) df(x, gl, gl2), q = function(p) qf(p, gl, gl2), p = function(x) pf(x, gl, gl2), nombre = "F"),
    stop("dist debe ser 'z', 't', 'chi2' o 'f'")
  )
}

# Formato de números con signo menos tipográfico
.zr_num <- function(x, dec = 3) {
  s <- formatC(x, format = "f", digits = dec)
  sub("^-", "−", s)
}

graf_zona <- function(dist = "z", alternativa = "bilateral", alfa = 0.05, gl = NULL, gl2 = NULL,
                      obs = NULL, mostrar_p = TRUE, rotulos = TRUE, tam = 3.6, base = 13,
                      rango = NULL, eje_x = NULL) {
  alternativa <- match.arg(alternativa, c("bilateral", "izquierda", "derecha"))
  fn <- .zr_funciones(dist, gl, gl2)
  simetrica <- dist %in% c("z", "t")

  # 1) Valores críticos (cuantiles con el área indicada a la izquierda)
  criticos <- switch(alternativa,
    bilateral = fn$q(c(alfa / 2, 1 - alfa / 2)),
    izquierda = fn$q(alfa),
    derecha = fn$q(1 - alfa))

  # 2) Rango del eje
  if (is.null(rango)) {
    if (simetrica) rango <- c(-4, 4) else rango <- c(0, fn$q(0.999))
    if (!is.null(obs)) rango <- range(c(rango, obs + c(-0.6, 0.6) * diff(rango) / 8))
    if (!simetrica) rango[1] <- max(rango[1], 0)
  }
  x <- seq(rango[1], rango[2], length.out = 801)
  curva <- data.frame(x = x, d = fn$d(x))
  curva$d[!is.finite(curva$d)] <- NA
  ymax <- max(curva$d, na.rm = TRUE)
  if (!simetrica && dist == "chi2" && !is.null(gl) && gl <= 2) ymax <- min(ymax, 0.6)

  # 3) Zonas
  en_rechazo <- switch(alternativa,
    bilateral = x <= criticos[1] | x >= criticos[2],
    izquierda = x <= criticos,
    derecha = x >= criticos)
  curva$zona <- ifelse(en_rechazo, "rechazo", "acepta")
  # Grupos contiguos para que geom_area no una las dos colas
  curva$grupo <- cumsum(c(1, diff(as.integer(en_rechazo)) != 0))

  g <- ggplot(curva, aes(x, d)) +
    geom_area(aes(fill = zona, group = grupo), na.rm = TRUE, show.legend = FALSE) +
    scale_fill_manual(values = c(rechazo = "#F0BE5A", acepta = "#D3E8EB")) +
    geom_line(colour = .zr_col$curva, linewidth = 1, na.rm = TRUE) +
    geom_vline(xintercept = criticos, linetype = "dashed", colour = "grey35")

  # 4) Rótulos de las zonas, puestos por encima de la curva para que no la tapen
  alto_en <- function(x0, ancho) {
    xx <- seq(x0 - ancho, x0 + ancho, length.out = 50)
    max(fn$d(pmax(xx, rango[1] + 1e-6)), na.rm = TRUE)
  }
  ancho_txt <- diff(rango) * 0.09
  if (rotulos) {
    a_rot <- if (alternativa == "bilateral") paste0("α/2 = ", alfa / 2) else paste0("α = ", alfa)
    pos_rech <- switch(alternativa,
      bilateral = c((rango[1] + criticos[1]) / 2, (criticos[2] + rango[2]) / 2),
      izquierda = (rango[1] + criticos) / 2,
      derecha = (criticos + rango[2]) / 2)
    # Si la cola es angosta (cola izquierda de la chi-cuadrado), el rótulo no cabe
    # sobre ella: se pone arriba, en la esquina, con una línea que señala la cola.
    ancho_cola <- switch(alternativa,
      bilateral = c(criticos[1] - rango[1], rango[2] - criticos[2]),
      izquierda = criticos - rango[1],
      derecha = rango[2] - criticos)
    angosta <- ancho_cola < 2 * ancho_txt
    y_rech <- sapply(pos_rech, function(p) min(alto_en(p, ancho_txt) + 0.20 * ymax, 0.80 * ymax))
    x_rot <- pos_rech
    hj <- rep(0.5, length(pos_rech))
    izq <- angosta & pos_rech < mean(rango); der <- angosta & pos_rech >= mean(rango)
    x_rot[izq] <- rango[1]; hj[izq] <- 0
    x_rot[der] <- rango[2]; hj[der] <- 1
    # Si la curva sube mucho junto a la cola (como la F), el rótulo va por encima de todo
    alto_esquina <- sapply(x_rot, function(x0) {
      xx <- if (x0 <= rango[1]) seq(rango[1], rango[1] + 2.4 * ancho_txt, length.out = 60)
            else seq(rango[2] - 2.4 * ancho_txt, rango[2], length.out = 60)
      max(fn$d(pmax(xx, rango[1] + 1e-6)), na.rm = TRUE)
    })
    y_rech[angosta] <- ifelse(alto_esquina[angosta] > 0.70 * ymax, 1.18 * ymax, 0.88 * ymax)
    if (any(angosta)) {
      g <- g + annotate("segment", x = x_rot[angosta] + ifelse(izq[angosta], 0.6, -0.6) * ancho_txt, xend = pos_rech[angosta],
                        y = y_rech[angosta] - 0.12 * ymax, yend = fn$d(pos_rech[angosta]) + 0.02 * ymax,
                        colour = "#7f5200", linewidth = 0.4,
                        arrow = grid::arrow(length = grid::unit(0.15, "cm")))
    }
    # El rótulo de no rechazo va en la mediana de la distribución, que siempre cae
    # fuera de la zona de rechazo cuando alfa < 0.5
    centro <- if (simetrica) 0 else fn$q(0.5)
    g <- g +
      annotate("label", x = x_rot, y = y_rech, label = paste0("Zona de\nrechazo\n", a_rot), hjust = hj,
               size = tam * 0.92, lineheight = 0.9, fill = "white", label.size = 0,
               colour = "#7f5200") +
      annotate("label", x = centro, y = 0.30 * fn$d(centro), label = "No se\nrechaza H₀",
               size = tam * 0.92, lineheight = 0.9, fill = "white", label.size = 0, alpha = 0.85,
               colour = "#0f5560")
  }

  # 5) Valores críticos bajo el eje
  g <- g + annotate("text", x = criticos, y = -0.11 * ymax, label = .zr_num(criticos),
                    size = tam, colour = "grey20", fontface = "bold")

  # 6) Estadístico observado
  if (!is.null(obs)) {
    p <- switch(alternativa,
      bilateral = if (simetrica) 2 * (1 - fn$p(abs(obs))) else 2 * min(fn$p(obs), 1 - fn$p(obs)),
      izquierda = fn$p(obs),
      derecha = 1 - fn$p(obs))
    rot <- paste0(fn$nombre, " = ", .zr_num(obs, 3))
    if (mostrar_p) rot <- paste0(rot, "\nvalor p ", if (p < 0.001) "< 0.001" else paste("=", .zr_num(p, 3)))
    lado <- if (obs > mean(rango)) 1.05 else -0.05
    g <- g +
      geom_segment(x = obs, xend = obs, y = 0, yend = 1.02 * ymax, colour = .zr_col$obs, linewidth = 1.1) +
      annotate("point", x = obs, y = 0, colour = .zr_col$obs, size = 2.4) +
      annotate("label", x = obs, y = 1.08 * ymax, label = rot, size = tam, hjust = lado,
               fill = "white", label.size = 0, colour = .zr_col$obs, lineheight = 0.9, fontface = "bold")
  }

  g +
    scale_y_continuous(expand = expansion(mult = c(0.16, 0.26)),
                       breaks = function(l) { b <- pretty(c(0, l[2])); b[b >= 0 & b <= l[2]] }) +
    coord_cartesian(xlim = rango, clip = "off") +
    labs(x = if (is.null(eje_x)) paste("Estadístico", fn$nombre) else eje_x, y = "Densidad") +
    theme_minimal(base_size = base) +
    theme(panel.grid.minor = element_blank())
}

# Prueba binomial exacta: barras de la distribución bajo H0. La zona de rechazo es el
# conjunto de valores de k cuya cola tiene probabilidad <= alfa; por ser discreta, el
# nivel real queda por debajo de alfa.
graf_zona_binom <- function(n, p0, alternativa = "derecha", alfa = 0.05, obs = NULL, tam = 3.6, base = 13) {
  alternativa <- match.arg(alternativa, c("derecha", "izquierda"))
  k <- 0:n
  pr <- dbinom(k, n, p0)
  if (alternativa == "derecha") {
    cola <- 1 - pbinom(k - 1, n, p0)          # P(X >= k)
    rechazo <- cola <= alfa
  } else {
    cola <- pbinom(k, n, p0)                   # P(X <= k)
    rechazo <- cola <= alfa
  }
  alfa_real <- sum(pr[rechazo])
  datos <- data.frame(k = k, pr = pr, zona = ifelse(rechazo, "rechazo", "acepta"))
  g <- ggplot(datos, aes(k, pr, fill = zona)) +
    geom_col(width = 0.8, colour = "white", show.legend = FALSE) +
    scale_fill_manual(values = c(rechazo = "#F0BE5A", acepta = "#9CCAD1")) +
    scale_x_continuous(breaks = k) +
    annotate("label", x = if (alternativa == "derecha") n - 0.25 * n else 0.25 * n,
             y = 0.85 * max(pr), size = tam, fill = "white", label.size = 0, colour = "#7f5200",
             label = paste0("Zona de rechazo: k ", if (alternativa == "derecha") "≥ " else "≤ ",
                            if (alternativa == "derecha") min(k[rechazo]) else max(k[rechazo]),
                            "\nnivel real = ", .zr_num(alfa_real, 4)))
  if (!is.null(obs)) {
    g <- g + geom_col(data = datos[datos$k == obs, ], fill = NA, colour = .zr_col$obs, linewidth = 1.4, width = 0.8) +
      annotate("text", x = obs, y = pr[k == obs] + 0.06 * max(pr), label = paste0("x = ", obs),
               colour = .zr_col$obs, fontface = "bold", size = tam)
  }
  g + labs(x = "Número de éxitos k", y = "P(X = k) si H₀ es cierta") +
    theme_minimal(base_size = base) +
    theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank())
}
