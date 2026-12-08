################################################################################
# Penguin Biometrics
################################################################################
#
# Emerson Dresser
# ebd63@miami.edu
# 12/8/2026
#
# Description
# comprehensive Exam
################################################################################


# SET UP #######################################################################

## Load packages ---------------------------------------------------------------

library(tidyverse)

## Load data -------------------------------------------------------------------
data = penguins
penguins <- penguins

# PROCESSING ###################################################################

####  Task 2. 

## 1. Which species had the most observations? 

penguins |> 
  group_by(species) |> 
  summarize(n = n(), 
            .groups = "drop") |> 
  filter(n == max(n))

# Adelie had the most observation at 152

## 2. on average, which species has the longest fliipers? 


penguins |> 
  group_by(species) |> 
  summarize(mean_flip = mean(flipper_len, 
                             na.rm = TRUE),
            .groups = "drop") |> 
  filter(mean_flip == max(mean_flip))

# Gentoo has the longest average flipper length at 217

## 3. On average, which penguins have the shortest bill? 

penguins |> 
  group_by(species) |> 
  summarize(short_bill = mean(bill_len, 
                              na.rm = TRUE),
            .groups = "drop") |> 
  filter(short_bill == min(short_bill))

# Adelie has the shortest bill at 38.8

## 4. Waht is the average weight of a male Adelie penguin? 

penguins |> 
  drop_na(sex, body_mass) |> 
  group_by(species, sex) |> 
  summarize(mean_weight = mean(body_mass), 
            .groups = "drop") |> 
  filter(species == "Adelie" & sex == "male")
  

# Average weight of a male Adelie penguin is 4043 

## 5. Waht is the average bill length of a Gentoo penguin from Biscoe island? 

penguins |> 
  group_by(species,island) |> 
  summarize(mean_bill = mean(bill_len, 
                             na.rm = TRUE),
            .groups = "drop") |> 
  filter(species == "Gentoo")

# Average bill length of a Gentoo Penguin from Biscoe is 47.5
