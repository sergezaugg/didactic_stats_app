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


# renv::deactivate()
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
# styler::style_file("src/pages_ui_module.R")



