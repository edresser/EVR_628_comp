################################################################################
# title
################################################################################
#
# Emerson Dresser
# ebd63@miami.edu
# 12/8/2026
#
# Visualizing Penguin Data 
#
################################################################################
# SET UP #######################################################################

## Load packages ---------------------------------------------------------------
library(tidyverse)

## Load data -------------------------------------------------------------------

data = penguins
penguins <- penguins


# VISUALIZE ####################################################################

## 1. Scatter plot of relationship between bill length and bill depth

bill_biometrics <- 
  ggplot(penguins, aes(x = bill_len, 
                       y = bill_dep, 
                       fill = species))+
  geom_point(shape = 21, size = 2)+
  labs(x = "Bill Length",
       y = "Bill Depth",
       fill = "Species",
       title = "Bill Biometrics")+
  theme_bw()


## 2. Bar chart showing n per island by species 

sample_sizes <- 
  ggplot(penguins, aes(x = island, fill = species))+
  geom_bar(color = "black")+
  labs(x = "Island",
       y = "Count", 
       fill = "Species", 
       title = " Sample Size per Island")+
  theme_bw()


# EXPORT #######################################################################

# save biometrics to figures folder 

ggsave(plot = bill_biometrics, 
       filename = "figures/bill_biometrics.png",
       width = 6, 
       height = 4)


# save sample size plot to figures folder 

ggsave(plot = sample_sizes, 
       filename = "figures/sample_sizes.png",
       width = 6, 
       height = 4)
