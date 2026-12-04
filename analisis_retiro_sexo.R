# =============================================================================
# Trabajo final de Inferencia Estadística (UNALM, 2026-II)
# Pregunta: ¿La proporción de alumnos que se retiran del ciclo difiere entre
#           mujeres y hombres? (pregrado UNALM, semestre 2026-I)
#
# Fuente: portal público SIGU UNALM, reportes.lamolina.edu.pe
#         (Población Académica > Alumnos matriculados), corte 06/12/2026.
#
# Cómo correrlo: abre la carpeta del repositorio en RStudio (retiro-sexo-univ.Rproj)
#   o fija el directorio de trabajo en ella, y ejecuta
#   source("analisis_retiro_sexo.R")
# Paquetes: ggplot2, pwr, jsonlite, writexl
# =============================================================================

suppressPackageStartupMessages({
  library(ggplot2)
  library(pwr)
  library(jsonlite)
  library(writexl)
})

set.seed(2026)                       # semilla para que todo sea reproducible
dir.create("figuras", showWarnings = FALSE)
dir.create("resultados", showWarnings = FALSE)

# -----------------------------------------------------------------------------
# 0. DATOS: conteos agregados -> base con una fila por alumno
# -----------------------------------------------------------------------------
# Si hay internet, se descarga del portal. Si no, se usa la copia guardada en
# data/conteos_2026I.csv (bajada el 06/12/2026 con el mismo contenido).
url <- paste0("https://reportes.lamolina.edu.pe/api/reportes/poblacion-academica/",
              "alumnos-matriculados/poblacion?ciclo=202610")
conteos <- tryCatch({
  g <- fromJSON(url)$grupos
  edad <- suppressWarnings(as.integer(sub(" .*", "", g$edad)))  # "35 años a más" -> 35
  agg <- aggregate(total ~ idCarrera + sexo + edad + estado,
                   data = data.frame(g[, c("idCarrera", "sexo", "estado", "total")], edad), sum)
  data.frame(idCarrera = agg$idCarrera, sexo = agg$sexo, edad = agg$edad,
             retiro = as.integer(agg$estado == "RCI"), n = agg$total)
}, error = function(e) {
  message("Sin acceso al portal: se usa data/conteos_2026I.csv")
  read.csv("data/conteos_2026I.csv")
})
carreras <- read.csv("data/carreras.csv", encoding = "UTF-8")

# Expandir: cada fila de conteos se repite n veces -> una fila por alumno
idx <- rep(seq_len(nrow(conteos)), conteos$n)
poblacion <- conteos[idx, c("idCarrera", "sexo", "edad", "retiro")]
poblacion <- merge(poblacion, carreras, by = "idCarrera")
poblacion$sexo <- factor(poblacion$sexo, levels = c("F", "M"),
                         labels = c("Mujer", "Hombre"))
poblacion$id <- seq_len(nrow(poblacion))
rownames(poblacion) <- NULL

stopifnot(nrow(poblacion) == 6590)   # total oficial del portal para 2026-I
write.csv(poblacion, "data/base_alumnos_2026I.csv", row.names = FALSE)
write_xlsx(poblacion, "data/base_alumnos_2026I.xlsx")

# -----------------------------------------------------------------------------
# 1. PARÁMETROS POBLACIONALES (el "valor real", que solo usamos para validar)
# -----------------------------------------------------------------------------
N  <- table(poblacion$sexo)
pF <- mean(poblacion$retiro[poblacion$sexo == "Mujer"])
pM <- mean(poblacion$retiro[poblacion$sexo == "Hombre"])
delta_real <- pF - pM
cat("\n== Población 2026-I ==\n")
print(N)
cat(sprintf("p_mujeres = %.4f | p_hombres = %.4f | diferencia real = %.4f\n",
            pF, pM, delta_real))

# -----------------------------------------------------------------------------
# 2. TAMAÑO DE MUESTRA (análisis de potencia)
# -----------------------------------------------------------------------------
# Queremos detectar una diferencia de 5 puntos porcentuales (8% vs 13%),
# que consideramos relevante para la gestión académica,
# con alfa = 0.05 (bilateral) y potencia = 0.80.
p_base <- 0.08; p_alt <- 0.13
h  <- ES.h(p_alt, p_base)                       # tamaño de efecto de Cohen
n0 <- ceiling(pwr.2p.test(h = h, sig.level = 0.05, power = 0.80)$n)
# Corrección por población finita (muestreo sin reemplazo)
# Con corrección por población finita bastarían menos alumnos, pero pwr no la
# considera; usamos n0 (decisión conservadora) y la CPF solo se reporta.
n_cpf <- ceiling(n0 / (1 + (n0 - 1) / min(N)))
n_grupo <- n0
cat(sprintf("\nh de Cohen = %.3f | n por grupo = %d (con CPF bastarían %d)\n",
            h, n0, n_cpf))

