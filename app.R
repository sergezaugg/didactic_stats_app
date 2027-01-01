# ---------------------------
# Description : entry point of the app
# Author : Serge Zaugg
# ---------------------------

# load packages
library(ragg)
library(dplyr)
library(tibble)
library(ggplot2)
library(shiny)
library(bslib)
library(thematic)
# tell shiny where to find resources
addResourcePath(prefix = "contents", directoryPath = "contents")
# load own functions
source("src/utils_sim.R")
source("src/utils_ui.R")
source("src/utils_plots.R")
# load non-interactive pages & texts
source("src/page_about.R")
source("src/page_summary.R")
source("src/text_for_pages.R")
# load function page UI generations & server processing
source("src/pages_ui_module.R")
source("src/pages_server_module.R")
# load styles
source("styles/styles.R")
# Enable automatic ggplot theming
thematic::thematic_shiny()
ggplot2::theme_set(theme_linedraw())

#-----------------------------
# Define UI
ui <- tagList(
  # apply CSS styles
  includeCSS("styles/styles.css"),
  ui <- navbarPage(
    id = "main_nav",
    theme = bs_theme(
      version = 5,
      bootswatch = "cerulean",
      primary = "#B5A18B", secondary = "#B5A18B",
      bg = "#EBE3DA", fg = "#191612"
    ),
    navbar_options = navbar_options(theme = "auto", underline = TRUE),
    # default starting page
    selected = ptext$x_same_ti,
    # add custom title and logo
    title = app_custom_title(),
    # add version and (c) at bottom
    app_footer(text = "v1.1.3 - © 2026 Serge Zaugg"),

    #  pages
    pages_ui_module(
      id = "x_same",
      const_x = TRUE, betas_a = c(-8, 8, -8, 8), betas_b = c(-8, 8, -8, 8),
      title = ptext$x_same_ti, text = ptext$x_same_tx
    ),
    pages_ui_module(
      id = "x_uneq",
      const_x = TRUE, betas_a = c(-8, 8, -8, 8), betas_b = c(-8, 8, -8, 8),
      title = ptext$x_uneq_ti, text = ptext$x_uneq_tx
    ),
    pages_ui_module(
      id = "simpso",
      const_x = TRUE, betas_a = c(-8, -2, -8, -6), betas_b = c(2, 8, -8, -6),
      title = ptext$simpso_ti, text = ptext$simpso_tx
    ),
    pages_ui_module(
      id = "x_free",
      const_x = FALSE, betas_a = c(-8, 8, -8, 8), betas_b = c(-8, 8, -8, 8),
      title = ptext$x_free_ti, text = ptext$x_free_tx
    ),
    page_summary,
    page_about,
    # elements right of navbar
    nav_spacer(),
    nav_item(
      tags$span(
        style = "display: inline-flex; align-items: center; gap: 10px;",
        tags$span("Theme")
      )
    ),
    nav_item(input_dark_mode(mode = "dark")),
  )
)

#-----------------------------
# Define server processing
server <- function(input, output, session) {
  pages_server_module("x_free")
  pages_server_module("x_same", x_vals_a = c(-0.5, 0.5), x_vals_b = c(-0.5, 0.5))
  pages_server_module("x_uneq", x_vals_a = c(-0.5, 0.2), x_vals_b = c(-0.2, 0.5))
  pages_server_module("simpso", x_vals_a = c(-0.5, 0.2), x_vals_b = c(-0.2, 0.5))
}

#-----------------------------
# create Shiny app object
shinyApp(ui, server)
