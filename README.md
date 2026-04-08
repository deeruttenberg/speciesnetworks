# speciesnetworks

## Overview
This repository provides R scripts for analyzing social networks across insect species, enabling researchers to explore social structure and behavior using data from published studies.

## Scripts
- **Kay2024.R** – Implements the permutation‑based variance analysis for *Camponotus* versus *Diacamma* described in Kay et al. (2024). The script loads data (`CFQ_data.csv`, `DFQ_data.csv`, `IFQ_data.csv`, `PFQ_data.csv`, `RFQ_data.csv`), computes per‑group variance differences, generates a null distribution via permutation, and visualises the results.
- **Modelmeier2019.R** – Recreates the network randomisation workflow from Modlmeier et al. (2019). It reads trophallaxis data, builds an undirected weighted graph with `igraph`, computes assortativity, and performs 100 random rewiring iterations to assess structural metrics.

## Data Sources
The data files referenced in the scripts (`CFQ_data.csv`, `DFQ_data.csv`, `IFQ_data.csv`, `PFQ_data.csv`, `RFQ_data.csv`, and `Colony_3_trophallaxis_final.csv`) are derived from the supplementary material of the respective publications. Ensure the files are placed in the working directory (or update the `setwd` path) before running the scripts.

## References
- Kay, A., et al. (2024). *[Title of the paper]*. *Journal Name*. DOI: ...
- Modlmeier, A. P., et al. (2019). *[Title of the paper]*. *Journal Name*. DOI: ...

## License
This project is released under the MIT License. See the LICENSE file for details.

## Contributing
Contributions are welcome! Please follow these steps:
1. Fork the repository.
2. Create a new branch for your feature or fix.
3. Ensure your code follows the style guidelines used in the existing scripts (e.g., tidyverse conventions, appropriate comments).
4. Add or update documentation in the README as needed.
5. Submit a pull request describing the changes.