# Contraste: ¿cuántos harían falta para detectar la diferencia REAL?
n_real <- tryCatch(ceiling(pwr.2p.test(h = ES.h(pF, pM), power = 0.80)$n),
                   error = function(e) NA)
cat(sprintf("n por grupo para detectar la diferencia real (%.4f): %s\n",
            delta_real, format(n_real, big.mark = ",")))

# -----------------------------------------------------------------------------
# 3. MUESTREO: muestreo aleatorio simple dentro de cada sexo (estratificado)
# -----------------------------------------------------------------------------
muestra <- do.call(rbind, lapply(split(poblacion, poblacion$sexo),
                                 function(d) d[sample(nrow(d), n_grupo), ]))
write.csv(muestra, "data/muestra_2026I.csv", row.names = FALSE)

# -----------------------------------------------------------------------------
# 4. ANÁLISIS EXPLORATORIO
# -----------------------------------------------------------------------------
tab <- table(Sexo = muestra$sexo, Retiro = factor(muestra$retiro, 0:1, c("No", "Sí")))
cat("\n== Tabla de contingencia (muestra) ==\n"); print(addmargins(tab))
print(round(prop.table(tab, 1), 4))

res_sexo <- aggregate(retiro ~ sexo, muestra, function(x) c(p = mean(x), n = length(x)))
res_sexo <- data.frame(sexo = res_sexo$sexo, p = res_sexo$retiro[, "p"],
                       n = res_sexo$retiro[, "n"])
res_sexo$ee <- sqrt(res_sexo$p * (1 - res_sexo$p) / res_sexo$n)

g1 <- ggplot(res_sexo, aes(sexo, p, fill = sexo)) +
  geom_col(width = .55) +
  geom_errorbar(aes(ymin = p - 1.96 * ee, ymax = p + 1.96 * ee), width = .15) +
  scale_y_continuous(labels = scales::percent) +
  scale_fill_manual(values = c("#c2185b", "#1565c0"), guide = "none") +
  labs(title = "Proporción de retiro por sexo (muestra, IC 95%)",
       x = NULL, y = "Retiro del ciclo") + theme_minimal()
ggsave("figuras/01_retiro_sexo_muestra.png", g1, width = 6, height = 4, dpi = 150)

# Contexto poblacional: retiro por especialidad y sexo (descriptivo)
esp <- aggregate(retiro ~ especialidad + sexo, poblacion, mean)
g2 <- ggplot(esp, aes(retiro, reorder(especialidad, retiro), color = sexo)) +
  geom_point(size = 2.5) +
  scale_x_continuous(labels = scales::percent) +
  scale_color_manual(values = c("#c2185b", "#1565c0")) +
  labs(title = "Retiro por especialidad y sexo", subtitle = "Población 2026-I",
       x = "Retiro del ciclo", y = NULL, color = NULL) + theme_minimal()
ggsave("figuras/02_retiro_especialidad_poblacion.png", g2, width = 8.5, height = 4.5, dpi = 150)

g3 <- ggplot(muestra, aes(edad, fill = factor(retiro, 0:1, c("No", "Sí")))) +
  geom_histogram(binwidth = 1, position = "stack") +
  facet_wrap(~ sexo) +
  scale_fill_manual(values = c("grey70", "#e65100")) +
  labs(title = "Edad de los alumnos de la muestra según retiro",
       x = "Edad (35 = 35 a más)", y = "Alumnos", fill = "Retiro") + theme_minimal()
ggsave("figuras/03_edad_retiro_muestra.png", g3, width = 7, height = 4, dpi = 150)

# -----------------------------------------------------------------------------
# 5. VERIFICACIÓN DE SUPUESTOS
# -----------------------------------------------------------------------------
x <- c(sum(muestra$retiro[muestra$sexo == "Mujer"]),
       sum(muestra$retiro[muestra$sexo == "Hombre"]))
n <- c(n_grupo, n_grupo)
p_hat <- x / n
cat("\n== Supuestos ==\n")
cat("Independencia: MAS dentro de cada sexo; grupos disjuntos.\n")
cat(sprintf("Fracción de muestreo: %.1f%% (mujeres), %.1f%% (hombres) -> se reporta CPF\n",
            100 * n_grupo / N["Mujer"], 100 * n_grupo / N["Hombre"]))
