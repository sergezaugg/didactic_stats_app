# ---------------------------
# Description : sandbox to draft code pieces
# Author : Serge Zaugg
# ---------------------------


renv::status() # Check whether lockfile and library are synchronised
renv::snapshot() # Update renv.lock (uses static code analysis, not the packages currently loaded)
renv::restore() # Restore packages from renv.lock

renv::update()

renv::settings$ignored.packages(c("testthat", "shinytest2"))
renv::snapshot()

# check
lock <- renv::lockfile_read("renv.lock")
c(
  tidyverse = "tidyverse" %in% names(lock$Packages),
  testthat = "testthat" %in% names(lock$Packages),
  shinytest2 = "shinytest2" %in% names(lock$Packages)
)


renv::rebuild()

renv::install("ragg")
renv::snapshot()
lock <- renv::lockfile_read("renv.lock")
"ragg" %in% names(lock$Packages)





# renv::clean()
# renv::init()
# renv::activate()
# renv::deactivate()

# renv::install("testthat")
# renv::install("shinytest2")
# renv::remove("testthat")
# renv::remove("shinytest2")


# ---------------------------
# install.packages("styler")
styler::style_dir(path = ".", filetype = "R")
# styler::style_file("pages/page_x_same.R")
# styler::style_file("pages/page_x_free.R")
# styler::style_file("pages/page_x_uneq.R")
# styler::style_file("src/utils_plots.R")
# styler::style_file("src/utils_ui.R")
# styler::style_file("src/utils_ui.R")
# styler::style_file("pages/text_for_pages.R")
# styler::style_file("pages/page_summary.R")
# styler::style_file("src/pages_ui_module.R")
