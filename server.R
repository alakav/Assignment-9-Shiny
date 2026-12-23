library(shiny)
library(ggplot2)

TPM_table <- read.csv("TPMs_table_100genes.csv", check.names = FALSE)

#Defining the server logic
server <- function(input, output, session) {
  
  #Extract unique gene IDs from the first column
  gene_ids <- unique(as.character(TPM_table[[1]]))
  
  #Populate the selection menu and select the first gene by default
  updateSelectInput(session, "gene",
                    choices = gene_ids,
                    selected = gene_ids[1])
  
  #Update the expression plot
  output$expression_plot <- renderPlot({
    
    req(input$gene)
    
    gene_data <- TPM_table[TPM_table[[1]] == input$gene, -1, drop = FALSE]
    
    #Creating a data frame with names and TPM values
    plot_data <- data.frame(
      Sample = colnames(gene_data),
      TPM = as.numeric(unlist(gene_data))
    )
    
    #Draw a bar plot
    ggplot(plot_data, aes(x = Sample, y = TPM)) +
      geom_col(fill = "steelblue") +
      labs(x = "Sample",
           y = "Expression (TPM)",
           title = paste("Expression of", input$gene)) +
      theme_classic() +
      theme(axis.text.x = element_text(angle = 45, hjust = 1))
  })
}