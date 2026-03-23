library(shiny)

ui <- fluidPage(
  headerPanel(title = "Tabset example"),
  sidebarLayout(
    sidebarPanel(
      selectInput("ngear","Select the variable",
                  c("Cylinder" = "cyl", "Transmission" = "am", "Gears" = "gear"))
      
    ),
    
  mainPanel(
    tabsetPanel(type = "tabs",
                tabPanel("Data", tableOutput("mtcars")),
                tabPanel("Summary", verbatimTextOutput("summ")),
                tabPanel("Plot", plotOutput("plot"))
                         
    )
  )
  )
)



server <- function(input, output, session){
  
  mtcars_reactive <- reactive(
    mtcars[,c("mpg",input$ngear)]
  )
  
  output$mtcars <- renderTable({
    mtcars_reactive()
  })
  
  output$summ <- renderPrint({
    summary(mtcars_reactive())
  })
  
  output$plot <- renderPlot({
    with(mtcars_reactive(), boxplot(mpg~mtcars_reactive()[,2])) #El 2 es la segunda columna del dataset
  })
  
  
}

shinyApp(ui, server)
