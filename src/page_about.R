# ---------------------------
# Description : text only page
# Author : Serge Zaugg
# ---------------------------

page_about <- tabPanel(
  "About",
  fluidRow(
    column(
      width = 4,
      div(
        h5("Background"),
        tags$hr(class = "divider-custom"),
        class = "panel-custom",
        tags$p("
          Linear regression is one of the most versatile tools in data analysis, 
          covering everything from simple t-tests to complex multiple regression models.
          Working as a statistician, I was often asked to explain how regression 
          works to people without statistical background ...
          but of course in '3 minutes' because everyone is 'ultra busy'.
          I would then draw some ugly sketches on a sheet of paper, which was sometimes more confusing than useful.
          This app fills the gap by providing interactive explanatory material.
          ")
      )
    ),
    column(
      width = 4,
      div(
        h5("Objective"),
        tags$hr(class = "divider-custom"),
        class = "panel-custom",
        tags$p("
          This app provides interactive and intuitive exploration of the mechanics of regression.
          It can be used to demonstrate the strengths and limitations of linear regression.
          "),
        tags$p("
          Users can generate simulated datasets with different underlying structures,
          involving one grouping variable and one continuous predictor.
          They can fit and compare regression models of varying complexity,
          assessing their suitability for each scenario through visualizations and summary tables.
          "),
        tags$p("
          The app's aim is didactic and therefore it is intentionally kept simple with one
          grouping variable and one continuous predictor and a fixed range of parameters.
          "),
        tags$p("
          In addition, the app helps build statistical intuition by simulating repeated studies, allowing users to explore 
          how a particular regression model behaves across multiple realizations of the same experiment/study.
          "),
      )
    ),
    column(
      width = 4,
      div(
        h5("Author"),
        tags$hr(class = "divider-custom"),
        class = "panel-custom",
        tags$p(
          "Serge Zaugg (",
          tags$a("GitHub",
            href = "https://github.com/sergezaugg",
            target = "_blank"
          ),
          ")"
        )
      )
    )
  )
)