cat("Aproximación normal (n*p >= 10 y n*(1-p) >= 10 en cada grupo):\n")
print(data.frame(grupo = names(N), np = n * p_hat, nq = n * (1 - p_hat),
                 cumple = n * p_hat >= 10 & n * (1 - p_hat) >= 10))

# -----------------------------------------------------------------------------
# 6. ESTIMACIÓN PUNTUAL POR MÁXIMA VEROSIMILITUD
# -----------------------------------------------------------------------------
# Y_i ~ Bernoulli(p). log L(p) = x log p + (n - x) log(1 - p). EMV: p = x / n.
loglik <- function(p, x, n) x * log(p) + (n - x) * log(1 - p)
emv_num <- sapply(1:2, function(j)
  optimize(loglik, c(1e-6, 1 - 1e-6), x = x[j], n = n[j], maximum = TRUE)$maximum)
cat("\n== EMV ==\n")
print(data.frame(grupo = names(N), x = x, n = n,
                 p_formula = round(p_hat, 4), p_numerico = round(emv_num, 4)))
delta_hat <- p_hat[1] - p_hat[2]     # por invarianza, EMV de pF - pM

curvas <- do.call(rbind, lapply(1:2, function(j) {
  pp <- seq(0.01, 0.25, by = 0.001)
  data.frame(p = pp, logL = loglik(pp, x[j], n[j]), grupo = names(N)[j])
}))
g4 <- ggplot(curvas, aes(p, logL, color = grupo)) + geom_line(linewidth = 1) +
  geom_vline(xintercept = p_hat, linetype = 2, color = c("#c2185b", "#1565c0")) +
  scale_color_manual(values = c(Hombre = "#1565c0", Mujer = "#c2185b")) +
  labs(title = "Log-verosimilitud Bernoulli por sexo", x = "p", y = "log L(p)",
       color = NULL) + theme_minimal()
ggsave("figuras/04_logverosimilitud.png", g4, width = 6, height = 4, dpi = 150)

# -----------------------------------------------------------------------------
# 7. INTERVALO DE CONFIANZA Y PRUEBA DE HIPÓTESIS
# -----------------------------------------------------------------------------
# H0: pF = pM   vs   H1: pF != pM   (alfa = 0.05)
alfa <- 0.05; z <- qnorm(1 - alfa / 2)

# IC de Wald para pF - pM (con y sin corrección por población finita)
ee  <- sqrt(sum(p_hat * (1 - p_hat) / n))
cpf <- sqrt((N - n) / (N - 1))
ee_cpf <- sqrt(sum(cpf^2 * p_hat * (1 - p_hat) / n))
ic  <- delta_hat + c(-1, 1) * z * ee
ic_cpf <- delta_hat + c(-1, 1) * z * ee_cpf

# Estadístico Z con proporción combinada
p_pool <- sum(x) / sum(n)
z_obs  <- delta_hat / sqrt(p_pool * (1 - p_pool) * sum(1 / n))
p_val  <- 2 * pnorm(-abs(z_obs))

pt  <- prop.test(x, n, correct = FALSE)   # equivale a Z^2 = chi-cuadrado
fis <- fisher.test(tab)                   # prueba exacta como respaldo

cat("\n== Inferencia ==\n")
cat(sprintf("Diferencia estimada pF - pM = %.4f\n", delta_hat))
cat(sprintf("IC 95%% Wald      : [%.4f, %.4f]\n", ic[1], ic[2]))
cat(sprintf("IC 95%% Wald + CPF: [%.4f, %.4f]\n", ic_cpf[1], ic_cpf[2]))
cat(sprintf("Z = %.3f | p-valor = %.4f\n", z_obs, p_val))
cat(sprintf("prop.test: X2 = %.3f, p = %.4f | Fisher: p = %.4f\n",
            pt$statistic, pt$p.value, fis$p.value))
cat(if (p_val < alfa) "Decisión: se rechaza H0.\n" else "Decisión: no se rechaza H0.\n")

# Extensión: prueba de Cochran-Mantel-Haenszel estratificando por especialidad
# (controla que la tasa de retiro y la proporción de mujeres cambian por carrera)
cmh <- mantelhaen.test(table(muestra$sexo, factor(muestra$retiro, 1:0), muestra$especialidad),
                       correct = FALSE)
cat(sprintf("CMH por especialidad: X2 = %.3f, p = %.4f, OR común = %.3f\n",
            cmh$statistic, cmh$p.value, cmh$estimate))

