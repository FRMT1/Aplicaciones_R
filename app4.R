library(shiny); library(bslib)

ui <- fluidPage(
  theme = bslib::bs_theme(bootswatch = "cerulean"),
  titlePanel("Teorema central del límite"),
  sidebarLayout(
    sidebarPanel(
      numericInput("n", label = "N° de medias x 1e4", min = 0, max = 100, value = 1)
    ),
    mainPanel(
      h3("Histograma"),
      p("Visualización de la distribución de medias.
        Te invito a que cambies el número de medias
        en el panel de la izquierda"),
      plotOutput("hist")
    )
  )
) 


server <- function(input, output, session){
  
  output$hist <- renderPlot({
    
    means <- replicate(1e4, mean(runif(input$n)))
    hist(means, breaks = 20, main = "Distribución de medias",
         col = "lightblue")
  }, res = 96)
}

shinyApp(ui, server) 

