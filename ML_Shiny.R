library(shiny); library(caret); library(randomForest); library(bslib)

data(iris)
set.seed(12)

trainIndex <- createDataPartition(iris$Species, p = 0.80, list = FALSE)
trainData <- iris[trainIndex, ]
testData <- iris[-trainIndex, ]
modelo <- train(
  Species ~ .,
  data = trainData,
  method = "rf",
  trControl = trainControl(method = "cv", number = 10)
)
saveRDS(modelo, "iris_model.RDS")

###########################################################

modelo <- readRDS("iris_model.RDS")
pred_test <- predict(modelo, testData)
test_accuracy <- confusionMatrix(pred_test, testData$Species)$overall["Accuracy"]

ui <- fluidPage(
  theme = bslib::bs_theme(bootswatch = "darkly"),
  titlePanel("Iris App"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("SL","Longitud del sépalo", min = 4.3, max = 7.9, value = 4.3, step = 0.1),
      sliderInput("SW","Ancho del sépalo", min = 2, max = 4.4, value = 2, step = 0.1),
      sliderInput("PL","Longitud del pétalo", min = 1, max = 6.9, value = 1, step = 0.1),
      sliderInput("PW","Ancho del pétalo", min = 0.1, max = 2.5, value = 0.1, step = 0.1),
      actionButton("predict","Predecir", class = "btn-success")
    ),
    mainPanel(
      verbatimTextOutput("prediccion"),
      htmlOutput("accuracy"),
      htmlOutput("probabilidades"),
      tableOutput("probs")
    )
  )
)


server <- function(input, output, session){
  prediction_react <- eventReactive(input$predict,{
    newdata <- data.frame(
      Sepal.Length = input$SL,
      Sepal.Width = input$SW,
      Petal.Length = input$PL,
      Petal.Width = input$PW)
    
    predict(modelo, newdata)[1]
  })
  
  output$accuracy <- renderUI({
    HTML(paste("<strong>Autor:</strong>","<i>Félix Millán</i>.","<br>",
               "<strong>Precisión del modelo entrenado:</strong>",
               round(test_accuracy, digits = 4)*100,"%."), "<br>", "<br>",
               "<i>Nota:</i>", "La precisión obtenida fue a partir de datos de 
                evaluación,", "<br>",
               "no utilizados para el entrenamiento del modelo.", "<br>")
  })
  
  output$probabilidades <- renderUI({
    HTML(paste("<br>","<strong>Probabilidades:</strong>"))
  })
  
  output$probs <- renderTable({
    
    newdata <- data.frame(
      Sepal.Length = input$SL,
      Sepal.Width = input$SW,
      Petal.Length = input$PL,
      Petal.Width = input$PW)
    
    
    probs <- predict(modelo, newdata, type = "prob")
    as.data.frame(probs)
  }, digits = 3)
  
  output$prediccion <- renderText({
    paste("Especie predicha:", prediction_react())
  })
} 


shinyApp(ui, server)
