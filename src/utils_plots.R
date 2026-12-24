# ---------------------------
# Description : function that render ggplots
# Author : Serge Zaugg
# ---------------------------

# Global categorical palette
app_palette <- c(
  "A" = "#ff9900",
  "B" = "#0088ee",
  "C" = "#A4009B",
  "D" = "#009A5B"
)

# Reusable ggplot scale
scale_colour_app <- function(...) {
  scale_colour_manual(values = app_palette, ...)
}


# ---------------------------
# main plot functions

# scatter plot
make_data_scatterplot <- function(x, df_lines, colo = FALSE) {
  
  fig <- ggplot(x) +
    theme(panel.grid = element_blank()) 
    
  if (colo) {
    # intentional code error to test it tests work ;-)
    # 44=caca
    
    fig <- fig + geom_point(aes(x = predictor, y = response, color = group))
    fig <- fig + labs(x = "Predictor", y = "Response", group = "Group")
    fig <- fig + geom_abline(data = df_lines,
      aes(intercept = intercept, slope = slope), linewidth = 1) +
      scale_colour_app()
    fig <- fig + theme(plot.margin = margin(t = 5, r = 5, b = 5, l = 5))
  } else {
    fig <- fig + geom_point(aes(x = predictor, y = response)) 
    fig <- fig + labs(x = "Predictor", y = "Response")
    fig <- fig + geom_abline(data = df_lines,
      aes(intercept = intercept, slope = slope), linewidth = 1)
    fig <- fig + theme(plot.margin = margin(t = 5, r = 56, b = 5, l = 5))
  }

  return(fig)
  
}

# scatter plot of residuals
make_residuals_plot <- function(df, res, colo = FALSE) {
  fig <- ggplot(df) + 
    theme(panel.grid = element_blank()) 

  if (colo) {
    fig <- fig +
      geom_point(aes(x = predictor, y = res, color = group) ) +
      labs(x = "Predictor", y = "Residuals", group = "Group") +
      scale_colour_app()
    fig <- fig + theme(plot.margin = margin(t = 5, r = 5, b = 5, l = 5))
  } else {
    fig <- fig +  
      geom_point(aes(x = predictor, y = res)) +
      labs(x = "Predictor", y = "Residuals") 
    fig <- fig + theme(plot.margin = margin(t = 5, r = 56, b = 5, l = 5))
  }
  
  fig <- fig + geom_hline(yintercept = 0,linetype = "dashed")
  return(fig)
}
