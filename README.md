# PWHP Replication

This repository reproduces the empirical illustration in:

Bošnjak (2026),  
*Precision-weighted estimation for heterogeneous panels with endogeneity and cross-sectional dependence*
---

## Citation

If you use this replication package, please cite:

Bošnjak, M. (2026).  
*Precision-weighted estimation for heterogeneous panels with endogeneity and cross-sectional dependence*.  

Replication code available at:  
https://github.com/milebosnjak/PWHP-replication
---


Preprint available at:  
https://papers.ssrn.com/sol3/papers.cfm?abstract_id=6470058
## Overview

This replication package provides the data and code required to reproduce:

* Main paper empirical results (Table 2, Figures 2–3)
* Online Appendix results (Tables 4–6, Figures 4–6)

All results are generated using the **PWHP R package**.

---

## Repository structure

```
PWHP-replication/
├── data/
│   └── emu_inflation_unemployment_outputgap_quarterly.csv
├── code/
│   └── run_replication.R
├── output/
│   ├── tables/
│   └── figures/
└── README.md
```

---

## Requirements

* R (>= 4.1)
* PWHP package (installed locally or from GitHub)

Required R packages:

* dplyr
* readr
* ggplot2

---
## Installation of PWHP

The replication requires the `PWHP` package.

Install it from source:

```r
install.packages("devtools")
devtools::install("path/to/PWHP")
```

## How to run

1. Open the repository root as working directory:

```r
setwd("path/to/PWHP-replication")
```

2. Run the replication script:

```r
source("code/run_replication.R")
```

---

## Output

Results are saved automatically:

* Tables → `output/tables/`
* Figures → `output/figures/`

Key output files:

* `table2_empirical_baseline_paper.csv` — paper-style Table 2
* `table2_empirical_baseline_full.csv` — full diagnostic version
* `oa_table6_full_robustness.csv` — Online Appendix robustness table

---

## Notes on implementation

* The empirical replication uses **explicitly constructed cross-sectional averages**
  (CCE-style implementation consistent with the paper).



* The replication function:

```r
pwhp_fit_emu_replication()
```

reproduces the exact specification used in the paper.

---

## Notes on output files

Some exported tables include additional diagnostic columns (e.g., estimated variance, residual standard deviation) that are not reported in the paper but are provided for transparency.

Table filenames follow the structure of the paper and Online Appendix where applicable.

---

## Notes on numerical equivalence

Reported results match the paper up to rounding. Minor differences may arise due to:

* numerical precision
* ordering of units
* inclusion of additional diagnostic columns

These do not affect any conclusions.

---

## Reproducibility

The script is fully self-contained:

* uses relative paths
* requires no manual preprocessing
* produces all results in a single run

---

## Expected runtime

The full replication runs in under 1 minute on a standard desktop machine.

---

## Contact

Mile Bošnjak
University of Zagreb, Faculty of Economics and Business
[mile.bosnjak76@gmail.com](mailto:mile.bosnjak76@gmail.com)
