library(shiny)
library(ggplot2)

polyfreq <- function(x1,x2){
  df = data.frame(
    x = c(x1,x2),
    y = c(rep("x1", length(x1)), rep("x2", length(x2)))
  )
  
  ggplot(df, aes(x, color = y))+
    geom_freqpoly(binwidth = 1, linewidth = 1)+
    coord_cartesian(xlim = c(0,40))
}

ui <- fluidPage(
  fluidRow(
    column(3,
           numericInput("lambda1", label = "lambda1", value = 3),
           numericInput("lambda2", label = "lambda2", value = 5),
           numericInput("n", label = "n", value = 1e4, min = 0),
           actionButton("simulate", "Simulate!", class = "btn-lg btn-success" )
    ),
    column(9,
           plotOutput("hist")
    ),
  )
)

server <- function(input, output, session){
  
  
  x1 <- eventReactive(input$simulate, {
    rpois(input$n, input$lambda1)
  })

  x2 <- eventReactive(input$simulate, {
    rpois(input$n, input$lambda2)
  })
  
  output$hist <- renderPlot({
    polyfreq(x1(), x2())
  }, res = 96)
}

shinyApp(ui, server)
