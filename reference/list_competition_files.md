# List a Competition's Data Files on Kaggle

This function lists the files available for a Kaggle competition,
returning a data frame with one row per file. It is the reliable way to
discover a competition's files, because the per-competition file listing
is kept more up to date than the global competition metadata.
Authentication is required.

## Usage

``` r
list_competition_files(competition)
```

## Arguments

- competition:

  A character string specifying the competition slug on Kaggle (e.g.
  "nfl-big-data-bowl-2027") or a kaggle.com link.

## Value

A data frame with columns `file` (the file name, without the competition
prefix, as needed by `get_competition(files = ...)`), `size_bytes`,
`size` (kept for compatibility; `NA` with the current API) and
`creation_date`.

## Details

Sends GET requests to Kaggle's `competitions/data/list` endpoint
(following its `nextPageToken` pagination), authenticated with the
`KAGGLE_USERNAME` and `KAGGLE_KEY` environment variables or your Kaggle
token file.

## Examples

``` r
# \donttest{
  list_competition_files("nfl-big-data-bowl-2027")
#> Error: Kaggle competition downloads need authentication. Create an API token at https://www.kaggle.com/settings, then either set the KAGGLE_USERNAME and KAGGLE_KEY environment variables, save kaggle.json in ~/.kaggle/, or log in with the newer Kaggle CLI so that ~/.kaggle/access_token exists.
# }
```
