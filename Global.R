#################################################################
##           Practical 6 for GEOM184 - Open Source GIS         ##
##                      14/11/2025                             ##
##                  Creating a ShinyApp                        ##
##                        Global.R                             ##
##        code by Diego Panici (d.panici@exeter.ac.uk)         ##
#################################################################


# G1 Load large wood, river, and bridge data ----
lw_points <- st_read("LargeWood.shp")
river <- st_read("RiverIsonzo.shp")
bridges <- st_read("BridgesIsonzo.shp")

#Convert vectors to CRS 4326
lw_points <- st_transform(lw_points, crs = 4326)
river <- st_transform(river, crs = 4326)
bridges <- st_transform(bridges, crs = 4326)

lw_coords <- st_coordinates(lw_points)
clusters <- dbscan(lw_coords, eps = 2000, minPts = 3)
lw_points$cluster <- as.factor(clusters$cluster)



# Dynamically generate colours based on number of unique clusters
num_clusters <- length(unique(lw_points$cluster))
pal_clusters <- colorFactor(palette = colorRampPalette(brewer.pal(12, "Paired"))(num_clusters), domain = lw_points$cluster)

heatmap <- raster("LW_HM_Clip.tif")
heatmap <- projectRaster(heatmap, crs = st_crs(river)$proj4string)

pal_heatmap <- colorNumeric(palette = "inferno", domain = values(heatmap), na.color = "transparent")
