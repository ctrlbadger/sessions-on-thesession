library(tidyverse)
library(here)
library(leaflet)


url = "https://raw.githubusercontent.com/adactio/TheSession-data/main/csv/sessions.csv"

download.file(url, here::here("raw", "sessions.csv"), method = "curl", mode="wb")

sessions <- read_csv(here::here("raw", "sessions.csv"))

sessions |> summary()

m <- leaflet(sessions) |>
  addTiles() |>
  addMarkers(
    ~longitude,
    ~latitude,
    popup = ~paste0(
      "<strong><a href='https://thesession.org/sessions/", id, "'>", name, "</a></strong><br/>",
      address, "<br/>",
      town, ", ", area, ", ", country, "<br/>",
      "Created: ", date
    ),
    clusterOptions = markerClusterOptions()
  )

dir.create(here::here("docs"), showWarnings = FALSE, recursive = TRUE)
htmlwidgets::saveWidget(m, file = here::here("docs", "index.html"), selfcontained = TRUE)
