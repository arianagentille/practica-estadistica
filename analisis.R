
# Importar datos
datos <- read.csv("datos/practica.csv")

# Verificar identificadores, columnas y rangos
stopifnot(
  identical(names(datos), c("id", "horas", "puntaje")),
  !anyNA(datos$id),
  all(nzchar(trimws(datos$id))),
  anyDuplicated(datos$id) == 0,
  is.numeric(datos$horas),
  is.numeric(datos$puntaje),
  all(datos$horas >= 0, na.rm = TRUE),
  all(datos$puntaje >= 0 & datos$puntaje <= 20,
      na.rm = TRUE)
)

# Seleccionar pares completos
completos <- complete.cases(datos[, c("horas", "puntaje")])
limpios <- datos[completos, ]
excluidos <- datos[!completos, ]

cat("Recibidos:", nrow(datos), "\n")
cat("Analizados:", nrow(limpios), "\n")
cat("Excluidos:", excluidos$id, "\n")

# Estadistica descriptiva
resumen <- data.frame(
  variable = c("Horas", "Puntaje"),
  n = nrow(limpios),
  media = c(mean(limpios$horas), mean(limpios$puntaje)),
  DE = c(sd(limpios$horas), sd(limpios$puntaje))
)

print(resumen)

# Crear carpeta de resultados
dir.create("resultados", showWarnings = FALSE)

write.csv(resumen, "resultados/resumen.csv",
          row.names = FALSE)

# Grafico de dispersion
png("resultados/dispersion.png", width = 900, height = 650)

plot(limpios$horas, limpios$puntaje,
     main = "Horas de practica y puntaje",
     xlab = "Horas semanales de practica",
     ylab = "Puntaje de evaluacion",
     pch = 19, col = "blue")

abline(lm(puntaje ~ horas, data = limpios),
       col = "red", lwd = 2)

dev.off()

# Correlacion de Pearson
prueba <- cor.test(limpios$horas, limpios$puntaje,
                   method = "pearson",
                   alternative = "two.sided",
                   conf.level = 0.95)

print(prueba)

# Guardar resultados
capture.output({
  cat("Recibidos:", nrow(datos), "\n")
  cat("n:", nrow(limpios), "\n")
  cat("Excluidos:", excluidos$id, "\n")
  print(prueba)
  cat("Alfa: 0.05\n")
  if (prueba$p.value < 0.05) {
    cat("Se rechaza H0\n")
  } else {
    cat("No se rechaza H0\n")
  }
}, file = "resultados/correlacion.txt")

capture.output(sessionInfo(),
               file = "resultados/sesion.txt")
