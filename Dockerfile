FROM rocker/r-ver:4.4.0

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    libcurl4-openssl-dev libssl-dev libfontconfig1-dev libharfbuzz-dev \
    libfribidi-dev libfreetype6-dev libpng-dev libtiff5-dev libxml2-dev \
    libgit2-dev libssh2-1-dev zlib1g-dev cmake libgmp-dev libmpfr-dev \
    && rm -rf /var/lib/apt/lists/*

# R packages (split into two layers to isolate failures)
RUN R -e "install.packages(c( \
    'testthat', 'roxygen2', 'e1071', 'randomForest', 'glmnet', \
    'Matrix', 'ggplot2', 'pheatmap', 'dplyr', 'tidyr', \
    'knitr', 'rmarkdown', 'cli', 'curl', 'digest', 'glue', \
    'rlang', 'lifecycle', 'pkgbuild', 'pkgload', 'rcmdcheck', \
    'remotes', 'sessioninfo', 'usethis', 'urlchecker', 'vctrs', \
    'withr', 'fs', 'desc', 'purrr', 'tibble', 'stringr', 'crayon', \
    'waldo', 'processx', 'ps', 'callr', 'xml2', 'httr', \
    'jsonlite', 'openssl', 'askpass', 'sys', 'prettyunits', \
    'backports', ' generics', 'lattice', 'Matrix', 'R6', \
    'magrittr', 'checkmate', 'htmltools', 'evaluate', 'highr', \
    'yaml', 'markdown', 'base64enc', 'tinytex', 'rappdirs', \
    'sourcetools', 'later', 'promises', 'htmlwidgets', \
    'cachem', 'memoise', 'mime', 'stringi', 'pillar', 'fansi' \
), repos='https://cloud.r-project.org', Ncpus=4)"

# basilisk separately (complex dependencies)
RUN R -e "install.packages('basilisk', repos='https://cloud.r-project.org', Ncpus=4)" || \
    R -e "install.packages('reticulate', repos='https://cloud.r-project.org', Ncpus=4)"

WORKDIR /DeconMasterR
COPY . .

# Use R CMD INSTALL instead of devtools
RUN R CMD INSTALL .
RUN Rscript -e "roxygen2::roxygenise('.')"
RUN Rscript -e "testthat::test_dir('tests/testthat')"
