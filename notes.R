
rm(list = ls())

library(stringdist)
library(plotly)

words <- c(
  "cat",
  "cats",
  "cut",
  "cute",
  "hammer",
  "hammers",
  "dog",
  "dig",
  "fog",
  "frog"
)

strings <- words

distance_matrix <- stringdistmatrix(strings, method = "lv")

# 2-d mapping

mds_result <- cmdscale(distance_matrix, k=2)
mds <- data.frame(x = as.numeric(scale(mds_result[,1])), y = as.numeric(scale(mds_result[,2])))
mds$label <- strings

plot(mds$x, mds$y, type = "n")
text(mds$x, mds$y, labels = mds$label)




# 3-d mapping

mds_result <- cmdscale(distance_matrix, k=3)
mds <- data.frame(x = as.numeric(scale(mds_result[,1])), y = as.numeric(scale(mds_result[,2])), z = as.numeric(scale(mds_result[,3])))
mds$label <- strings

## ---------- interactive 3D plot (plotly) ----------

p <- plot_ly(
  data = mds,
  x = ~x,
  y = ~y,
  z = ~z,
  type = "scatter3d",
  mode = "text",        # draw only text, no markers
  text = ~label,
  textposition = "middle center"
) %>%
  layout(
    title = "3D MDS of letters (Levenshtein distance)",
    scene = list(
      xaxis = list(title = "Dimension 1"),
      yaxis = list(title = "Dimension 2"),
      zaxis = list(title = "Dimension 3")
    )
  )

p

