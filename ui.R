library(shiny)

#Create the user interface and set the application title
ui <- fluidPage(
  titlePanel("Gene expression in TPMs"),
  
  #Place the input menu and the plot
  sidebarLayout(
    sidebarPanel(
      #Create a gene selection menu
      selectInput("gene", "Select gene ID:", choices = NULL)
    ),
    
    mainPanel(
      plotOutput("expression_plot")
    )
  )
)

