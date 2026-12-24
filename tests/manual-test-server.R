# ---------------------------
# Description : manually run server code step-by-step
# Author : Serge Zaugg
# ---------------------------

library(dplyr)
library(tibble)
library(ggplot2)

source("src/utils_sim.R")
source("src/utils_ui.R")
source("src/utils_plots.R")

# ---------------------------
# (1) get input from user
par_a <- list(
  n      = as.integer(30),
  xmin   = as.numeric(-1),
  xmax   = as.numeric(1),
  b0     = as.numeric(2),
  b1     = as.numeric(-4),
  sd_res = as.numeric(1.2)
)

par_b <- list(
  n      = as.integer(20),
  xmin   = as.numeric(-1),
  xmax   = as.numeric(1),
  b0     = as.numeric(2),
  b1     = as.numeric(-4),
  sd_res = as.numeric(1.2)
)

# simulate data
df_sim_data <- combine_dfs_lin(par_a, par_b)
dim(df_sim_data)

# fit models 
li_models_by_obj_type <- fit_regression_models(df = df_sim_data)
names(li_models_by_obj_type)

li_models_by_obj_type$df_tables

# put model at first level of list
li_models_by_modeltype <- re_organize_list(li_models_by_obj_type)
names(li_models_by_modeltype)

# create ggplots 
li_plots_by_obj_type <- make_all_plots(
  df = df_sim_data, 
  models = li_models_by_obj_type[["models"]], 
  colo = TRUE
)
names(li_plots_by_obj_type)

# put model at first level of list
li_plots_by_model_type <- re_organize_list(li_plots_by_obj_type)
names(li_plots_by_model_type)



li_plots_by_model_type$m03$df_plots