# -----------------------------------------------------------------------------
# 8. POTENCIA
# -----------------------------------------------------------------------------
pot_diseno <- pwr.2p.test(h = h, n = n_grupo, sig.level = alfa)$power
pot_real   <- pwr.2p.test(h = ES.h(pF, pM), n = n_grupo, sig.level = alfa)$power
cat(sprintf("\nPotencia para detectar 8%% vs 13%%: %.3f\n", pot_diseno))
cat(sprintf("Potencia para detectar la diferencia real (%.4f): %.3f\n", delta_real, pot_real))

curva <- data.frame(n = seq(100, 3000, by = 50))
curva$potencia <- pwr.2p.test(h = h, n = curva$n, sig.level = alfa)$power
g5 <- ggplot(curva, aes(n, potencia)) + geom_line(linewidth = 1, color = "#2e7d32") +
  geom_hline(yintercept = 0.8, linetype = 2) + geom_vline(xintercept = n_grupo, linetype = 3) +
  labs(title = "Curva de potencia (detectar 8% vs 13%, alfa = 0.05)",
       x = "n por grupo", y = "Potencia") + theme_minimal()
ggsave("figuras/05_curva_potencia.png", g5, width = 6, height = 4, dpi = 150)

# -----------------------------------------------------------------------------
# 9. VALIDACIÓN CONTRA LA POBLACIÓN (simulación de 2,000 muestras)
# -----------------------------------------------------------------------------
B <- 2000
idF <- which(poblacion$sexo == "Mujer"); idM <- which(poblacion$sexo == "Hombre")
sim <- t(replicate(B, {
  a <- poblacion$retiro[sample(idF, n_grupo)]; b <- poblacion$retiro[sample(idM, n_grupo)]
  pa <- mean(a); pb <- mean(b); d <- pa - pb
  e  <- sqrt(pa * (1 - pa) / n_grupo + pb * (1 - pb) / n_grupo)
  pp <- (sum(a) + sum(b)) / (2 * n_grupo)
  zz <- d / sqrt(pp * (1 - pp) * 2 / n_grupo)
  c(d = d, cubre = (d - z * e <= delta_real) & (delta_real <= d + z * e),
    rechaza = abs(zz) > z)
}))
cat(sprintf("\n== Validación (%d muestras) ==\n", B))
cat(sprintf("¿Nuestro IC contiene la diferencia real (%.4f)? %s\n", delta_real,
            ifelse(ic[1] <= delta_real & delta_real <= ic[2], "Sí", "No")))
cat(sprintf("Cobertura empírica del IC 95%%: %.3f\n", mean(sim[, "cubre"])))
cat(sprintf("Proporción de muestras que rechazan H0: %.3f\n", mean(sim[, "rechaza"])))

g6 <- ggplot(data.frame(d = sim[, "d"]), aes(d)) +
  geom_histogram(binwidth = 2 / n_grupo, fill = "grey70", color = "white") +
  geom_vline(xintercept = delta_real, color = "#2e7d32", linewidth = 1) +
  geom_vline(xintercept = delta_hat, color = "#e65100", linetype = 2, linewidth = 1) +
  labs(title = "Distribución muestral de pF - pM (2,000 muestras)",
       subtitle = "Verde: valor poblacional. Naranja: nuestra muestra.",
       x = "pF - pM", y = "Frecuencia") + theme_minimal()
ggsave("figuras/06_distribucion_muestral.png", g6, width = 6, height = 4, dpi = 150)

# -----------------------------------------------------------------------------
# 10. GUARDAR RESULTADOS
# -----------------------------------------------------------------------------
resumen <- data.frame(
  indicador = c("N mujeres", "N hombres", "p mujeres (población)", "p hombres (población)",
                "diferencia real", "n por grupo (muestra)", "x mujeres", "x hombres",
                "p mujeres (EMV)", "p hombres (EMV)", "diferencia estimada",
                "IC95 inferior", "IC95 superior", "IC95 CPF inferior", "IC95 CPF superior",
                "Z", "p-valor", "p-valor Fisher", "potencia (8% vs 13%)",
                "potencia (diferencia real)", "n necesario (diferencia real)",
                "cobertura empírica IC", "tasa de rechazo simulada"),
  valor = c(N["Mujer"], N["Hombre"], pF, pM, delta_real, n_grupo, x[1], x[2],
            p_hat[1], p_hat[2], delta_hat, ic, ic_cpf, z_obs, p_val, fis$p.value,
            pot_diseno, pot_real, n_real, mean(sim[, "cubre"]), mean(sim[, "rechaza"])))
resumen$valor <- round(resumen$valor, 4)
write.csv(resumen, "resultados/resumen.csv", row.names = FALSE)
print(resumen)
