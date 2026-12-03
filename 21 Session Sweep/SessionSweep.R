# load libraries
library(readr)
library(dplyr)

# read data
webClickstream = read_csv("./21 Session Sweep/web_clickstream.csv")

# calculate Session IDs
webClickstreamSessions = webClickstream |>
  arrange(user_id, timestamp) |>
  mutate(
    diffMinutes = difftime(timestamp, lag(timestamp), units = 'mins'),
    sessionID = cumsum(row_number() == 1 | diffMinutes > 30),
    .by = user_id
  )

# users with more than 1 session
webClickstreamSessions |>
  filter(
    max(sessionID) > 1,
    .by = user_id
  ) |>
  summarise(
    users = n_distinct(user_id)
  )
