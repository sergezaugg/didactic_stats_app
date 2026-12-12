# ---------------------------
# Description : style-related elements and functions
# Author : Serge Zaugg
# ---------------------------

app_custom_theme_title <- function(text){
  tags$span(
    style = "display: inline-flex; align-items: center; gap: 10px;",
    tags$span(text)
  )
}





