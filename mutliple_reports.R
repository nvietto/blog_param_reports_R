# we'll use this to create multiple report using our param
library(quarto)

offenses <- read.csv("data.csv") |> 
  distinct(offense_group) |> 
  pull(offense_group)


for(i in offenses) {
  
  quarto_render(
    input = "individual_report.qmd",
    execute_params = list(offense_group = i),
    output_file = str_glue("report_{str_replace_all(i, '[^a-z]+', '_')}.html")
  )
  
}  
