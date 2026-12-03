# load libraries
library(readr)
library(dplyr)
library(lubridate)
library(tibbletime)

# read data
mobileGameDAU = read_csv("./20 Moving Target/mobile_game_dau.csv")

# calculate year and month
mobileGameDAU_1 = mobileGameDAU |>
  mutate(
    year = year(date),
    month = month(date, label = TRUE)
  )

# calculate monthly average
monthlyAverages = mobileGameDAU_1 |>
  summarise(
    monthlyAverage = mean(daily_active_users),
    .by = c(year, month)
  )

# calculate target
monthlyAverages_1 = monthlyAverages |>
  arrange(year, month) |>
  mutate(
    target = rollify(mean, 3)(lag(monthlyAverage)) * 1.05
  )

# calculate count of successful months
monthlyAverages_1 |>
  summarise(
    monthsMet = sum(monthlyAverage >= target, na.rm = TRUE),
    .by = year
  )
