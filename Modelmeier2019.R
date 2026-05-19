# =============================================================================
# Modelmeier2019.R
# =============================================================================
# Analysis of trophallaxis social networks in ant colonies
#
# Reference:
#   Modlmeier, A. P., et al. (2019). Social network plasticity and disease
#   dynamics in ant colonies.
#   [Refer to the original publication for full citation details.]
#
# Description:
#   This script constructs a weighted trophallaxis (mouth-to-mouth feeding)
#   interaction network for an ant colony using igraph. It computes key
#   network metrics including degree and strength-weighted assortativity.
#   A random network null model is generated (100 iterations) by reshuffling
#   edges and weights to produce a null distribution for assortativity,
#   allowing comparison of the observed network structure against chance.
#
# Dependencies:
#   - dplyr   : Data frame manipulation
#   - igraph  : Network analysis and graph computation
#
# Data files:
#   - Colony_3_trophallaxis_final.csv : Trophallaxis interaction data for
#                                        Colony 3 (edge list format with
#                                        interaction weights)
#
# =============================================================================

setwd("~/Downloads/Modlmeier2019")
library(dplyr)
library(igraph)
df <- read.csv('Colony_3_trophallaxis_final.csv', sep=",")
#df <- df %>% rename(weight = V3)
df <- df[,2:5]
g <- graph_from_data_frame(df, directed = FALSE)
degree(g, v = V(g))
#global_efficiency(g, weights = E(g)$weight, directed = FALSE)
#transitivity(g, weight = E(g)$weight)
assortativity(g, values = strength(g), directed = T)
#cluster_louvain(g, weights = NULL, resolution = 1)
#clustering_coeffs <- weighted_clustering_coefficient(g)
#clustering_coeffs

for(i in 1:100){
  # Extract number of nodes, edges, and weights
  num_nodes <- vcount(g)
  num_edges <- ecount(g)
  weights <- E(g)$weight  # Store the original weights
  
  # Generate a new random set of edges
  new_edges <- t(sapply(1:num_edges, function(x) sample(1:num_nodes, 2, replace = FALSE)))
  
  # Create a new graph with the randomly generated edges
  g_random <- graph_from_edgelist(new_edges, directed = TRUE)
  
  # Assign shuffled weights to the new edges
  E(g_random)$weight <- sample(weights)  # Shuffle weights
  #print(global_efficiency(g_random, weights = E(g_random)$weight, directed = FALSE))
  #print(transitivity(g_random, weight = E(g_random)$weight))
  print(assortativity(g_random, values = strength(g_random), directed = T))
}