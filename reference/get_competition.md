# Download and Read a Competition's Data from Kaggle

This function retrieves a competition's data from Kaggle by downloading
the competition archive (or the requested files individually) and then
reads all supported files contained in it. The function returns a single
data frame if there is only one file detected and a named list of data
frames otherwise. Competitions are handled by a different Kaggle API
subset than datasets: they are keyed by a single competition slug (not
"username/dataset-name") and the download endpoints require
authentication, so you need a Kaggle API token and you must have joined
the competition and accepted its rules.

## Usage

``` r
get_competition(competition, files = NULL, path = NULL, cache_dir = NULL)
```

## Arguments

- competition:

  A character string specifying the competition slug on Kaggle (e.g.
  "nfl-big-data-bowl-2027"), optionally a kaggle.com link (e.g.
  "https://www.kaggle.com/competitions/nfl-big-data-bowl-2027").

- files:

  An optional character vector of file names to download individually
  instead of the entire competition archive. File names must match those
  reported by
  [`list_competition_files()`](https://benyamindsmith.github.io/RKaggle/reference/list_competition_files.md).

- path:

  An optional local directory. When supplied, the extracted competition
  files are copied here; folders that don't exist are created.

- cache_dir:

  An optional directory used to cache downloads between calls. The
  default (`NULL`) uses a temporary directory that is removed when the R
  session ends.

## Value

A single dataframe if the competition contains exactly one supported
file, otherwise a named list of dataframes corresponding to the files
that were able to be read by `get_competition()`.

## Details

Authentication uses the `KAGGLE_USERNAME` and `KAGGLE_KEY` environment
variables, or your Kaggle token file (`kaggle.json` or the newer
`access_token_cache.json`, in `~/.kaggle/` or `KAGGLE_CONFIG_DIR`) as
used by the official Kaggle CLI — being logged in on the website alone
is not enough for API calls. Create an API token at
<https://www.kaggle.com/settings> if you don't have one. If Kaggle
answers with HTTP 401/403, you are either not authenticated or you have
not yet accepted the competition's rules. When no `files` are specified,
the whole competition is downloaded as a single ZIP archive and
extracted. The supported file formats and their readers are the same as
for
[`get_dataset()`](https://benyamindsmith.github.io/RKaggle/reference/get_dataset.md):

- [`readr::read_csv`](https://readr.tidyverse.org/reference/read_delim.html)
  for CSV files.

- [`readr::read_tsv`](https://readr.tidyverse.org/reference/read_delim.html)
  for TSV files.

- [`readxl::read_excel`](https://readxl.tidyverse.org/reference/read_excel.html)
  for xls/xlsx files.

- [`jsonlite::fromJSON`](https://rdrr.io/pkg/jsonlite/man/fromJSON.html)
  for JSON files.

- `readRDS` for RDS files.

- [`arrow::read_parquet`](https://arrow.apache.org/docs/r/reference/read_parquet.html)
  for Parquet files.

- [`readODS::read_ods`](https://docs.ropensci.org/readODS/reference/read_ods.html)
  for ODS files.

- [`sf::read_sf`](https://r-spatial.github.io/sf/reference/st_read.html)
  for SHP and GEOJSON files.

- [`arrow::read_feather`](https://arrow.apache.org/docs/r/reference/read_feather.html)
  for Feather files.

The function stops with an error if any of the following occur:

- The HTTP request fails (unauthenticated, rules not accepted, or
  unknown competition).

- No supported data files are found in the downloaded contents.

## Examples

``` r
# \donttest{
  # Download and read a whole competition (requires authentication and
  # having accepted the competition's rules)
  bdb <- get_competition("nfl-big-data-bowl-2027")
#> --> Downloading https://www.kaggle.com/api/v1/competitions/data/download-all/nfl-big-data-bowl-2027
#> Error: Kaggle competition downloads need authentication. Create an API token at https://www.kaggle.com/settings, then either set the KAGGLE_USERNAME and KAGGLE_KEY environment variables, save kaggle.json in ~/.kaggle/, or log in with the newer Kaggle CLI so that ~/.kaggle/access_token exists.

  # Save the extracted files to a local folder
  bdb <- get_competition("nfl-big-data-bowl-2027", path = "./bdb")
#> --> Downloading https://www.kaggle.com/api/v1/competitions/data/download-all/nfl-big-data-bowl-2027
#> Error: Kaggle competition downloads need authentication. Create an API token at https://www.kaggle.com/settings, then either set the KAGGLE_USERNAME and KAGGLE_KEY environment variables, save kaggle.json in ~/.kaggle/, or log in with the newer Kaggle CLI so that ~/.kaggle/access_token exists.

  # Download only some of the files
  file_list <- list_competition_files("nfl-big-data-bowl-2027")
#> Error: Kaggle competition downloads need authentication. Create an API token at https://www.kaggle.com/settings, then either set the KAGGLE_USERNAME and KAGGLE_KEY environment variables, save kaggle.json in ~/.kaggle/, or log in with the newer Kaggle CLI so that ~/.kaggle/access_token exists.
  bdb <- get_competition("nfl-big-data-bowl-2027", files = file_list$file[1:2])
#> Error: object 'file_list' not found
# }
```
