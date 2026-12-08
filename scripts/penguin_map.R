################################################################################
# title
################################################################################
#
# Emerson Dresser
# ebd63@miami.edu
# date
#
# Task 5, Penguin Map
#
################################################################################

# SET UP #######################################################################

## Load packages ---------------------------------------------------------------

library(tidyverse)
library(sf)
library(janitor)
library(rnaturalearth)


mapviewOptions(basemaps = "Esri.WorldGrayCanvas")

?rnaturalearth


## Load data -------------------------------------------------------------------

penguin_ranges <- read_sf("data/penguin_ranges.gpkg") |> 
  clean_names() |> 
  st_set_geometry("geom") |> 
  select(sci_name, legend, geom) |> 
  filter(sci_name == "Pygoscelis adeliae" & legend == "Extant (non-breeding)") 

countries <- ne_countries(scale = "large")



# PROCESSING ###################################################################

rough_map <- ggplot()+
  geom_sf(data = penguin_ranges, fill = "steelblue")+
  geom_sf(data = countries)+
  theme_bw()+
  labs(title = "Extant P. adeliae")


# EXPORT #######################################################################

ggsave(plot = rough_map,
       filename = "figures/penguin_map.png")
