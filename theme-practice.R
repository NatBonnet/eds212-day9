library(tidyverse)
library(palmerpenguins)

source(here::here("my_ggplot_themes.R"))

ggplot(penguins, aes(x = flipper_length_mm, y = body_mass_g))+
  geom_point(aes(color = species))+
  labs(x = "flipper length (mm)", y = "body mass (g)", 
       title = "Palmer Penguins Body Sizes")+
  my_theme()
