library(shiny)

ui <- fluidPage(
  titlePanel("Gene expression in TPMs"),
  
  sidebarLayout(
    sidebarPanel(
      selectInput("gene", "Select gene ID:", choices = NULL)
    ),
    
    mainPanel(
      plotOutput("expression_plot")
    )
  )
)