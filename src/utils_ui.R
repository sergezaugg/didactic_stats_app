# ---------------------------
# Description : ui elements are defined here and later imported to app.R
# Author : Serge Zaugg
# ---------------------------

app_custom_title <- function() {
  tags$span(
    style = "display: inline-flex; align-items: center; gap: 10px;",
    tags$img(src = "contents/z_logo_gold.png", height = "30px"),
    tags$span("Applied Regression Playground")
  )
}

app_footer <- function(text) {
  tags$div(
    text,
    class = "app-footer"
  )
}

make_group_controls_ns <- function(group, title, const_x = FALSE, b, ns) {
  # trick to dynamically control column width
  if (const_x) {col_width_li <- c(3,7,1)
  } else {col_width_li <- c(3,4,4)}
  # content 
  fluidRow(
    h6(title),
    tagList(
      
      column(
        width = col_width_li[1],
        selectInput(
          inputId = ns(paste0("n", group)),
          label = "N",
          choices = c(10, 20, 30, 50, 100),
          selected = 50
        ),
        tagAppendAttributes( # prevent direct typing
          numericInput(
            inputId = ns(paste0("sd_res", group)),
            label = "σ (Noise)",
            value = 1.0,
            min = 0.5,
            max = 4.0,
            step = 0.5
          ),
        onkeydown = "return false;"
        ),
      ),
      
      column(
        width = 1),

      column(
        width = col_width_li[2],
        sliderInput(
          inputId = ns(paste0("b0", group)),
          label = "Intercept", min = b[1], max = b[2], value = (b[1] + b[2]) / 2, ticks = FALSE
        ),
        sliderInput(
          inputId = ns(paste0("b1", group)),
          label = "Slope", min = b[3], max = b[4], value = (b[3] + b[4]) / 2, ticks = FALSE
        )
      ) ,     
      
      column(
        width = col_width_li[3],
        if (const_x) {
          tags$div("")
        } else {
          tagList( # needed for shiny - tagList() groups multiple Shiny UI elements into one object
            sliderInput(
              inputId = ns(paste0("xmin", group)),
              label = "X-min",
              min = -1.0, max = -0.1, value = -0.5, step = 0.1,
              ticks = FALSE
            ),
            sliderInput(
              inputId = ns(paste0("xmax", group)),
              label = "X-max",
              min =  0.1, max = 1.0, value = 0.5, step = 0.1,
              ticks = FALSE
            )
          )
        },
      ),
    )
  )
}
