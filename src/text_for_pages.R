# ---------------------------
# Description : text to be used in pages
# Author : Serge Zaugg
# ---------------------------

ptext <- list(
  x_free_ti = "Unconstrained",
  x_free_tx = "Parameters for predictor distribution (x axis) can be set manually.",
  
  x_same_ti = "Randomized Experiment",
  x_same_tx = "Simulates experimental data where predictor (covariate) is evenly
  distributed across both groups via randomization.
  The predictor may have an association to response (you can set this via Slope) 
  and then adjusting for it (e.g. model M4) is generally adequate.",
  
  x_uneq_ti = "Observational Data",
  x_uneq_tx = "Simulates observational data where predictor (covariate)
  is un-evenly distributed across both groups.
  Predictor may have association to response (set this via Slope). 
  Failing to adjust for predictor (M2) can lead to biased estimate of the 
  between-group difference (groupB).
  Failing to adjust for group (M3) can lead to biased estimate of the 
  association.
  ",
  
  simpso_ti = "Simpson's Paradox",
  simpso_tx = "This is a special case of observational data known as Simpson's Paradox.
  Association to predictor is negative and group B is higher than A.
  M3 ignores groups and wrongly suggests a positive association.
  M4 & M5 include group and show negative association."
)
