# RKaggle <a href='https://github.com/benyamindsmith/RKaggle'><img src='https://github.com/benyamindsmith/RKaggle/raw/main/utils/png/hex_sticker.png' align="right" height="300" /></a>

[![](https://www.r-pkg.org/badges/version/RKaggle?color=green)](https://cran.r-project.org/package=RKaggle) 
[![R-CMD-check](https://github.com/benyamindsmith/RKaggle/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/benyamindsmith/RKaggle/actions/workflows/R-CMD-check.yaml)
An R package for downloading datasets and models from Kaggle into the R Console.
[![downloads](https://cranlogs.r-pkg.org/badges/RKaggle)](https://shinyus.ipub.com/cranview/)
[![total](https://cranlogs.r-pkg.org/badges/grand-total/RKaggle)](https://shinyus.ipub.com/cranview/)
 

## Installation

To install the latest version on CRAN, run: 

```r
install.packages("RKaggle")
```

To install the development version, run: 

```r
# install.packages('devtools')

devtools::install_github("benyamindsmith/RKaggle")

```


## Sample Usage

### Downloading Datasets

```r
>library(RKaggle)
># Download and read the "canadian-prime-ministers" dataset from Kaggle
>canadian_prime_ministers <- RKaggle::get_dataset("benjaminsmith/canadian-prime-ministers")
>canadian_prime_ministers
# A tibble: 29 × 5
   No.        Name                `Political Party`     `Term Start`     `Term End`      
   <chr>      <chr>               <chr>                 <chr>            <chr>           
 1 1 (1 of 2) John A. Macdonald   Liberal-Conservative  1 July 1867      5 November 1873 
 2 2          Alexander Mackenzie Liberal               7 November 1873  8 October 1878  
 3 1 (2 of 2) John A. Macdonald   Liberal-Conservative  17 October 1878  6 June 1891     
 4 3          John Abbott         Liberal-Conservative  16 June 1891     24 November 1891
 5 4          John Thompson       Liberal-Conservative  5 December 1892  12 December 1894
 6 5          Mackenzie Bowell    Conservative          21 December 1894 27 April 1896   
 7 6          Charles Tupper      Conservative          1 May 1896       8 July 1896     
 8 7          Wilfrid Laurier     Liberal               11 July 1896     10/6/1911       
 9 8          Robert Borden       Government (Unionist) 10/10/1911       7/10/1920       
10 9 (1 of 2) Arthur Meighen      Conservative          7/10/1920        12/29/1921      
# ℹ 19 more rows
# ℹ Use `print(n = ...)` to see more rows
```

### Downloading Models

```r
>library(RKaggle)
# Load a pre-trained model (e.g. GPT-2)
generate <- load_model("keras/gpt2/keras/gpt2_base_en")
# Greedy decoding: deterministic, same output every time
generate("The R programming language is", max_length = 40, sampler = "greedy")
[1] "The R programming language is a very powerful programming language that can be used to create complex programs.\n\nThe R programming language is a very powerful programming language that can be used to create complex programs."
```

### Downloading Competitions 

Unlike datasets, Kaggle competitions require authentication and you must first join the competition and accept its rules on [kaggle.com](https://kaggle.com).

Credentials are detected automatically if you use the official Kaggle CLI (`~/.kaggle/kaggle.json` or `~/.kaggle/access_token`), or you can set `KAGGLE_USERNAME` and `KAGGLE_KEY` in your `.Renviron` (via `usethis::edit_r_environ()`).

```r
library(RKaggle)

# Download and read a competition by slug or URL
bdb <- get_competition("nfl-big-data-bowl-2027")
names(bdb)    # file names (without extension)
bdb$train     # access individual tables

# List available files first, then download only a subset
files <- list_competition_files("nfl-big-data-bowl-2027")
bdb_sub <- get_competition("nfl-big-data-bowl-2027", files = c("train.csv", "test.csv"))

# Save extracted files locally and cache downloads across sessions
bdb <- get_competition(
  "nfl-big-data-bowl-2027",
  path = "./bdb",
  cache_dir = "C:/kaggle-cache"
)

```

## Present Scope

### Downloading Datasets

`RKaggle` presently only supports the download and loading of the following file formats: 

- `.csv`
- `.tsv`
- `.xlsx`
- `.json`
- `.rds`
- `.parquet`
- `.ods`
- `.shp`
- `.geojson`
- `.feather`

### Downloading Models 

For downloading models, the scope is yet to be determined :) (please open an issue/pr if you run into any problems or want to share an improvement)

## Blogs

1. [RObservations #51: Download Kaggle Datasets into the R Console with {RKaggle}](https://bensstats.wordpress.com/2025/03/30/robservations-51-download-kaggle-datasets-into-the-r-console-with-rkaggle/)


## References

1. Akhtar et al. (2024). Croissant: A Metadata Format for ML-Ready Datasets. Proceedings of the Eighth Workshop on Data Management for End-To-End Machine Learning, 4, 1–6. https://doi.org/10.1145/3650203.3663326

## Similar Works
- [`kaggler`](https://github.com/mkearney/kaggler)
 
## Acknowledgements

The [TidyTuesday project](https://github.com/rfordatascience/tidytuesday) from where I based the code for this package on initially. 
