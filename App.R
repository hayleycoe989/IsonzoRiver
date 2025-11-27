## Load packages ----


library(shiny)
library(leaflet)
library(sf)
library(raster)
library(ggplot2)
library(ggiraph)
library(RColorBrewer)
library(terra)
library(leafem)
library(dbscan)
library(raster)

options(shiny.maxRequestSize = 1000 * 1024^2)

source("Global.R")

source("UI.R")

ui <- navbarPage("Instream Largewood on the River Isonzo", id = 'nav',
                 tabPanel("Map",
                          div(class = "outer",
                              leafletOutput("Map", height = "calc(100vh - 70px)")
                              )
                 )
)

server <- function(input,output,session){
  output$Map <- renderLeaflet({
    
    leaflet() %>% 
      setView(lng=13.533545, lat=45.850065, zoom=11.3) %>%
      addProviderTiles (providers$OpenStreetMap, group = "Colour") %>%
      addPolylines(data = river, color = "blue", weight = 2, opacity = 0.8, group = "River") %>%
      addCircles(data = bridges,
                 color = "black",
                 fillColor="purple",
                 fillOpacity=0.8,
                 weight = 2,
                 radius = 50,
                 group = "Bridges") %>%
      addRasterImage(heatmap,
                     colors = pal_heatmap, 
                     opacity = 0.7, 
                     group = "Heatmap") %>%
      addLayersControl(
        baseGroups = c("Colour"),
        overlayGroups = c("River", "Bridges", "Nearest distance", "Large Wood", "Heatmap"),
        options = layersControlOptions(collapsed = FALSE)
      )
  })
  
  observe({
    leafletProxy("Map") %>%
      clearMarkers() %>%
      addCircleMarkers(data = lw_points,
                       fillColor = ~pal_clusters(clusters),
                       color = "black",
                       weight = 1,
                       radius = 5,
                       stroke = TRUE,
                       fillOpacity = 0.7,
                       popup = ~paste("<b>Type:</b>", as.character(LW_Type) , "<br><b>Cluster ID:</b>", cluster),
                       group = "Large Wood")
  })
}

shinyApp(ui,server)