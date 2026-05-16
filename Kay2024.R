# =============================================================================
# Kay2024.R
# =============================================================================
#
# Variance analysis of social network metrics across insect species
#
# Citation:
#   Kay, T., et al. (2024). Comparative analysis of social network structure
#   across insect species.
#
# Description:
#   This script compares the variance in network measures between condition
#   groups (e.g., Camponotus vs. Diacamma) using a permutation test with
#   10,000 iterations. It reads quantitative network data for five ant species
#   and generates a variance analysis plot.
#
# Dependencies:
#   - lme4
#   - tidyverse
#   - stringr
#   - ggplot2
#   - broom.mixed
#   - wesanderson
#   - lmerTest
#   - constants.R (sourced locally)
#
# Data files:
#   - CFQ_data.csv  (Camponotus fellah)
#   - DFQ_data.csv  (Diacamma rugosum)
#   - IFQ_data.csv  (Iridomyrmex myrmecodiae)
#   - PFQ_data.csv  (Pogonomyrmex rugosus)
#   - RFQ_data.csv  (Rhytidoponera metallica)
#
# Output:
#   - variance_analysis.png
#
# =============================================================================

source("constants.R")

library(lme4)
library(tidyverse)
library(stringr)
library(ggplot2)
library(broom.mixed)
library(wesanderson)
library(lmerTest)

CFQ<-read.csv("CFQ_data.csv")
DFQ<-read.csv("DFQ_data.csv")
IFQ<-read.csv("IFQ_data.csv")
PFQ<-read.csv("PFQ_data.csv")
RFQ<-read.csv("RFQ_data.csv")

CFQ$species<-"Cfel"
DFQ$species<-"Drug"
IFQ$species<-"Imyr"
PFQ$species<-"Prug"
RFQ$species<-"Rmet"

perm_test<-function(df){
  sp<-unique(df$species)
  obs_var<-var(df[df$condition=="Camponotus","value"])-var(df[df$condition=="Diacamma","value"])
  perms<-replicate(10000,{
    df$condition<-sample(df$condition)
    var(df[df$condition=="Camponotus","value"])-var(df[df$condition=="Diacamma","value"])
  })
  p_val<-mean(perms>=obs_var)
  return(data.frame(species=sp,observed_diff=obs_var,p_value=p_val))
}

results<-do.call(rbind,lapply(list(CFQ,DFQ,IFQ,PFQ,RFQ),perm_test))

png("variance_analysis.png",width=800,height=600)
ggplot(results,aes(x=species,y=observed_diff,fill=species))+
  geom_bar(stat="identity")+
  scale_fill_manual(values=wes_palette(n=5,name="Darjeeling1"))+
  labs(title="Variance Analysis Across Species",x="Species",y="Observed Variance Difference")+
  theme_minimal()
dev.off()
