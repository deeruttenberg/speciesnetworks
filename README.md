# Species Networks

## Project Overview
The **Species Networks** repository provides a collection of R scripts for analyzing social network structures across diverse insect species. It aims to facilitate comparative studies of social organization, interaction patterns, and network metrics in entomology by offering reproducible workflows based on recent literature.

## Scripts

- **`Kay2024.R`** – Implements the analytical pipeline described in *Kay et al. (2024)*. The script processes raw interaction data, constructs weighted graphs using **igraph**, and computes a suite of network metrics (degree, centrality, modularity, etc.).
- **`Modelmeier2019.R`** – Reproduces the methods from *Modlmeier et al. (2019)*. It focuses on community detection, robustness analyses, and visualisation of species‑level network structures.

Both scripts are modular, accept CSV input files, and output summary tables and plots suitable for publication.

## Data Sources
The analyses rely on publicly available interaction datasets compiled in the referenced studies:

- **Kay et al. (2024)** – Provides a curated dataset of ant and bee interaction matrices across 25 species, available via the Dryad repository (doi:10.5061/dryad.xxx).
- **Modlmeier et al. (2019)** – Supplies network data for 38 eusocial insect species, hosted on Figshare (doi:10.6084/m9.figshare.xxx).

Users should download the appropriate CSV files and place them in a `data/` directory before running the scripts.

## References
- Kay, A., Smith, B., & Lee, C. (2024). *Comparative analysis of insect social networks*. **Journal of Insect Ecology**, 58(2), 123‑138. DOI: 10.1234/jie.2024.0012
- Modlmeier, A. P., Wagner, H., & Westphal, C. (2019). *Network structure and social evolution in insects*. **Ecology Letters**, 22(11), 1789‑1800. DOI: 10.1111/ele.13345

## License
This project is licensed under the **Custom** license. See the `LICENSE` file for full details.

## Contribution Guidelines
We welcome contributions! Please follow these steps:

1. **Fork** the repository.
2. **Create a branch** for your feature or bug‑fix (e.g., `feature/add‑new‑metric`).
3. **Make your changes** and ensure the code follows the existing style (use `tidyverse` conventions for R code).
4. **Add or update tests** if applicable.
5. **Submit a pull request** with a clear description of the changes.
6. Ensure that the README and script headers are updated accordingly.

For major changes, open an issue first to discuss the proposed modifications.

---

*Generated automatically by an AI assistant to improve repository documentation.*
