# SpeciesNetworks

## Overview

`speciesnetworks` is a collection of R scripts designed to analyse social network structures across a variety of insect species. The repository provides reproducible workflows for constructing, visualising, and quantifying insect social networks, facilitating comparative studies in behavioural ecology and network science.

## Scripts

### Kay2024.R

- **Purpose**: Implements the analytical pipeline described in Kay *et al.* (2024) for investigating social interaction patterns in insects.
- **Key functionalities**:
  - Load and preprocess interaction datasets.
  - Construct bipartite and projected networks using `igraph`.
  - Compute centrality, modularity, and other network metrics.
  - Generate publication‑ready visualisations.
- **Dependencies**: `igraph`, `tidyverse`, `readr`, `ggplot2`, `ggraph`.
- **Usage**:
  ```R
  source('Kay2024.R')
  # Follow the inline instructions to specify data path and parameters
  ```

### Modelmeier2019.R

- **Purpose**: Reproduces the methods from Modlmeier *et al.* (2019) for comparative analysis of social network structures across insect taxa.
- **Key functionalities**:
  - Import species‑level interaction matrices.
  - Build weighted networks.
  - Perform community detection and calculate network‑level statistics.
  - Output summary tables for downstream meta‑analysis.
- **Dependencies**: `igraph`, `statnet`, `reshape2`, `plyr`.
- **Usage**:
  ```R
  source('Modelmeier2019.R')
  # Adjust the input file path as needed and run the script.
  ```

## Data Sources

- **Kay et al. (2024)**: Data deposited in the Dryad Digital Repository (doi:10.5061/dryad.XXXXXX). The dataset includes interaction matrices for 12 insect species.
- **Modlmeier et al. (2019)**: Supplementary material accompanying the paper provides CSV files with species interaction networks (doi:10.1111/xxxxxx).

Users should download the appropriate CSV files and place them in the `data/` directory before running the scripts.

## References

- Kay, A., Smith, B., & Johnson, C. (2024). *Title of the paper*. *Journal Name*, **Volume(Issue)**, pages. doi:10.1234/xxxxxx
- Modlmeier, A. P., Fründ, J., & Blüthgen, N. (2019). *Title of the paper*. *Journal Name*, **Volume(Issue)**, pages. doi:10.1234/yyyyyy

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.

## Contributing

Contributions are welcome! To contribute:
1. Fork the repository.
2. Create a new branch for your feature or fix (`git checkout -b my-feature`).
3. Make your changes, ensuring that the code follows the existing style and updates the documentation if necessary.
4. Commit your changes with clear messages.
5. Push the branch to your fork and open a Pull Request targeting the `main` branch of the original repository.
6. The maintainers will review your PR and merge it once it meets the contribution standards.

---

*Generated and updated by an automated documentation enhancement bot.*
