library(shiny); library(shinydashboard)

ui <- dashboardPage(
  dashboardHeader(title = "Félix's app 1",
                  dropdownMenu(type = "message",
                               messageItem(from = "Dashboard", message = "Hope you like the dashboard", icon = icon("dashboard")),
                               messageItem(from = "Finance", message = "Finances are growing up 10%", icon = icon("chart-column")),
                               messageItem(from = "Sales", message = "Sales meeting al 10:00 am", time = "2026-02-15", icon = icon("handshake"))
                  )
  ), 
                               
  
  
  
  dashboardSidebar(
   
    sidebarMenu(
    menuItem("Dashboard", tabName = "dashboard"),
      menuSubItem("Dashboard finance", tabName = "finance"),
      menuSubItem("Dashboard sales", tabName = "sales"),
    menuItem("Data analysis"),
    menuItem("Report")
  )),
  dashboardBody(
    tabItems(
      tabItem(tabName = "dashboard",
              fluidRow(
                infoBox("Sales in USD", 1000000, icon = icon("thumbs-up")),
                infoBox("Product fails", paste("10%"), icon = icon("warning")),
                infoBoxOutput("approvedSales")
              ),
              fluidRow(
                valueBox(200*10, "Budget for 30 days",icon = icon("hourglass-half"))
              ),
              
              fluidRow(
                tabBox(
                tabPanel(title = "Histogram of eruptions", status = "primary", solidHeader = T, background = "aqua", 
                    plotOutput("histogram")),
                tabPanel(title = "Controls for dashboard", status = "warning", solidHeader = T, background = "red",
                    "Use this to interact with the graphic",
                    sliderInput("bins","Number of breaks", min = 0, max = 30, value = 2))
                )
      )),
      tabItem(tabName = "finance",
              h1("Finance dashboard")
              ),
      tabItem(tabName = "sales",
              h2("Sales dashboard"))
      )
    )
) 


server <- function(input, output, session){
  output$histogram <- renderPlot({
    hist(faithful$eruptions, xlab = "Eruptions", ylab = "Frequency", main = "",
         breaks = input$bins, col = "lightblue")
  })
  
  output$approvedSales <- renderInfoBox({
    infoBox("Approved sales", value = "1,000,000", icon = icon("chart-column"))
  })
  
}
shinyApp(ui, server)
