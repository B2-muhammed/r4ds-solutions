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

# ============================================================
# Chapter 3: Data Transformation
# Section 3.2.5: Exercises
# Questions 7–11
# Student: Bilal Muhammed
# ============================================================


# Question 7 -------------------------------------
# Find flights with the longest departure delays.

longest_departure_delays <- flights |>
  arrange(desc(dep_delay))

head(longest_departure_delays)


# Question 8 -------------------------------------
# Find flights that departed earliest in the morning.

earliest_departures <- flights |>
  filter(!is.na(dep_time)) |>
  arrange(dep_time)

head(earliest_departures)


# Question 9 -------------------------------------
# Find the fastest flights.
# Calculate speed in miles per hour.

fastest_flights <- flights |>
  filter(!is.na(air_time), air_time > 0) |>
  mutate(
    speed_mph = distance / air_time * 60
  ) |>
  arrange(desc(speed_mph))

head(fastest_flights)


# Question 10 ------------------------------------
# Check whether there was a flight on every
# day of 2013.

daily_flights <- flights |>
  group_by(year, month, day) |>
  summarize(
    total_flights = n(),
    .groups = "drop"
  )

# Count the number of unique dates.

number_of_days <- nrow(daily_flights)

print(number_of_days)

# Check whether all 365 days are represented.

number_of_days == 365


# Question 11 ------------------------------------
# Find flights that travelled the farthest
# and the shortest distances.

# Farthest flights.

farthest_flights <- flights |>
  arrange(desc(distance))

head(farthest_flights)


# Shortest flights.

shortest_flights <- flights |>
  arrange(distance)

head(shortest_flights)


# Question 12 ------------------------------------
# Does the order of filter() and arrange() matter?

# Method 1: Filter first, then arrange.

method_1 <- flights |>
  filter(dest == "IAH") |>
  arrange(desc(dep_delay))

# Method 2: Arrange first, then filter.

method_2 <- flights |>
  arrange(desc(dep_delay)) |>
  filter(dest == "IAH")

# Compare the results.

identical(method_1, method_2)



