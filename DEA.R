library(Benchmarking)
library(readxl)

datos <- read_excel("Datos_.xlsx")

ambitos <- list(
  urbano = 1:5,
  semirural = 6:11,
  rural = 12:24
)

eficiencia <- lapply(names(ambitos), function(ambito) {
  filas <- ambitos[[ambito]]
  x <- as.matrix(datos[filas, "GPP"])
  y <- as.matrix(datos[filas, "IDEM"])
  modelo <- dea(x, y, RTS = "crs", ORIENTATION = "in")
  dea.plot(x, y, RTS = "crs", ORIENTATION = "in-out", txt = datos$Distrito[filas],
           main = paste("Frontera DEA -", ambito), xlab = "GPP", ylab = "IDEM")
  data.frame(ambito = ambito, distrito = datos$Distrito[filas], eficiencia = round(eff(modelo), 3))
})

resultados <- do.call(rbind, eficiencia)
resultados[order(resultados$ambito, -resultados$eficiencia), ]
