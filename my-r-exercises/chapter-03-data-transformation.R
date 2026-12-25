# Chapter 3: Data Transformation -----------------
# R for Data Science (2nd Edition)
# Student: Bilal Muhammed

# Load required packages -------------------------

library(tidyverse)
library(nycflights13)


# Exercise 3.2.5 ---------------------------------

# Question 1 -------------------------------------
# Find flights arriving at least two hours late.

late_flights <- flights |>
  filter(arr_delay >= 120)

# Display the first six observations.

head(late_flights)


# Question 2 -------------------------------------
# Find flights that flew to Houston (IAH or HOU).

houston_flights <- flights |>
  filter(dest %in% c("IAH", "HOU"))

# Display the first six observations.

head(houston_flights)

# Question 3 -------------------------------------
# Find flights operated by United, American,
# or Delta Airlines.

selected_airlines <- flights |>
  filter(carrier %in% c("UA", "AA", "DL"))

# Display the first six observations.

head(selected_airlines)

# Question 4 -------------------------------------
# Find flights departing during summer
# (July, August, and September).

summer_flights <- flights |>
  filter(month %in% c(7, 8, 9))

# Display the first six observations.

head(summer_flights)

# Question 5 -------------------------------------
# Find flights that arrived more than two hours
# late but did not depart late.

late_arrival_on_time_departure <- flights |>
  filter(
    arr_delay > 120,
    dep_delay <= 0
  )

# Display the first six observations.

head(late_arrival_on_time_departure)

# Question 6 -------------------------------------
# Find flights delayed by at least one hour
# that made up more than 30 minutes in flight.

recovered_time_flights <- flights |>
  filter(
    dep_delay >= 60,
    dep_delay - arr_delay > 30
  )

# Display the first six observations.

head(recovered_time_flights)


