
<!-- README.md is generated from README.Rmd. Please edit that file -->

# scico <img src="man/figures/logo.png" align="right" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/thomasp85/scico/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/thomasp85/scico/actions/workflows/R-CMD-check.yaml)
[![CRAN_Release_Badge](http://www.r-pkg.org/badges/version-ago/scico)](https://CRAN.R-project.org/package=scico)
[![Codecov test
coverage](https://codecov.io/gh/thomasp85/scico/branch/main/graph/badge.svg)](https://app.codecov.io/gh/thomasp85/scico?branch=main)
<!-- badges: end -->

This is a small package to provide access to the colour palettes
developed by Fabio Crameri and published at
<http://www.fabiocrameri.ch/colourmaps.php>. It uses more or less the
same api as [`viridis`](https://github.com/sjmgarnier/viridis) and
provides scales for [`ggplot2`](https://github.com/tidyverse/ggplot2)
without requiring `ggplot2` to be installed.

## Installation

`scico` can be installed from CRAN with `install.packages('scico')`. If
you want the development version then install directly from GitHub:

``` r
# install.packages("devtools")
devtools::install_github("thomasp85/scico")
```

## Palettes

`scico` provides 42 different palettes, all of which are perceptually
uniform and colourblind safe. An overview can be had with the
`scico_palette_show()` function:

``` r
library(scico)

scico_palette_show()
```

![](man/figures/README-unnamed-chunk-3-1.png)<!-- -->

Once you’ve decided on a palette you can generate colour values using
the `scico()` function:

``` r
scico(30, palette = 'lapaz')
#>  [1] "#1F0B57" "#211A63" "#22286F" "#253479" "#264083" "#264B8B" "#275692"
#>  [8] "#286298" "#2A6C9C" "#2C759F" "#307DA0" "#3386A1" "#398DA2" "#4295A0"
#> [15] "#4D9C9E" "#59A09B" "#67A596" "#75A991" "#84AA8B" "#92AC85" "#9FAE82"
#> [22] "#ADB180" "#BCB582" "#CCBB89" "#DCC496" "#E8CDA8" "#F2D8BC" "#F9E1CF"
#> [29] "#FDEAE0" "#FFF1F0"
```

## ggplot2 support

`scico` provides relevant scales for use with `ggplot2`. It only
suggests `ggplot2` in order to stay lightweight, but if `ggplot2` is
available you’ll have access to the `scale_[colour|fill]_scico()`
functions:

``` r
library(ggplot2)
volcano <- data.frame(
  x = rep(seq_len(ncol(volcano)), each = nrow(volcano)),
  y = rep(seq_len(nrow(volcano)), ncol(volcano)),
  height = as.vector(volcano)
)
ggplot(volcano, aes(x = x, y = y, fill = height)) + 
  geom_raster() + 
  scale_fill_scico(palette = 'davos') 
```

![](man/figures/README-unnamed-chunk-5-1.png)<!-- -->

## References

- Crameri, Fabio. (2018, May 8). *Scientific colour maps (Version
  3.0.1)*. Zenodo. doi: 10.5281/zenodo.1243909
- Crameri, Fabio. (2018). *Geodynamic diagnostics, scientific
  visualisation and StagLab 3.0*. Geosci. Model Dev. Discuss. doi:
  10.5194/gmd-2017-328
