# Species Networks

## Project Description

**Species Networks** is an R-based research project for analyzing social networks across insect species. This repository contains scripts and workflows for studying social network structure and variation in insect colonies, with a focus on comparative analysis across multiple species. The project examines how social interaction patterns — such as trophallaxis (mouth-to-mouth food exchange) — vary within and between insect species, using permutation tests, linear mixed-effects models, and network analysis techniques.

## Scripts

### `Kay2024.R`

This script performs a comparative analysis of social network variance across five insect species. It implements a permutation test (10,000 permutations) for paired mean variance differences between species, and generates visualizations of the variance analysis results.

**Key features:**
- Loads and processes social interaction data for five species: *Camponotus fellah* (Cfel), *Diacamma rugosum* (Drug), *Harpagoxenus sublaevis* (Imyr), *Pachycondyla rugosus* (Prug), and *Rhytidoponera metallica* (Rmet)
- Fits linear mixed-effects models (LMMs) to quantify variance components
- Performs permutation-based significance testing for pairwise species comparisons
- Outputs a variance analysis plot (`variance_analysis.png`)

**Dependencies:**
- `lme4` — linear mixed-effects models
- `lmerTest` — p-values for LMMs
- `tidyverse` — data manipulation and piping
- `stringr` — string operations
- `ggplot2` — plotting
- `broom.mixed` — tidying LMM outputs
- `wesanderson` — color palettes

**Data sources:**
- `CFQ_data.csv`, `DFQ_data.csv`, `IFQ_data.csv`, `PFQ_data.csv`, `RFQ_data.csv` — interaction frequency data per species
- `constants.R` — shared constants and configuration

**Reference:**
> Kay, T., et al. (2024). *Comparative analysis of social network structure across insect species.* [Publication details to be confirmed.]

---

### `Modelmeier2019.R`

This script performs network analysis on trophallaxis interaction data from an ant colony, using the `igraph` package to compute network metrics and compare observed patterns against randomized null models.

**Key features:**
- Constructs a social network from trophallaxis interaction data
- Computes degree and assortativity (with strength values)
- Runs a 100-iteration randomization test to assess whether observed assortativity differs from random expectations

**Dependencies:**
- `dplyr` — data manipulation
- `igraph` — network construction and analysis

**Data sources:**
- `Colony_3_trophallaxis_final.csv` — trophallaxis interaction data for Colony 3

**Reference:**
> Modlmeier, A. P., et al. (2019). *Social network plasticity and disease dynamics in ant colonies.* [Publication details to be confirmed.]

## Data Sources

The data files used in this repository originate from empirical studies of insect social behavior:

| Data File | Description | Used In |
|---|---|---|
| `CFQ_data.csv` | *Camponotus fellah* interaction frequencies | `Kay2024.R` |
| `DFQ_data.csv` | *Diacamma rugosum* interaction frequencies | `Kay2024.R` |
| `IFQ_data.csv` | *Harpagoxenus sublaevis* interaction frequencies | `Kay2024.R` |
| `PFQ_data.csv` | *Pachycondyla rugosus* interaction frequencies | `Kay2024.R` |
| `RFQ_data.csv` | *Rhytidoponera metallica* interaction frequencies | `Kay2024.R` |
| `Colony_3_trophallaxis_final.csv` | Trophallaxis interactions for Colony 3 | `Modelmeier2019.R` |
| `constants.R` | Shared constants and configuration | `Kay2024.R` |

> **Note:** Data files are not included in this repository. Please contact the repository owner or refer to the associated publications for data access.

## References

1. Kay, T., et al. (2024). Comparative analysis of social network structure across insect species.
2. Modlmeier, A. P., et al. (2019). Social network plasticity and disease dynamics in ant colonies.

## License

This project is provided for academic research purposes. Please cite the relevant publications if you use these scripts in your work. No specific open-source license has been declared; contact the repository owner for licensing inquiries.

## Contributing

Contributions are welcome! To contribute:

1. **Fork** the repository
2. **Create a feature branch** (`git checkout -b feature/my-new-analysis`)
3. **Commit your changes** (`git commit -am 'Add new analysis script'`)
4. **Push to the branch** (`git push origin feature/my-new-analysis`)
5. **Open a Pull Request** against the `main` branch

Please ensure that any new scripts include header comments with:
- A brief description of the script's purpose
- Citations to relevant academic papers
- A list of R package dependencies
- Data source descriptions

For bug reports or feature requests, please open an [Issue](https://github.com/deeruttenberg/speciesnetworks/issues).
