# get_competition — Usage & Implementation

Kaggle **competitions** support for `RKaggle`, modeled on
[`get_dataset()`](https://benyamindsmith.github.io/RKaggle/articles/R/get_dataset.R)
but using the competition API subset, which works completely differently
from datasets. In a particular

- Competitions are keyed by a **single competition slug**
  (e.g. `nfl-big-data-bowl-2027`), not `username/dataset-name`.
- Endpoints live under `/api/v1/competitions/data/...`.
- **Authentication is required** — you must be registered and have
  **joined the competition / accepted its rules** on kaggle.com.

## Authentication

Credentials are resolved automatically, in this order (see
[`.kaggle_auth()`](https://benyamindsmith.github.io/RKaggle/articles/R/utils.R)
in `R/utils.R`):

1.  `KAGGLE_USERNAME` + `KAGGLE_KEY` environment variables → **Basic
    auth**
2.  `kaggle.json` token file → **Basic auth** (searched in
    `KAGGLE_CONFIG_DIR`, `~/.kaggle`, `USERPROFILE/.kaggle`,
    `R_USER/.kaggle`)
3.  `~/.kaggle/access_token` (newer CLI, OAuth login) → **Bearer auth**

**No configuration needed** if you use the official Kaggle CLI — its
files are found automatically. To set up manually:

- Classic token: kaggle.com → Settings → API → **Create New Token** →
  save as `C:/Users/<you>/.kaggle/kaggle.json`, **or**
- Env vars via `usethis::edit_r_environ()`: `KAGGLE_USERNAME=...`,
  `KAGGLE_KEY=...`

Note: `access_token_cache.json` only stores a SHA-256 *fingerprint* of
the token plus your username — the real secret is in
`~/.kaggle/access_token`, which is what the package reads.

## Examples

``` r

library(RKaggle)

# 1. Download + read a whole competition (most common)
bdb <- get_competition("nfl-big-data-bowl-2027")

# 2. Same, via URL
bdb <- get_competition("https://www.kaggle.com/competitions/nfl-big-data-bowl-2027")

# 3. Also keep the extracted files in a local folder (folders are auto-created)
bdb <- get_competition("nfl-big-data-bowl-2027", path = "./bdb")

# 4. Download only specific files instead of the whole archive
bdb <- get_competition("nfl-big-data-bowl-2027", files = c("train.csv", "test.csv"))

# 5. Persist downloads across sessions (skips re-download when cached)
bdb <- get_competition("nfl-big-data-bowl-2027", cache_dir = "C:/kaggle-cache")

# 6. Everything combined
bdb <- get_competition("nfl-big-data-bowl-2027",
                       files = c("train.csv"), path = "./bdb",
                       cache_dir = "C:/kaggle-cache")

# 7. Discover the files first, then fetch a subset
files <- list_competition_files("nfl-big-data-bowl-2027")
head(files, 10)
bdb <- get_competition("nfl-big-data-bowl-2027", files = files$file[1:2])

# 8. Working with the result
bdb <- get_competition("nfl-big-data-bowl-2027")
names(bdb)    # file names (sans extension)
bdb$train     # e.g. train.csv
```

Supported formats (same readers as
[`get_dataset()`](https://benyamindsmith.github.io/RKaggle/reference/get_dataset.md)):
`csv`, `tsv`, `xls(x)`, `json`, `rds`, `parquet`, `ods`, `shp`,
`geojson`, `feather`.

## Errors you may see

| Message | Meaning / fix |
|----|----|
| `HTTP 401/403 ... accepted its rules` | Not logged in / token invalid / **haven’t joined the competition** — visit the rules URL in the message and accept. |
| `Competition ... was not found (HTTP 404)` | Wrong slug — check the competition page. |
| `No supported data files found in the unzipped contents.` | Archive had none of the supported formats. |
| `The server returned a web page instead of data` | Login/session issue — re-authenticate on kaggle.com and retry. |

## Docs

R help:
[`?get_competition`](https://benyamindsmith.github.io/RKaggle/reference/get_competition.md),
[`?list_competition_files`](https://benyamindsmith.github.io/RKaggle/reference/list_competition_files.md).
