# DeconMasterR

A unified R package for immune cell deconvolution, integrating 20+ methods with AI-driven adaptive method selection and Bayesian uncertainty quantification.

## Features

- **Multi-method integration**: CIBERSORT, MCP-counter, xCell, EPIC, quanTIseq, BayesPrism, and more
- **AI adaptive selection**: RandomForest-based recommender predicts optimal methods for your data
- **Bayesian uncertainty**: Bootstrap-based confidence intervals for consensus estimates
- **Python integration**: basilisk + reticulate for calling Python tools (BayesPrism, Scaden, Cell2location)
- **One-line interface**: `deconvolute(expression_matrix, methods = "all")`

## Installation

```r
# From GitHub
devtools::install_github("loganylchen/DeconMasterR")

# Or using R CMD
R CMD INSTALL DeconMasterR/
```

## Quick Start

```r
library(DeconMaster)

# Load expression matrix (genes x samples)
exprs <- readRDS("my_expression_matrix.rds")

# Run all methods
results <- deconvolute(exprs, methods = "all")

# Compare methods
comp <- compare_methods(results)

# AI-recommended methods for your data
recommended <- recommend_methods(exprs, top_k = 3)

# Bayesian consensus with uncertainty
consensus <- compute_consensus(results)
```

## Methods

| Method | Cell Types | Approach | Language |
|--------|-----------|----------|----------|
| CIBERSORT | 22 | SVM (nu-regression) | R (e1071) |
| MCP-counter | 8 | Marker gene enrichment | R |
| xCell | 13 | ssGSEA-like | R |
| EPIC | 8 | Constrained optimization | R |
| quanTIseq | 10 | NNLS regression | R |
| BayesPrism | - | Bayesian model | Python (basilisk) |

## Development

```bash
# Docker
docker build -t deconmaster-r .
docker run -it deconmaster-r R

# Local
R CMD INSTALL .
Rscript -e "testthat::test_dir('tests/testthat')"
```

## License

MIT
