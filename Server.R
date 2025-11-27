#################################################################
##           Practical 6 for GEOM184 - Open Source GIS         ##
##                      14/11/2025                             ##
##                  Creating a ShinyApp                        ##
##                       Server.R                              ##
##        code by Diego Panici (d.panici@exeter.ac.uk)         ##
#################################################################

# S1 Render leaflet map ----
# Leaflet map output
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



  