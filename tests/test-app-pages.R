# ---------------------------
# Description : per-pages smoke test
# Author : Serge Zaugg
# testthat::test_dir("tests")
# testthat::test_file("tests/test-app-pages.R")
# ---------------------------

# load packages
library(dplyr)
library(tibble)
library(ggplot2)
library(shiny)
library(bslib)
library(thematic)
source("../src/text_for_pages.R")


test_that("Test if all interactive pages load", {
  
  app <- shinytest2::AppDriver$new(
    app_dir = testthat::test_path(".."),
    # app_dir = ".",
    name = "smoke-test"
  )
  
  on.exit(app$stop(), add = TRUE)
  
  pages <- c(
    ptext$x_same_ti,
    ptext$x_uneq_ti,
    ptext$simpso_ti,
    ptext$x_free_ti
  )
  
  for (page in pages) {
    
    app$set_inputs(main_nav = page, wait_ = FALSE)
    app$wait_for_idle()
    
    n_errors <- app$get_js(
      "document.querySelectorAll('.shiny-output-error').length"
    )
    
    expect_equal(n_errors, 0,
      info = paste("Shiny output error on page:", page)
    )
    
    print(paste("Tested page:", page, "n_errors:", n_errors))
 
  }
  
})


