# speciesnetworks

A repository of data and analysis scripts for social networks across social insect species.

## Overview

This repository contains R scripts for analyzing social interaction networks in social insects. The analyses are based on data from published studies.

## Scripts

### Kay2024.R

This script analyzes variance differences in social interaction strength between two ant species (*Camponotus* and *Diacamma*). It uses permutation testing to compare variances across groups.

**Data files used:**
- CFQ_data.csv
- DFQ_data.csv
- IFQ_data.csv
- PFQ_data.csv
- RFQ_data.csv

**Required R packages:** `lme4`, `tidyverse`, `stringr`, `ggplot2`, `broom.mixed`, `wesanderson`, `lmerTest`.

### Modelmeier2019.R

This script computes network assortativity for trophallaxis interactions in a social insect colony, based on the data from Modlmeier et al. (2019). It also performs randomization tests to assess significance.

**Data file used:** `Colony_3_trophallaxis_final.csv`

**Required R packages:** `dplyr`, `igraph`.

## Usage

1. Clone the repository: `git clone https://github.com/deeruttenberg/speciesnetworks.git`
2. Install required R packages (see above).
3. Ensure the data files are present in the appropriate directories (as referenced in the scripts).
4. Run the scripts in R or RStudio.

## References

- Kay, T. et al. (2024). *Title of the paper*. Journal.
- Modlmeier, A. P., et al. (2019). *Title of the paper*. Journal.

## License

No explicit license is provided. Please contact the repository owner for usage permissions.

## Contributing

Contributions are welcome. Please open an issue or pull request.