# ---------------------------
# Description : test for CI workflow
# Author : Serge Zaugg
# testthat::test_file("tests/test-server-workflow.R")
# ---------------------------

library(testthat)
library(dplyr)
library(tibble)
library(ggplot2)

source("../src/utils_sim.R")
source("../src/utils_ui.R")
source("../src/utils_plots.R")

test_that("simulate_linear_data returns the expected data structure", {
  
  set.seed(123)
  
  par <- list(
    n = 30,
    xmin = -1,
    xmax = 1,
    b0 = 2,
    b1 = -4,
    sd_res = 1.2
  )
  
  df <- simulate_linear_data(par)
  
  expect_s3_class(df, "tbl_df")
  expect_equal(dim(df), c(30, 2))
  expect_named(df, c("predictor", "response"))
  
  expect_true(all(df$predictor >= par$xmin))
  expect_true(all(df$predictor <= par$xmax))
  expect_true(all(is.finite(df$response)))
  
})


test_that("simulate_linear_data follows the specified linear relationship", {
  
  set.seed(123)
  
  par <- list(
    n = 20,
    xmin = -1,
    xmax = 1,
    b0 = 2,
    b1 = -4,
    sd_res = 0
  )
  
  df <- simulate_linear_data(par)
  
  expect_equal(
    df$response,
    par$b0 + par$b1 * df$predictor
  )
  
})


test_that("combine_dfs_lin combines datasets and assigns groups", {
  
  set.seed(123)
  
  par_a <- list(
    n = 30, xmin = -1, xmax = 1,
    b0 = 2, b1 = -4, sd_res = 1.2
  )
  
  par_b <- list(
    n = 20, xmin = -1, xmax = 1,
    b0 = 3, b1 = 2, sd_res = 0.5
  )
  
  df <- combine_dfs_lin(par_a, par_b)
  
  expect_equal(nrow(df), 50)
  expect_named(df, c("predictor", "response", "group"))
  
  expect_true(is.factor(df$group))
  expect_setequal(levels(df$group), c("A", "B"))
  
  expect_equal(
    as.integer(table(df$group)),
    c(30, 20)
  )
  
})


test_that("get_t_table returns a correctly formatted coefficient table", {
  
  df <- data.frame(
    x = 1:10,
    y = 2 + 3 * (1:10) + rep(c(-1, 1), 5)
  )
  
  mod <- lm(y ~ x, data = df)
  
  tab <- get_t_table(mod)
  
  expect_s3_class(tab, "data.frame")
  
  expect_named(
    tab,
    c("Term", "Estimate", "Std. Error", "t value", "Pr(>|t|)")
  )
  
  expect_equal(tab$Term, c("(Intercept)", "x"))
  
  numeric_cols <- tab %>% select(where(is.numeric))
  
})


test_that("fit_regression_models returns all expected models and tables", {
  
  set.seed(123)
  
  par_a <- list(
    n = 30, xmin = -1, xmax = 1,
    b0 = 2, b1 = -4, sd_res = 1.2
  )
  
  par_b <- list(
    n = 20, xmin = -1, xmax = 1,
    b0 = 3, b1 = 2, sd_res = 0.5
  )
  
  df <- combine_dfs_lin(par_a, par_b)
  
  res <- fit_regression_models(df)
  
  expect_named(
    res,
    c("df_tables", "df_tab_conv", "models")
  )
  
  expect_named(res$models, paste0("m0", 1:5))
  expect_named(res$df_tables, paste0("m0", 1:5))
  expect_named(res$df_tab_conv, paste0("m0", 1:5))
  
  expect_true(all(
    vapply(res$models, inherits, logical(1), "lm")
  ))
  
  expect_true(all(
    vapply(res$df_tables, is.data.frame, logical(1))
  ))
  
})


test_that("re_organize_list reorganizes nested lists correctly", {
  
  x <- list(
    tables = list(m01 = 1, m02 = 2),
    plots  = list(m01 = 3, m02 = 4)
  )
  
  res <- re_organize_list(x)
  
  expect_named(res, c("m01", "m02"))
  
  expect_named(res$m01, c("tables", "plots"))
  expect_named(res$m02, c("tables", "plots"))
  
  expect_equal(res$m01$tables, 1)
  expect_equal(res$m01$plots, 3)
  
  expect_equal(res$m02$tables, 2)
  expect_equal(res$m02$plots, 4)
  
})


test_that("make_all_plots returns all expected ggplots", {
  
  set.seed(123)
  
  par_a <- list(
    n = 30, xmin = -1, xmax = 1,
    b0 = 2, b1 = -4, sd_res = 1.2
  )
  
  par_b <- list(
    n = 20, xmin = -1, xmax = 1,
    b0 = 3, b1 = 2, sd_res = 0.5
  )
  
  df <- combine_dfs_lin(par_a, par_b)
  models <- fit_regression_models(df)$models
  
  res <- make_all_plots(
    df = df,
    models = models,
    colo = TRUE
  )
  
  expect_named(res, c("df_plots", "df_res_plots"))
  
  expect_named(res$df_plots, paste0("m0", 1:5))
  expect_named(res$df_res_plots, paste0("m0", 1:5))
  
  expect_true(all(
    vapply(res$df_plots, inherits, logical(1), "ggplot")
  ))
  
  expect_true(all(
    vapply(res$df_res_plots, inherits, logical(1), "ggplot")
  ))
  
})





