# Chapter 3: Data Transformation -----------------
# R for Data Science (2nd Edition)
# Student: Bilal Muhammed

# Load required packages -------------------------

library(tidyverse)
library(nycflights13)

# Exercise 3.2.5 ---------------------------------
# Question 1:
# Find flights arriving at least two hours late.

late_flights <- flights |>
  filter(arr_delay >= 120)

# Display the first six observations.

head(late_flights)
