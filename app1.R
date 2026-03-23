library(ggplot2); library(shiny); library(shinythemes)

polyfreq <- function(x1,x2, binwidth = 0.1, xlim = c(-3,3)){
  df <- data.frame(
    x = c(x1,x2),
    y = c(rep("x1", length(x1)), rep("x2", length(x2)))
  )
  
  ggplot(df, aes(x, color = y))+
    geom_freqpoly(binwidth = binwidth, linewidth = 1)+
    coord_cartesian(xlim = xlim)
}

t_test <- function(x1,x2){
  test <- t.test(x1,x2)
  
  sprintf(
    "p-value: %0.3f\n[%0.2f, %0.2f]",
    test$p.value, test$conf.int[1], test$conf.int[2]
  )
}

x1 <- rnorm(100,0.2,1.2)
x2 <- rnorm(100,0.5,1.34)

polyfreq(x1,x2)
cat(t_test(x1,x2))

#####################################

ui <- fluidPage( 
  fluidRow(
    column(4,
           "Distribution 1",
           numericInput("n1", label = "n", value = 1000, min = 1),
           numericInput("mean1", label = "µ", value = 0, step = 0.1),
           numericInput("sd1", label = "σ", value = 0.1, min = 0.1, step = 0.1)
    ),
    
    column(4,
           "Distribution 2",
           numericInput("n2", label = "n", value = 1000, min = 1),
           numericInput("mean2", label = "µ", value = 0, step = 0.1),
           numericInput("sd2", label = "σ", value = 0.1, min = 0.1, step = 0.1)
    ),
    
    column(4,
           "Frequency Polygon",
           numericInput("binwidth", label = "Bin width", value = 0.1, step = 0.1),
           sliderInput("range", label = "Range", value = c(-1,1), min = -5, max = 5)
    ),
    
    fluidRow(
      column(9, plotOutput("hist")),
      column(3, verbatimTextOutput("ttest"))
    )
  )
) 


server <- function(input, output, session){
  
  x1 <- reactive(rnorm(input$n1, input$mean1, input$sd1))
  x2 <- reactive(rnorm(input$n2, input$mean2, input$sd2))
  
  output$hist <- renderPlot({
    
    polyfreq(x1(), x2(), input$bidwidth, xlim = input$range)
  }, res = 96)
  
  output$ttest <- renderText({
    
    t_test(x1(),x2())
  })
}

shinyApp(ui, server)

