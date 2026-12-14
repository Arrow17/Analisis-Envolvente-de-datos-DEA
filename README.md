# Análisis Envolvente de Datos (DEA) en distritos de Tacna

![R](https://img.shields.io/badge/R-4.x-276DC3?logo=r&logoColor=white)

Mide la eficiencia relativa de 24 distritos de la región Tacna (Perú) con un modelo DEA de rendimientos constantes a escala y orientación al insumo. Cada distrito se compara solo con los de su mismo ámbito: urbano, semirural o rural.

## Planteamiento

| Rol | Variable |
|---|---|
| Insumo | `GPP` (gasto por persona) |
| Producto | `IDEM` (índice de resultado del distrito) |
| Unidades de decisión | 24 distritos, agrupados en 3 ámbitos |

Un puntaje de 1 indica que el distrito está en la frontera eficiente de su grupo; un puntaje menor indica cuánto podría reducir su insumo manteniendo el mismo producto.

## Qué demuestra

- Formulación de un problema de eficiencia como programación lineal (DEA-CCR).
- Comparaciones justas mediante fronteras separadas por ámbito.
- Visualización de la frontera eficiente con las etiquetas de cada distrito.

## Ejecución

```r
install.packages(c("Benchmarking", "readxl"))
source("DEA.R")
```

El script devuelve una tabla con el puntaje de eficiencia por distrito y un gráfico de frontera por ámbito.

## Estructura

```
.
├── DEA.R        # modelo y gráficos
└── Datos_.xlsx  # Distrito, IDEM, GPP
```
