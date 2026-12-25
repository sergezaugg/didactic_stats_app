# ---------------------------
# Description : page X free
# Author : Serge Zaugg
# ---------------------------

pages_ui_module <- function(id, title = "aa", const_x = FALSE, betas_a = "", betas_b = "", text = "") {
  
  ns <- NS(id)

  page <- tabPanel(
    title = title,
    fluidRow(
      # control on the left side
      column(
        width = 4,
        div(
          class = "panel-custom",
          
          h5("Define data distribution"),

          tags$hr(class = "divider-custom"),
          make_group_controls_ns("_a", "Group A", const_x = const_x, b = betas_a, ns = ns),
          # tags$hr(class = "divider-custom"),
          make_group_controls_ns("_b", "Group B", const_x = const_x, b = betas_b, ns = ns),
          tags$hr(class = "divider-custom"),
          
          
          fluidRow(
            style = "display: flex; align-items: center;",
            column(width = 6,
              p("Generate a new random realization of the data")
            ),
            column(width = 1),
            column(
              width = 5, 
              style = "text-align: center;",
              div(
                actionButton(
                  inputId = ns("btn_rerun"),
                  "Re-run",
                  icon = icon("rotate")
                )
              )
            )
          ),
          
          tags$hr(class = "divider-custom"),
          
          h6("Summary"),
          tags$p(text),
        )
      ),
      # plots in the middle
      column(
        width = 4,
        div(
          class = "panel-custom",
          h5("Scatterplot, regression lines, residuals"),
          tags$hr(class = "divider-custom"),
          fluidRow(
            column(
              width = 6,
              selectInput(
                inputId = ns("dist_plot"),
                label = "Choose model",
                choices = c(
                  "M1 (Null model)" = "m01",
                  "M2 (Group effect)" = "m02",
                  "M3 (Predictor effect)" = "m03",
                  "M4 (Additive model)" = "m04",
                  "M5 (Interaction model)" = "m05"
                ),
                selected = "m01",
              )
            ),
            column(
              width = 6,
              tagList(
                tags$label("Group color"),
                checkboxInput(
                  inputId = ns("show_color"),
                  label = NULL,
                  value = TRUE
                )
              )
            )
          ),
          plotOutput(
            outputId = ns("sel_scatter_plot"),
            height = "300px"
          ),
          div(style = "height: 15px;"),
          plotOutput(
            outputId = ns("sel_residual_plot"),
            height = "220px"
          )
        )
      ),
      # plots and table to the right
      column(
        4,
        div(
          class = "panel-custom",
          h5("Statistical estimates"),
          tags$hr(class = "divider-custom"),
          h6("Conventional coefficients"),
          tableOutput(ns("sel_tabconv")),
          div(style = "height: 15px;"),
          h6("Per-group coefficients"),
          tableOutput(ns("sel_ttable"))
        )
      )
    )
  )
  return(page)
}
