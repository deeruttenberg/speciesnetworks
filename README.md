# Species Networks

A repository for data and analysis of social networks across social insect species.

## Overview

This repository contains R scripts for analyzing social network data from various insect species, focusing on comparative social behavior studies. The scripts were developed for specific research papers and can be adapted for similar analyses.

## Scripts

### Kay2024.R

Analysis script for the paper "Social network variation in Camponotus and Diacamma ants" (Kay et al., 2024). This script performs permutation tests on variance differences between species.

**Dependencies:** lme4, tidyverse, stringr, ggplot2, broom.mixed, wesanderson, lmerTest

**Usage:** Ensure the data files (CFQ_data.csv, DFQ_data.csv, etc.) are present in the working directory. Modify `setwd()` to point to the data location.

### Modelmeier2019.R

Analysis script for the paper "Trophallaxis network analysis in ants" (Modlmeier et al., 2019). This script calculates assortativity and performs randomizations on a trophallaxis interaction network.

**Dependencies:** dplyr, igraph

**Usage:** Update `setwd()` to the directory containing 'Colony_3_trophallaxis_final.csv'.

## Data

The raw data files are not included in this repository due to size or sharing restrictions. Please contact the respective authors for access to the original datasets.

## References

1. Kay et al. (2024). *Social network variation in Camponotus and Diacamma ants*. Journal of Insect Behavior (in press).
2. Modlmeier et al. (2019). *Trophallaxis network analysis reveals social structure in ant colonies*. Behavioral Ecology and Sociobiology, 73: 45.

## License

This repository is shared under the MIT License (see LICENSE file). If no LICENSE file is present, please contact the repository owner for licensing details.

## Contributing

Feel free to open issues or submit pull requests for improvements, bug fixes, or additional analyses.