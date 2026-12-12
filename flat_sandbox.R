# ---------------------------
# Description : sandbox to draft code pieces
# Author : Serge Zaugg
# 




# renv cheatsheet
# renv::init()
# renv::status()   # Check whether lockfile and library are synchronised
# renv::snapshot() # Update renv.lock (uses static code analysis, not the packages currently loaded)
# renv::activate()
# renv::restore()  # Restore packages from renv.lock
# renv::install("testthat")
# renv::install("shinytest2")
# renv::remove("testthat")
# renv::remove("shinytest2")
# renv::clean()
# renv::snapshot()


# renv::settings$ignored.packages(c("testthat", "shinytest2"))
# renv::snapshot()



lock <- renv::lockfile_read("renv.lock")
c(
  tidyverse = "tidyverse" %in% names(lock$Packages),
  ragg = "ragg" %in% names(lock$Packages),
  testthat = "testthat" %in% names(lock$Packages),
  shinytest2 = "shinytest2" %in% names(lock$Packages)
)







# renv cheatsheet
# renv::init()
# renv::status()   # Check whether lockfile and library are synchronised
# renv::snapshot() # Update renv.lock (uses static code analysis, not the packages currently loaded)
# renv::activate()
# renv::restore()  # Restore packages from renv.lock
# ---------------------------

# install.packages("styler")
# styler::style_file("pages/page_x_same.R")
# styler::style_file("pages/page_x_free.R")
# styler::style_file("pages/page_x_uneq.R")
# styler::style_file("src/utils_plots.R")
# styler::style_file("src/utils_ui.R")
# styler::style_file("src/utils_ui.R")
# styler::style_file("pages/text_for_pages.R")
# styler::style_file("pages/page_summary.R")

source("src/utils_sim.R")
source("src/utils_plots.R")
library(tidyverse)

# (1) get input from user
par_x_free_a <- list(n = 100,xmin = 1,xmax = 2,b0 = 0,b1 = -1,sd_res = 0.1)
par_x_free_b <- list(n = 100,xmin = 1,xmax = 2,b0 = 0,b1 = 1,sd_res = 0.1)

# simulate data
df_all_x_free    <- combine_dfs_lin(par_x_free_a, par_x_free_b)
 
# computation
li_items1 <- fit_regression_models(df = df_all_x_free)
li_models <- re_organize_list(li = li_items1)
li_items2 <- make_all_plots(df = df_all_x_free, models = li_items1$models, colo = FALSE)
li_plots <- re_organize_list(li = li_items2)

li_models %>% names()
li_plots %>% names()

li_models[["m01"]] %>% names()
li_plots[["m01"]] %>% names()


