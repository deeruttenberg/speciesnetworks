# Species Networks

A collection of R scripts for analyzing social networks across insect species. This repository supports comparative analyses of social network structure in ant colonies, drawing on data and methodologies from published studies on collective behavior and social organization in insects.

## Project Description

Understanding how social network structure varies across insect species is fundamental to uncovering the evolutionary and ecological drivers of collective behavior. This repository provides R scripts that implement permutation-based and graph-theoretic analyses of social interaction networks observed in ant colonies. The analyses focus on quantifying and comparing network-level properties—such as variance in individual interaction strength and assortativity—across species and conditions.

The two scripts included here correspond to distinct research projects:

- **Kay2024.R**: Implements a paired permutation test to compare the variance of interaction strength between two ant species (*Camponotus fellah* and *Diacamma rugosum*), based on data from Kay et al. (2024).
- **Modelmeier2019.R**: Constructs and analyzes a weighted trophallaxis network for an ant colony, computing degree, assortativity, and random network null models, based on data from Modlmeier et al. (2019).

## R Scripts

### Kay2024.R

This script performs a permutation-based comparison of variance in social interaction strength across ant species. Key features include:

- **Data ingestion**: Reads CSV files containing frequency/quantity data for five ant species (*Camponotus fellah*, *Diacamma rugosum*, *Imyr*, *Prug*, *Rmet*).
- **Species labeling and grouping**: Assigns species identifiers and constructs grouping variables for paired comparisons.
- **Variance difference calculation**: Computes the paired difference in variance of interaction strength between two species conditions.
- **Permutation test**: Generates a null distribution of mean paired variance differences via 10,000 permutations, shuffling condition labels within groups.
- **Visualization**: Produces a histogram of the permutation distribution with the observed statistic marked, saved as `variance_analysis.png`.

**Dependencies**: `lme4`, `tidyverse`, `stringr`, `ggplot2`, `broom.mixed`, `wesanderson`, `lmerTest`

**Data files expected**: `CFQ_data.csv`, `DFQ_data.csv`, `IFQ_data.csv`, `PFQ_data.csv`, `RFQ_data.csv`, `constants.R`

### Modelmeier2019.R

This script constructs and analyzes a trophallaxis (mouth-to-mouth feeding) interaction network for an ant colony. Key features include:

- **Data ingestion**: Reads a CSV file containing trophallaxis interaction data for Colony 3.
- **Network construction**: Builds an undirected weighted graph using `igraph`.
- **Network metrics**: Computes degree, strength-weighted assortativity, and (optionally commented) global efficiency, transitivity, and community detection via the Louvain algorithm.
- **Random network null model**: Generates 100 random graphs with the same number of nodes, edges, and shuffled edge weights to create a null distribution for assortativity.

**Dependencies**: `dplyr`, `igraph`

**Data files expected**: `Colony_3_trophallaxis_final.csv`

## Data Sources

The data analyzed in this repository originate from the following published studies:

- **Kay et al. (2024)**: Social interaction frequency and quantity data for multiple ant species. Data files are named with species abbreviations (CFQ = *Camponotus fellah* Quantity, DFQ = *Diacamma rugosum* Quantity, etc.).
- **Modlmeier et al. (2019)**: Trophallaxis interaction data for ant colonies, provided as edge lists with interaction weights.

> **Note**: Data files are not included in this repository. Please contact the original authors or refer to the publications' supplementary materials to obtain the datasets.

## References

- Kay, T., et al. (2024). *Species differences in social network structure and their implications for collective behavior*. [Refer to the original publication for full citation details.]
- Modlmeier, A. P., et al. (2019). *Social network plasticity and disease dynamics in ant colonies*. [Refer to the original publication for full citation details.]

## License

This project is provided for research and educational purposes. If you use or adapt these scripts, please cite the original publications (Kay et al., 2024; Modlmeier et al., 2019). No specific open-source license has been declared for this repository; please contact the repository owner for clarification regarding reuse and redistribution.

## Contributing

Contributions are welcome! To contribute:

1. **Fork** this repository to your own GitHub account.
2. **Create a branch** for your feature or bug fix (`git checkout -b my-new-feature`).
3. **Commit** your changes with clear, descriptive messages.
4. **Push** your branch to your fork (`git push origin my-new-feature`).
5. **Open a Pull Request** against the `main` branch of this repository, describing your changes and their motivation.

Please ensure that any new code is well-documented and includes appropriate citations to the relevant literature. If adding new analyses, please include header comments with the reference paper and a list of dependencies.