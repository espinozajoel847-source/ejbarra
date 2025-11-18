library(shiny)
library(ggplot2)

grafico_ventas <- function() {
  datos <- data.frame(
    meses = c("Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio"),
    ventas = c(500, 250, 150, 300, 420, 670)
  )

  datos$meses <- factor(datos$meses, levels = c("Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio"))

  ggplot(datos, aes(x = meses, y = ventas)) +
    geom_bar(stat = "identity", fill = "orange") +
    geom_text(aes(label = ventas), vjust = -0.5, color = "black", size = 4) +
    labs(
      title = "Ventas de un supermercado según el primer semestre",
      x = "Meses",
      y = "Ventas"
    ) +
    theme_minimal() +
    theme(plot.title = element_text(hjust = 0.5, face = "bold"))
}


ui <- fluidPage(
  titlePanel("Visualizacion Ventas Semestrales"),

  mainPanel(
    plotOutput("grafico_ventas_semestral")
  )
)


server <- function(input, output) {
  output$grafico_ventas_semestral <- renderPlot({
    grafico_ventas()
  })
}


shinyApp(ui = ui, server = server)
