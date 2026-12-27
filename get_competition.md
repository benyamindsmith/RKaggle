# `get_competition` — Usage & Implementation Notes

Kaggle **competitions** support for `RKaggle`, modeled on [`get_dataset()`](R/get_dataset.R) but using the competition API subset, which works completely differently from datasets (see [`issue.md`](issue.md)):

- Keyed by a **single competition slug** (e.g. `nfl-big-data-bowl-2027`), not `username/dataset-name`.
- Endpoints live under `/api/v1/competitions/data/...`.
- **Authentication is required** — you must be registered and have **joined the competition / accepted its rules** on kaggle.com.

## New exported functions

| Function | Purpose |
|---|---|
| `get_competition(competition, files = NULL, path = NULL, cache_dir = NULL)` | Download (whole archive or selected files) and read a competition's data. Returns a single data frame if there is exactly one supported file, otherwise a named list of data frames. |
| `list_competition_files(competition)` | List a competition's files. Returns a data frame: `file`, `size_bytes`, `size`, `creation_date`. |

> Note (current Kaggle API): the `size` column is always `NA` — Kaggle no longer sends a human-readable size — and `get_competition(files = ...)` may download the full competition archive first and extract just the requested file(s), because Kaggle has retired the per-file download endpoint.

Both accept either a **slug** (`"nfl-big-data-bowl-2027"`) or a **kaggle.com link**
(`"https://www.kaggle.com/competitions/nfl-big-data-bowl-2027"`). Slugs must be **quoted** —
unquoted `nfl-big-data-bowl-2027` is parsed by R as subtraction.

## Examples

```r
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

Supported formats (same readers as `get_dataset()`): `csv`, `tsv`, `xls(x)`, `json`,
`rds`, `parquet`, `ods`, `shp`, `geojson`, `feather`.

## Authentication

Credentials are resolved automatically, in this order (see [`.kaggle_auth()`](R/utils.R) in `R/utils.R`):

1. `KAGGLE_USERNAME` + `KAGGLE_KEY` environment variables → **Basic auth**
2. `kaggle.json` token file → **Basic auth** (searched in `KAGGLE_CONFIG_DIR`,
   `~/.kaggle`, `USERPROFILE/.kaggle`, `R_USER/.kaggle`)
3. `~/.kaggle/access_token` (newer CLI, OAuth login) → **Bearer auth**

**No configuration needed** if you use the official Kaggle CLI — its files are found
automatically. To set up manually:

- Classic token: kaggle.com → Settings → API → **Create New Token** → save as
  `C:/Users/<you>/.kaggle/kaggle.json`, **or**
- Env vars via `usethis::edit_r_environ()`: `KAGGLE_USERNAME=...`, `KAGGLE_KEY=...`

Note: `access_token_cache.json` only stores a SHA-256 *fingerprint* of the token plus
your username — the real secret is in `~/.kaggle/access_token`, which is what the
package reads.

## Errors you may see

| Message | Meaning / fix |
|---|---|
| `HTTP 401/403 ... accepted its rules` | Not logged in / token invalid / **haven't joined the competition** — visit the rules URL in the message and accept. |
| `Competition ... was not found (HTTP 404)` | Wrong slug — check the competition page. |
| `No supported data files found in the unzipped contents.` | Archive had none of the supported formats. |
| `The server returned a web page instead of data` | Login/session issue — re-authenticate on kaggle.com and retry. |

## Implementation notes

- New internals in [`R/utils.R`](R/utils.R): `.kaggle_homes()`, `.read_kaggle_json()`,
  `.read_kaggle_access_token()`, `.kaggle_auth()`, `.competition_slug()`,
  `.stop_for_competition()`, `.fetch_competition()`, plus the shared reader helpers
  (`.data_files_in()`, `.read_data_file()`, `.data_names()`, `.read_all_data_files()`)
  now used by **both** `get_dataset()` and `get_competition()`.
- Endpoints used: `competitions/data/list/{slug}`, `competitions/data/download-all/{slug}`,
  `competitions/data/download/{slug}/{file}`.
- Safe extraction: format detected by magic bytes; zip-slip paths rejected; a `.complete`
  marker prevents interrupted downloads being treated as cached.
- Security: credentials stay in memory only, never printed or written; all requests are
  HTTPS to `www.kaggle.com`.
- No `reticulate` — pure `httr` + `jsonlite`; no new package dependencies.
- CLI flag equivalents: `-c` maps to nothing on the wire (it's just the competition
  argument); `--p ./foo` maps to `path = "./foo"`.

## Docs

R help: `?get_competition`, `?list_competition_files` (also in
[`man/get_competition.Rd`](man/get_competition.Rd) and
[`man/list_competition_files.Rd`](man/list_competition_files.Rd)).
Re-run `roxygen2::roxygenise()` after editing the roxygen comments in
[`R/get_competition.R`](R/get_competition.R).
