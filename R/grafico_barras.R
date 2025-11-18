library(ggplot2)

grafico_ventas <- function() {
  # 1. Datos de ejemplo: Categoria y Valor
  datos<- data.frame(
    meses = c("Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio"),
    ventas = c(500,250, 150, 300, 420, 670)
  )

  # 2. Creación y retorno del gráfico ggplot
  ggplot(datos, aes(x = meses, y = ventas)) +
    geom_bar(stat = "identity",fill="orange") +
    labs(title = "Ventas de un supermercado segun el primer semestre", x = "Meses", y = "Ventas") +
    theme_minimal()
}

# Ejecutar la función
grafico_ventas()

