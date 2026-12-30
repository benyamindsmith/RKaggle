# Download and Read a Dataset from Kaggle

This function retrieves a dataset from Kaggle by downloading its
metadata and associated ZIP file and then reads all supported files
contained in its archive. Each supported file is loaded into appropriate
function (see details for more information about this). The function
returns a single data frame if there is only one file detected and an
unnamed list of data frames otherwise. This function is only capable of
pulling data from Kaggle Datasets and not competitions.

## Usage

``` r
get_dataset(dataset)
```

## Arguments

- dataset:

  A character string specifying the dataset identifier on Kaggle. It
  should follow the format "username/dataset-name".

## Value

An named list of dataframes corresponding to the files that were able to
be read by `get_data()`. If only one file is able to be read, a
individual dataframe is returned.

## Details

The function constructs the metadata URL based on the provided dataset
identifier, then sends a GET request using the `httr` package. If the
request is successful, the returned JSON metadata is parsed. The
function searches the metadata for a file with an encoding format of
"application/zip", then downloads that ZIP file using a temporary file
(managed by the `withr` package). After unzipping the file into a
temporary directory, the function locates all files with extensions
corresponding to popular dataset formats (`csv`, `tsv`, `xlsx`, `json`,
`rds`, `parquet`, `ods`, `shp`, `geojson` and `feather`). Each file is
then read using the appropriate function:

- [`readr::read_csv`](https://readr.tidyverse.org/reference/read_delim.html)
  for CSV files.

- [`readr::read_tsv`](https://readr.tidyverse.org/reference/read_delim.html)
  for TSV files.

- [`readxl::read_excel`](https://readxl.tidyverse.org/reference/read_excel.html)
  for xlsx files.

- [`jsonlite::fromJSON`](https://rdrr.io/pkg/jsonlite/man/fromJSON.html)
  for JSON files.

- `readRDS` for RDS files.

- [`arrow::read_parquet`](https://arrow.apache.org/docs/r/reference/read_parquet.html)
  for Parquet files.

- [`readODS::read_ods`](https://docs.ropensci.org/readODS/reference/read_ods.html)
  for ODS files

- [`sf::read_sf`](https://r-spatial.github.io/sf/reference/st_read.html)
  for SHP and GEOJSON files.

- [`arrow::read_feather`](https://arrow.apache.org/docs/r/reference/read_feather.html)
  for Feather files.

The function stops with an error if any of the following occur:

- The HTTP request fails.

- No ZIP file URL is found in the metadata.

- No supported data files are found in the unzipped contents.

## Examples

``` r
# \donttest{
  # Download and read the "canadian-prime-ministers" dataset from Kaggle
  canadian_prime_ministers <- get_dataset("benjaminsmith/canadian-prime-ministers")
#> Rows: 29 Columns: 5
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: ","
#> chr (5): No., Name, Political Party, Term Start, Term End
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
  canadian_prime_ministers
#> # A tibble: 29 × 5
#>    No.        Name                `Political Party`     `Term Start`  `Term End`
#>    <chr>      <chr>               <chr>                 <chr>         <chr>     
#>  1 1 (1 of 2) John A. Macdonald   Liberal-Conservative  1 July 1867   5 Novembe…
#>  2 2          Alexander Mackenzie Liberal               7 November 1… 8 October…
#>  3 1 (2 of 2) John A. Macdonald   Liberal-Conservative  17 October 1… 6 June 18…
#>  4 3          John Abbott         Liberal-Conservative  16 June 1891  24 Novemb…
#>  5 4          John Thompson       Liberal-Conservative  5 December 1… 12 Decemb…
#>  6 5          Mackenzie Bowell    Conservative          21 December … 27 April …
#>  7 6          Charles Tupper      Conservative          1 May 1896    8 July 18…
#>  8 7          Wilfrid Laurier     Liberal               11 July 1896  10/6/1911 
#>  9 8          Robert Borden       Government (Unionist) 10/10/1911    7/10/1920 
#> 10 9 (1 of 2) Arthur Meighen      Conservative          7/10/1920     12/29/1921
#> # ℹ 19 more rows
  
  # csv 
  canadian_prime_ministers <- get_dataset("benjaminsmith/canadian-prime-ministers")
#> Rows: 29 Columns: 5
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: ","
#> chr (5): No., Name, Political Party, Term Start, Term End
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
  # tsv 
  arabic_twitter <- get_dataset("mksaad/arabic-sentiment-twitter-corpus")
#> Rows: 5430 Columns: 2
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: "\t"
#> chr (2): neg, حتى الايتونز خربتوه مو صاحين انتو؟؟ 😭
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
#> Rows: 5385 Columns: 2
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: "\t"
#> chr (2): pos, #الهلال_الاهلي فوز هلالي مهم الحمد لله 💙 زوران كان بيسلم المبا...
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
#> Rows: 20023 Columns: 2
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: "\t"
#> chr (2): neg, اعترف ان بتس كانو شوي شوي يجيبو راسي لكن اليوم بالزايد 😭
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
#> Rows: 21184 Columns: 2
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: "\t"
#> chr (2): pos, نحن الذين يتحول كل ما نود أن نقوله إلى دعاء لله، لا تبحثوا فين...
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
  # xlsx
  hr_data <- get_dataset("kmldas/hr-employee-data-descriptive-analytics")
  # json
  iris_json <- get_dataset("rtatman/iris-dataset-json-version")
  # rds
  br_pop_2019<-get_dataset("ianfukushima/br-pop-2019")
#> Rows: 27 Columns: 2
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: ","
#> chr (1): UF
#> dbl (1): POP
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
  # parquet
  iris_datasets<-get_dataset("gpreda/iris-dataset")
#> Rows: 150 Columns: 6
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: ","
#> chr (1): species
#> dbl (5): id, sepal_length, sepal_width, petal_length, petal_width
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Rows: 150 Columns: 6
#> ── Column specification ────────────────────────────────────────────────────────
#> Delimiter: "\t"
#> chr (1): species
#> dbl (5): id, sepal_length, sepal_width, petal_length, petal_width
#> 
#> ℹ Use `spec()` to retrieve the full column specification for this data.
#> ℹ Specify the column types or set `show_col_types = FALSE` to quiet this message.
  #ods
  new_houses <- get_dataset("nm8883/new-houses-built-each-year-in-england")
#> New names:
#> • `` -> `...2`
#> • `` -> `...3`
#> • `` -> `...4`
#> • `` -> `...5`
#> • `` -> `...6`
#> • `` -> `...7`
#> • `` -> `...8`
#> • `` -> `...9`
#> • `` -> `...10`
#> • `` -> `...11`
#> • `` -> `...12`
#> • `` -> `...13`
#> • `` -> `...14`
#> • `` -> `...15`
#> • `` -> `...16`
#> • `` -> `...17`
#> • `` -> `...18`
  #shp
  india_states <- get_dataset("dhruvanurag20/final-shp")
  #geojson
  montreal <- get_dataset("rinichristy/montreal-geojson")
  #feather
  ncaa <- get_dataset("corochann/ncaa-march-madness-2020-womens")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
#> Warning: 'arrow::read_feather' is deprecated.
#> Use 'read_ipc_file' instead.
#> See help("Deprecated")
# }
```
