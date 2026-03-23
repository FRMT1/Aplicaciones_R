library(shiny); library(bslib)



ui <- fluidPage(
  theme = bslib::bs_theme(bootswatch = "darkly"), 
  headerPanel(title = "Identificación App"),
  sidebarLayout(
    sidebarPanel(
      textInput("id", "Número de cédula")
    ),
    mainPanel(
      h2("Resultado de la búsqueda:"),
      htmlOutput("name")
    )
  )
)

server <- function(input,output,session){
  
  datos <- data.frame(
    nombre = c("Félix Millán", "Linda Millán", "Esther Arciniegas"),
    id = c("10864635", "28301375", "9879353"),
    facultad = c("Medicina", "Arquitectura y Urbanismo", "Medicina"),
    edad = c("55", "24", "56")
  )
  
  
  output$name <- renderUI({
    index <- match(input$id, datos$id)
    
    if(!is.na(index)){
      HTML(paste("<strong>Nombre:</strong>", datos$nombre[index], "<br>",
                 "<strong>Facultad:</strong> ", datos$facultad[index]), "<br>",
                 "<strong>Edad:</strong>", datos$edad[index])  
    }else{
      "No estás en el listado"
    }
  })
}

shinyApp(ui,server)