# speciesnetworks

## Project Description

**speciesnetworks** is a collection of R scripts for analyzing social networks across insect species. This repository supports comparative studies of social structure and network-level behavior in insect colonies, drawing on data and methodologies from key publications in the field. The scripts enable researchers to construct, visualize, and statistically analyze interaction networks, including permutation-based tests and randomization approaches for assessing network properties.

---

## R Scripts

### `Kay2024.R`

This script performs a variance analysis of social network metrics across multiple insect species, based on the methodology described in Kay et al. (2024). It compares the variance in network measures between two condition groups (e.g., *Camponotus* vs. *Diacamma*) using a permutation test with 10,000 iterations.

**Key functionality:**
- Reads quantitative network data from CSV files for five insect species (*C. fellah*, *D. rugosum*, *I. myrmecodiae*, *P. rugosus*, *R. metallica*)
- Conducts a permutation test (10,000 permutations) to compare variance differences between condition groups
- Generates and saves a variance analysis plot (`variance_analysis.png`)

**Dependencies:**
- `lme4`
- `tidyverse`
- `stringr`
- `ggplot2`
- `broom.mixed`
- `wesanderson`
- `lmerTest`
- Sources `constants.R` (project-specific constants)

**Data files used:**
- `CFQ_data.csv` — *Camponotus fellah*
- `DFQ_data.csv` — *Diacamma rugosum*
- `IFQ_data.csv` — *Iridomyrmex myrmecodiae*
- `PFQ_data.csv` — *Pogonomyrmex rugosus*
- `RFQ_data.csv` — *Rhytidoponera metallica*

---

### `Modelmeier2019.R`

This script constructs and analyzes social interaction networks from insect colony trophallaxis data, following the approach described in Modlmeier et al. (2019). It computes network-level metrics and uses randomization to assess their statistical significance.

**Key functionality:**
- Reads trophallaxis interaction data from a CSV file
- Constructs a network graph from the interaction data frame
- Computes node degree and assortativity
- Runs 100 randomization iterations to compare observed assortativity against random graph null models
- Includes commented-out analyses for: global efficiency, transitivity, Louvain clustering, and weighted clustering coefficient

**Dependencies:**
- `dplyr`
- `igraph`

**Data files used:**
- `Colony_3_trophallaxis_final.csv`

---

## Data Sources

The data used in this repository originate from empirical studies of insect social behavior:

- **Kay et al. (2024) data:** Quantitative network metrics for five ant species, collected as part of a comparative study of social network structure across species with different colony organizations.
- **Modlmeier et al. (2019) data:** Trophallaxis (mouth-to-mouth food exchange) interaction records from ant colonies, used to construct and analyze social interaction networks.

> **Note:** Data files are not included in this repository. Please contact the original authors of the referenced publications for data access.

---

## References

- **Kay, T., et al. (2024).** Comparative analysis of social network structure across insect species. *(Please refer to the original publication for the full citation.)*
- **Modlmeier, A. P., et al. (2019).** Persistent interactions and temporal dynamics in ant social networks. *Behavioral Ecology and Sociobiology*, 73, 66. https://doi.org/10.1007/s00265-019-2677-5

---

## License

This repository is provided for academic and research purposes. Please see the [LICENSE](LICENSE) file for license details. If no license file is present, the repository is shared under the default GitHub Terms of Service, and you should contact the repository owner before using or distributing the code.

---

## Contributing

Contributions are welcome! To contribute:

1. **Fork** the repository.
2. Create a **feature branch** (`git checkout -b feature/your-feature-name`).
3. **Commit** your changes with clear, descriptive messages.
4. **Push** your branch to your fork (`git push origin feature/your-feature-name`).
5. Open a **Pull Request** against the `main` branch of this repository.

Please ensure that:
- Your code is well-documented and follows the existing style conventions.
- Any new dependencies are clearly noted.
- You reference the relevant academic publications where applicable.

For questions or suggestions, please open an [Issue](../../issues).
