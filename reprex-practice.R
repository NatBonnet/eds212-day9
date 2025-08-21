library(tidyverse)
library(palmerpenguins)
library(reprex)


#wrote a ton of other code

#at the end I wnat to plot my results
ggplot(data = penguins, x = flipper_length_mm, y= body_mass_g)+
  geom_point()

#say you can't figure out that you are forgetting aes()
#create reprex

#imagine that you have a bunch of data other people can't access and its huge so you don't want to send it

#create data to include in reprex- subset penguins so you only have the data you need for this example

penguins_subset <- penguins |> select(flipper_length_mm, body_mass_g) |>
  slice_head(n=5) #only including the first 5 rows

#check that this subset throws the same error so that someone else will get the same one

datapasta::df_paste(penguins_subset)
data.frame(
  flipper_length_mm = c(181L, 186L, 195L, NA, 193L),
        body_mass_g = c(3750L, 3800L, 3250L, NA, 3450L)
)#adds lines of code directly into the script to create that data frame so they don't have to load the library or anything


## CREATE REPREX

library(tidyverse)

penguins <- data.frame(
  flipper_length_mm = c(181L, 186L, 195L, NA, 193L),
  body_mass_g = c(3750L, 3800L, 3250L, NA, 3450L)


  ggplot(data = penguins, x = flipper_length_mm, y= body_mass_g)+
    geom_point()
  
  

cars <- mtcars |>
  select(mpg, gear, carb) |>
  filter(str_detect(pattern = "Mazda"))

cars_subset <- cars |> 
  select(mpg, gear, carb)|>
  slice_head(n=5)

datapasta::df_paste(cars_subset)
data.frame(
   row.names = c("Mazda RX4","Mazda RX4 Wag","Datsun 710",
                 "Hornet 4 Drive","Hornet Sportabout","Valiant","Duster 360",
                 "Merc 240D","Merc 230","Merc 280","Merc 280C",
                 "Merc 450SE","Merc 450SL","Merc 450SLC","Cadillac Fleetwood",
                 "Lincoln Continental","Chrysler Imperial","Fiat 128","Honda Civic",
                 "Toyota Corolla","Toyota Corona","Dodge Challenger",
                 "AMC Javelin","Camaro Z28","Pontiac Firebird","Fiat X1-9",
                 "Porsche 914-2","Lotus Europa","Ford Pantera L","Ferrari Dino",
                 "Maserati Bora","Volvo 142E"),
         mpg = c(21,21,22.8,21.4,18.7,18.1,14.3,24.4,
                 22.8,19.2,17.8,16.4,17.3,15.2,10.4,10.4,14.7,32.4,
                 30.4,33.9,21.5,15.5,15.2,13.3,19.2,27.3,26,30.4,15.8,
                 19.7,15,21.4),
        gear = c(4,4,4,3,3,3,3,4,4,4,4,3,3,3,3,
                 3,3,4,4,4,3,3,3,3,3,4,5,5,5,5,5,4),
        carb = c(4,4,1,1,2,1,4,2,2,4,4,3,3,3,4,
                 4,4,1,2,1,1,2,2,4,2,1,2,2,4,6,8,2)
)


##reprex
library(tidyverse)

cars <- data.frame(
  row.names = c("Mazda RX4","Mazda RX4 Wag","Datsun 710",
                "Hornet 4 Drive","Hornet Sportabout","Valiant","Duster 360",
                "Merc 240D","Merc 230","Merc 280","Merc 280C",
                "Merc 450SE","Merc 450SL","Merc 450SLC","Cadillac Fleetwood",
                "Lincoln Continental","Chrysler Imperial","Fiat 128","Honda Civic",
                "Toyota Corolla","Toyota Corona","Dodge Challenger",
                "AMC Javelin","Camaro Z28","Pontiac Firebird","Fiat X1-9",
                "Porsche 914-2","Lotus Europa","Ford Pantera L","Ferrari Dino",
                "Maserati Bora","Volvo 142E"),
  mpg = c(21,21,22.8,21.4,18.7,18.1,14.3,24.4,
          22.8,19.2,17.8,16.4,17.3,15.2,10.4,10.4,14.7,32.4,
          30.4,33.9,21.5,15.5,15.2,13.3,19.2,27.3,26,30.4,15.8,
          19.7,15,21.4),
  gear = c(4,4,4,3,3,3,3,4,4,4,4,3,3,3,3,
           3,3,4,4,4,3,3,3,3,3,4,5,5,5,5,5,4),
  carb = c(4,4,1,1,2,1,4,2,2,4,4,3,3,3,4,
           4,4,1,2,1,1,2,2,4,2,1,2,2,4,6,8,2)
)

cars <- mtcars |>
  select(mpg, gear, carb) |>
  filter(str_detect(pattern = "Mazda"))


``` r
library(tidyverse)
data.frame(
  row.names = c("Mazda RX4","Mazda RX4 Wag",
                "Datsun 710","Hornet 4 Drive",
                "Hornet Sportabout"),
  mpg = c(21, 21, 22.8, 21.4, 18.7),
  cyl = c(6, 6, 4, 6, 8),
  disp = c(160, 160, 108, 258, 360),
  hp = c(110, 110, 93, 110, 175),
  drat = c(3.9, 3.9, 3.85, 3.08, 3.15),
  wt = c(2.62, 2.875, 2.32, 3.215, 3.44),
  qsec = c(16.46, 17.02, 18.61, 19.44, 17.02),
  vs = c(0, 0, 1, 1, 0),
  am = c(1, 1, 1, 0, 0),
  gear = c(4, 4, 4, 3, 3),
  carb = c(4, 4, 1, 1, 2)
)
#>                    mpg cyl disp  hp drat    wt  qsec vs am gear carb
#> Mazda RX4         21.0   6  160 110 3.90 2.620 16.46  0  1    4    4
#> Mazda RX4 Wag     21.0   6  160 110 3.90 2.875 17.02  0  1    4    4
#> Datsun 710        22.8   4  108  93 3.85 2.320 18.61  1  1    4    1
#> Hornet 4 Drive    21.4   6  258 110 3.08 3.215 19.44  1  0    3    1
#> Hornet Sportabout 18.7   8  360 175 3.15 3.440 17.02  0  0    3    2
mtcars_sum <- mtcars %>%
  select(mpg, gear, wt) %>%
  group_by(cyl) %>%
  summarize(count_cyl = n(),
            mpg_av = mean(mpg),
            wt_av = mean(weight))
#> Error in `group_by()`:
#> ! Must group by variables found in `.data`.
#> :heavy_multiplication_x: Column `cyl` is not found.
```
<sup>Created on 2025-08-21 with [reprex v2.1.1](https://reprex.tidyverse.org)</sup>