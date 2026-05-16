# =============================================================================
# Modelmeier2019.R
# =============================================================================
#
# Social interaction network analysis from insect colony trophallaxis data
#
# Citation:
#   Modlmeier, A. P., et al. (2019). Persistent interactions and temporal
#   dynamics in ant social networks. Behavioral Ecology and Sociobiology,
#   73, 66. https://doi.org/10.1007/s00265-019-2677-5
#
# Description:
#   This script constructs and analyzes social interaction networks from
#   ant colony trophallaxis data. It computes node degree and assortativity,
#   and uses randomization (100 iterations) to compare observed assortativity
#   against random graph null models.
#
# Dependencies:
#   - dplyr
#   - igraph
#
# Data files:
#   - Colony_3_trophallaxis_final.csv
#
# Additional analyses (commented out):
#   - global_efficiency
#   - transitivity
#   - cluster_louvain
#   - weighted_clustering_coefficient
#
# =============================================================================

library(dplyr)
library(igraph)

data<-read.csv("Colony_3_trophallaxis_final.csv")

g<-graph_from_data_frame(data,directed=FALSE)

degree(g)
assortativity(g,directed=FALSE)

random_assort<-replicate(100,{
  rg<-erdos.renyi.game(n=vcount(g),p.or.m=ecount(g),type="gnm",directed=FALSE)
  assortativity(rg,directed=FALSE)
})

mean(random_assort)
sd(random_assort)
