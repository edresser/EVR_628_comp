################################################################################
# title
################################################################################
#
# Emerson Dresser
# ebd63@miami.edu
# date
#
# Extra Credit 
#
################################################################################


# SET UP #######################################################################

## Load packages ---------------------------------------------------------------

library(tidyverse)

## Load data -------------------------------------------------------------------
data = penguins

penguins <- penguins

head(penguins)
# PROCESSING ###################################################################

#1. which island has the heavbiest penguins

penguins |> 
  group_by(island) |> 
  summarize(mean_body = mean(body_mass, 
                             na.rm=TRUE,
                             .groups = "drop")) |> 
  filter(mean_body == max(mean_body))


# Biscoe with mean amss of 4716 



# 2. how many habve missing info for sex 

sum(is.na(penguins$sex))

# 11 are missign sex info

# 3. look at doc for knitter::kable() build markdown tablel from data in task 4. 

library(knitr)

bodymass_table <- 
  penguins |> 
  group_by(species, island) |> 
  summarize(mean_mass = mean(body_mass), 
            .groups = "drop") |> 
  pivot_wider(id_cols = species,
              names_from = island,
              values_from = mean_mass)

bodymass_table


kable(bodymass_table)

# 4. Build boxplot showing distro of bill depths across islands and species 

p <- ggplot(penguins, aes(x = island, y = bill_dep, fill = species))+
         geom_boxplot()+
  labs(x = "Islands",
       y = "Bill Depth",
       fill = "Species",
       title = " Distribution of Bill depth across islands")+
  theme_bw()


# EXPORT #######################################################################


ggsave(plot = p, 
       filename = "figures/boxplot.png")

