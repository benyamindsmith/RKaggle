# RKaggle [![](https://github.com/benyamindsmith/RKaggle/raw/main/utils/png/hex_sticker.png)](https://github.com/benyamindsmith/RKaggle)

[![](https://www.r-pkg.org/badges/version/RKaggle?color=green)](https://cran.r-project.org/package=RKaggle)
[![R-CMD-check](https://github.com/benyamindsmith/RKaggle/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/benyamindsmith/RKaggle/actions/workflows/R-CMD-check.yaml)
[![downloads](https://cranlogs.r-pkg.org/badges/RKaggle)](https://shinyus.ipub.com/cranview/)
[![total](https://cranlogs.r-pkg.org/badges/grand-total/RKaggle)](https://shinyus.ipub.com/cranview/)

An R package for downloading datasets, models and competitions from
Kaggle into the R Console.

## Installation

To install the latest version on CRAN, run:

``` r

install.packages("RKaggle")
```

To install the development version, run:

``` r

# install.packages('devtools')

devtools::install_github("benyamindsmith/RKaggle")
```

## Sample Usage

### Downloading Datasets

``` r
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

``` r
>library(RKaggle)
# Load a pre-trained model (e.g. GPT-2)
generate <- load_model("keras/gpt2/keras/gpt2_base_en")
# Greedy decoding: deterministic, same output every time
generate("The R programming language is", max_length = 40, sampler = "greedy")
[1] "The R programming language is a very powerful programming language that can be used to create complex programs.\n\nThe R programming language is a very powerful programming language that can be used to create complex programs."
```

### Downloading Competitions

Unlike datasets, Kaggle competitions require authentication and you must
first join the competition and accept its rules on
[kaggle.com](https://kaggle.com).

Credentials are detected automatically if you use the official Kaggle
CLI (`~/.kaggle/kaggle.json` or `~/.kaggle/access_token`), or you can
set `KAGGLE_USERNAME` and `KAGGLE_KEY` in your `.Renviron` (via
`usethis::edit_r_environ()`).

``` r
library(RKaggle)

# Download and read a competition by slug or URL
titanic <- get_competition("titanic")
titanic$train     # access individual tables
> titanic$train     # access individual tables
# A tibble: 891 × 12
   PassengerId Survived Pclass Name            Sex     Age SibSp Parch Ticket  Fare Cabin Embarked
         <dbl>    <dbl>  <dbl> <chr>           <chr> <dbl> <dbl> <dbl> <chr>  <dbl> <chr> <chr>   
 1           1        0      3 Braund, Mr. Ow… male     22     1     0 A/5 2…  7.25 NA    S       
 2           2        1      1 Cumings, Mrs. … fema…    38     1     0 PC 17… 71.3  C85   C       
 3           3        1      3 Heikkinen, Mis… fema…    26     0     0 STON/…  7.92 NA    S       
 4           4        1      1 Futrelle, Mrs.… fema…    35     1     0 113803 53.1  C123  S       
 5           5        0      3 Allen, Mr. Wil… male     35     0     0 373450  8.05 NA    S       
 6           6        0      3 Moran, Mr. Jam… male     NA     0     0 330877  8.46 NA    Q       
 7           7        0      1 McCarthy, Mr. … male     54     0     0 17463  51.9  E46   S       
 8           8        0      3 Palsson, Maste… male      2     3     1 349909 21.1  NA    S       
 9           9        1      3 Johnson, Mrs. … fema…    27     0     2 347742 11.1  NA    S       
10          10        1      2 Nasser, Mrs. N… fema…    14     1     0 237736 30.1  NA    C       
# ℹ 881 more rows
# ℹ Use `print(n = ...)` to see more rows

> titanic$test

# A tibble: 418 × 11
   PassengerId Pclass Name                     Sex     Age SibSp Parch Ticket  Fare Cabin Embarked
         <dbl>  <dbl> <chr>                    <chr> <dbl> <dbl> <dbl> <chr>  <dbl> <chr> <chr>   
 1         892      3 Kelly, Mr. James         male   34.5     0     0 330911  7.83 NA    Q       
 2         893      3 Wilkes, Mrs. James (Ell… fema…  47       1     0 363272  7    NA    S       
 3         894      2 Myles, Mr. Thomas Franc… male   62       0     0 240276  9.69 NA    Q       
 4         895      3 Wirz, Mr. Albert         male   27       0     0 315154  8.66 NA    S       
 5         896      3 Hirvonen, Mrs. Alexande… fema…  22       1     1 31012… 12.3  NA    S       
 6         897      3 Svensson, Mr. Johan Cer… male   14       0     0 7538    9.22 NA    S       
 7         898      3 Connolly, Miss. Kate     fema…  30       0     0 330972  7.63 NA    Q       
 8         899      2 Caldwell, Mr. Albert Fr… male   26       1     1 248738 29    NA    S       
 9         900      3 Abrahim, Mrs. Joseph (S… fema…  18       0     0 2657    7.23 NA    C       
10         901      3 Davies, Mr. John Samuel  male   21       2     0 A/4 4… 24.2  NA    S       
# ℹ 408 more rows
# ℹ Use `print(n = ...)` to see more rows
```

## Download History

![CRAN downloads](reference/figures/cran-downloads.png)

CRAN downloads

*Daily and cumulative downloads from the Posit CRAN mirror, updated
automatically via [`cranlogs`](https://github.com/r-hub/cranlogs).*

## Blogs

1.  [RObservations \#51: Download Kaggle Datasets into the R Console
    with
    {RKaggle}](https://bensstats.wordpress.com/2025/03/30/robservations-51-download-kaggle-datasets-into-the-r-console-with-rkaggle/)

## References

1.  Akhtar et al. (2024). Croissant: A Metadata Format for ML-Ready
    Datasets. Proceedings of the Eighth Workshop on Data Management for
    End-To-End Machine Learning, 4, 1–6.
    <https://doi.org/10.1145/3650203.3663326>

## Similar Works

- [`kaggler`](https://github.com/mkearney/kaggler)

## Acknowledgements

The [TidyTuesday
project](https://github.com/rfordatascience/tidytuesday) from where I
based the code for this package on initially.

## Cite `RKaggle`

To cite `RKaggle` in publications use:

      Smith B, Murdoch M (2026). _RKaggle: Download 'Kaggle' Datasets, Models, and Competition Data_.
      doi:10.32614/CRAN.package.RKaggle <https://doi.org/10.32614/CRAN.package.RKaggle>, R package version
      0.2.0, <https://CRAN.R-project.org/package=RKaggle>.

A BibTeX entry for LaTeX users is

      @Manual{
        RKaggle_pkg,
        title = {RKaggle: Download 'Kaggle' Datasets, Models, and Competition Data},
        author = {Benjamin Smith and Michael Murdoch},
        year = {2026},
        note = {R package version 0.2.0},
        url = {https://CRAN.R-project.org/package=RKaggle},
        doi = {10.32614/CRAN.package.RKaggle},
      }
