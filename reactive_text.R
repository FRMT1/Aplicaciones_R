library(shiny)

ui <- fluidPage(
  headerPanel(title = "Reactividad de texto"),
  sidebarLayout(
    sidebarPanel(
      textInput("name", "Tu nombre completo"),
      numericInput("id", "Cédula", value = 0),
      textInput("country","País de nacimiento")
    ),
  
  mainPanel(
    textOutput("name"),
    textOutput("id"),
    textOutput("country")
  )
  )
)

server <- function(input, output, session){
  
  output$name <- renderText({
    input$name
  })
  
  output$id <- renderText({
    input$id
  })
  
  output$country <- renderText({
    input$country
  })
  
}


shinyApp(ui, server)