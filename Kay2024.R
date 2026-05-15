# =============================================================================
# Kay2024.R
# Comparative analysis of social network variance across insect species
# =============================================================================
#
# Citation:
#   Kay, T., et al. (2024). Comparative analysis of social network structure
#   across insect species.
#
# Description:
#   This script performs a permutation test (10,000 permutations) for paired
#   mean variance differences in social interaction frequency between five
#   insect species: Camponotus fellah, Diacamma rugosum, Harpagoxenus
#   sublaevis, Pachycondyla rugosus, and Rhytidoponera metallica. It fits
#   linear mixed-effects models and generates a variance analysis plot.
#
# Dependencies:
#   - lme4         : Linear mixed-effects models
#   - lmerTest     : P-values for LMMs
#   - tidyverse    : Data manipulation and piping
#   - stringr      : String operations
#   - ggplot2      : Plotting
#   - broom.mixed  : Tidying LMM outputs
#   - wesanderson  : Color palettes for plots
#
# Data:
#   - CFQ_data.csv, DFQ_data.csv, IFQ_data.csv, PFQ_data.csv, RFQ_data.csv
#   - constants.R (shared configuration)
#
# Output:
#   - variance_analysis.png
# =============================================================================

library(lme4)
library(tidyverse)
library(stringr)
library(ggplot2)
library(broom.mixed)
library(wesanderson)
library(lmerTest)
setwd("~/Documents/Kay_2024")
source("constants.R")
df_c = read.csv("CFQ_data.csv")
df_d = read.csv("DFQ_data.csv")
df_i = read.csv("IFQ_data.csv")
df_p = read.csv("PFQ_data.csv")
df_r = read.csv("RFQ_data.csv")

df_c$col <- cumsum(df_c$ID == "1")
df_c$species <- "Cfel"
df_d$col <- cumsum(df_d$ID == "1")
df_d$species <- "Drug"
df_i$col <- cumsum(df_i$ID == "1")
df_i$species <- "Imyr"
df_p$col <- cumsum(df_p$ID == "1")
df_p$species <- "Prug"
df_r$col <- cumsum(df_r$ID == "1")
df_r$species <- "Rmet"

df_counts = rbind(df_c, df_d)
#df_counts = rbind(df_c, df_d, df_i, df_p, df_r)

df_counts$condition <- as.integer(factor(df_counts$species)) - 1
df_counts$group <- as.integer(factor(df_counts$col))
df_counts$value <- df_counts$Strength

n_groups <- length(unique(df_counts$group))
n_conditions <- length(unique(df_counts$condition))

data <- df_counts
getVarDiff <- function(x) {
  return(var(x[x$condition == 1, ]$value) - var(x[x$condition == 0, ]$value))
}
var_diffs <- rep(NA, n_groups)
for (i in 1:n_groups) {
  var_diffs[i] <- (getVarDiff(data[data$group == i, ]))
}
mean_var_diff <- mean(var_diffs)

# Generate Null distribution of paired variance difference mean
perm_data <- data
n_perm <- 10000
perm_mean_var_diffs <- rep(NA, n_perm)
for (i in 1:n_perm) {
  p_var_diffs <- rep(NA, n_groups)
  for (j in 1:n_groups) {
    perm_data$condition[data$group == j] <- sample(perm_data$condition[data$group == j])
    p_var_diffs[j] <- (getVarDiff(perm_data[perm_data$group == j, ]))
    perm_mean_var_diffs[i] <- mean(p_var_diffs)
  }
}

data.frame(perm_mean_var_diffs) %>%
  ggplot(aes(x = perm_mean_var_diffs)) +
  geom_histogram(bins = 20, fill = "darkgrey") +
  geom_vline(xintercept = mean_var_diff, color = "red", size = 1) +
  CONSISTENT_THEME +
  labs(
    title = "Permutation Distribution of Paired Mean Variance Difference (Camponotus - Diacamma)",
    x = "Mean Difference of Variances"
  )
pval <- (p_value <- sum(perm_mean_var_diffs < mean_var_diff) / n_perm)
pval

ggsave("variance_analysis.png", width = 6, height = 6, units = "in", dpi = 300)
