################################################################################
# title
################################################################################
#
# Emerson Dresser
# ebd63@miami.edu
# date
#
# Reshaping Data (task 4)
#
################################################################################


# SET UP #######################################################################

## Load packages ---------------------------------------------------------------

library(tidyverse)

## Load data -------------------------------------------------------------------

data = penguins 
penguins <- penguins

# PROCESSING ###################################################################

# Task 4 create a table that contains species, island, average body mass 


bodymass_table <- 
  penguins |> 
  group_by(species, island) |> 
  summarize(mean_mass = mean(body_mass), 
            .groups = "drop") |> 
  pivot_wider(id_cols = species,
              names_from = island,
              values_from = mean_mass)

bodymass_table


