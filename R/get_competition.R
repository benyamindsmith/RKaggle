#' Download and Read a Competition's Data from Kaggle
#'
#' This function retrieves a competition's data from Kaggle by downloading the
#' competition archive (or the requested files individually) and then reads all
#' supported files contained in it. The function returns a single data frame if
#' there is only one file detected and a named list of data frames otherwise.
#' Competitions are handled by a different Kaggle API subset than datasets: they
#' are keyed by a single competition slug (not "username/dataset-name") and the
#' download endpoints require authentication, so you need a Kaggle API token and
#' you must have joined the competition and accepted its rules.
#'
#' @param competition A character string specifying the competition slug on
#'   Kaggle (e.g. "nfl-big-data-bowl-2027"), optionally a kaggle.com link (e.g.
#'   "https://www.kaggle.com/competitions/nfl-big-data-bowl-2027").
#' @param files An optional character vector of file names to download
#'   individually instead of the entire competition archive. File names must
#'   match those reported by \code{list_competition_files()}.
#' @param path An optional local directory. When supplied, the extracted
#'   competition files are copied here; folders that don't exist are created.
#' @param cache_dir An optional directory used to cache downloads between
#'   calls. The default (\code{NULL}) uses a temporary directory that is
#'   removed when the R session ends.
#'
#' @details Authentication uses the \code{KAGGLE_USERNAME} and
#'   \code{KAGGLE_KEY} environment variables, or your Kaggle token file
#'   (\code{kaggle.json} or the newer \code{access_token_cache.json}, in
#'   \code{~/.kaggle/} or \code{KAGGLE_CONFIG_DIR})
#'   as used by the official Kaggle CLI — being logged in on the website alone
#'   is not enough for API calls. Create an API token at
#'   \url{https://www.kaggle.com/settings} if you don't have one. If Kaggle
#'   answers with HTTP 401/403, you are either not authenticated or you have
#'   not yet accepted the competition's rules. When no \code{files} are
#'   specified, the whole competition is downloaded as a single ZIP archive and
#'   extracted. The supported file formats and their readers are the same as
#'   for \code{get_dataset()}:
#' \itemize{
#'   \item \code{readr::read_csv} for CSV files.
#'   \item \code{readr::read_tsv} for TSV files.
#'   \item \code{readxl::read_excel} for xls/xlsx files.
#'   \item \code{jsonlite::fromJSON} for JSON files.
#'   \item \code{readRDS} for RDS files.
#'   \item \code{arrow::read_parquet} for Parquet files.
#'   \item \code{readODS::read_ods} for ODS files.
#'   \item \code{sf::read_sf} for SHP and GEOJSON files.
#'   \item \code{arrow::read_feather} for Feather files.
#' }
#' The function stops with an error if any of the following occur:
#' \itemize{
#'   \item The HTTP request fails (unauthenticated, rules not accepted, or
#'   unknown competition).
#'   \item No supported data files are found in the downloaded contents.
#' }
#'
#' @returns A single dataframe if the competition contains exactly one
#'   supported file, otherwise a named list of dataframes corresponding to the
#'   files that were able to be read by \code{get_competition()}.
#'
#' @examples
#' \donttest{
#'   # Download and read a whole competition (requires authentication and
#'   # having accepted the competition's rules)
#'   bdb <- get_competition("nfl-big-data-bowl-2027")
#'
#'   # Save the extracted files to a local folder
#'   bdb <- get_competition("nfl-big-data-bowl-2027", path = "./bdb")
#'
#'   # Download only some of the files
#'   file_list <- list_competition_files("nfl-big-data-bowl-2027")
#'   bdb <- get_competition("nfl-big-data-bowl-2027", files = file_list$file[1:2])
#' }
#'
#' @import httr readr withr readxl jsonlite arrow sf
#' @export
get_competition <- function(competition, files = NULL, path = NULL, cache_dir = NULL) {
  if (!is.character(competition) || length(competition) != 1L || is.na(competition)) {
    stop("`competition` must be a single string, e.g. \"nfl-big-data-bowl-2027\" ",
         "or \"https://www.kaggle.com/competitions/titanic\".",
         call. = FALSE
    )
  }
  if (!is.null(files) && (!is.character(files) || anyNA(files))) {
    stop("`files` must be a character vector of competition file names ",
         "(see list_competition_files()).",
         call. = FALSE
    )
  }
  
  slug <- .competition_slug(competition)
  # Kaggle's file listing now prefixes names with "slug/"; accept either form.
  if (!is.null(files)) {
    files <- sub(paste0("^", slug, "/"), "", files)
  }
  target <- .fetch_competition(slug, files, cache_dir)
  
  # Copy the extracted files into `path`, recreating any subdirectories.
  if (!is.null(path)) {
    dir.create(path, recursive = TRUE, showWarnings = FALSE)
    extracted <- list.files(target, full.names = TRUE, recursive = TRUE, no.. = TRUE)
    for (f in extracted) {
      dest <- file.path(path, substr(f, nchar(target) + 2L, nchar(f)))
      dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
      file.copy(f, dest, overwrite = TRUE)
    }
  }
  
  .read_all_data_files(target, recursive = TRUE)
}

#' List a Competition's Data Files on Kaggle
#'
#' This function lists the files available for a Kaggle competition, returning a
#' data frame with one row per file. It is the reliable way to discover a
#' competition's files, because the per-competition file listing is kept more up
#' to date than the global competition metadata. Authentication is required.
#'
#' @param competition A character string specifying the competition slug on
#'   Kaggle (e.g. "nfl-big-data-bowl-2027") or a kaggle.com link.
#'
#' @details Sends GET requests to Kaggle's \code{competitions/data/list}
#'   endpoint (following its \code{nextPageToken} pagination), authenticated
#'   with the \code{KAGGLE_USERNAME} and \code{KAGGLE_KEY} environment
#'   variables or your Kaggle token file.
#'
#' @returns A data frame with columns \code{file} (the file name, without the
#'   competition prefix, as needed by \code{get_competition(files = ...)}),
#'   \code{size_bytes}, \code{size} (kept for compatibility; \code{NA} with the
#'   current API) and \code{creation_date}.
#'
#' @examples
#' \donttest{
#'   list_competition_files("nfl-big-data-bowl-2027")
#' }
#'
#' @import httr jsonlite
#' @export
list_competition_files <- function(competition) {
  if (!is.character(competition) || length(competition) != 1L || is.na(competition)) {
    stop("`competition` must be a single string, e.g. \"nfl-big-data-bowl-2027\".",
         call. = FALSE
    )
  }
  
  slug <- .competition_slug(competition)
  base_url <- sprintf("%s/competitions/data/list/%s", .kaggle_api, slug)
  
  # Kaggle paginates this endpoint: {"files": [...], "nextPageToken": "",
  # "hasNextPageToken": <bool>} (older builds used a "fileList" field).
  # File names come back prefixed with "slug/", which we strip below.
  entries <- list()
  seen_tokens <- character(0)
  token <- ""
  repeat {
    url <- if (nzchar(token)) {
      paste0(base_url, "?pageToken=", utils::URLencode(token))
    } else {
      base_url
    }
    resp <- httr::GET(url, .kaggle_auth())
    .stop_for_competition(resp, slug)
    content <- httr::content(
      resp, as = "parsed", type = "application/json", simplifyVector = FALSE
    )
    
    page <- content$files %||% content$fileList
    msg <- content$message %||% content$detail %||% content$error
    if (is.null(page) || length(page) == 0L || !is.list(page[[1]])) {
      stop(
        "No files are listed for competition '", slug, "'",
        if (!is.null(msg)) paste0(" (Kaggle says: ", msg, ")"),
        ". If this is a rules or membership issue, accept the competition's ",
        "rules at https://www.kaggle.com/competitions/", slug, "/rules.",
        call. = FALSE
      )
    }
    entries <- c(entries, page)
    
    token <- content$nextPageToken %||% ""
    if (!nzchar(token) || token %in% seen_tokens || length(seen_tokens) >= 50L) {
      break
    }
    seen_tokens <- c(seen_tokens, token)
  }
  
  if (length(entries) == 0L) {
    stop("No files are listed for competition '", slug, "'.", call. = FALSE)
  }
  
  data.frame(
    file = vapply(entries, function(x) {
      if (!is.list(x)) return(NA_character_)
      sub(paste0("^", slug, "/"), "", x$name %||% NA_character_)
    }, character(1)),
    size_bytes = vapply(entries, function(x) {
      if (!is.list(x)) return(NA_real_)
      as.numeric(x$totalBytes %||% NA_real_)
    }, numeric(1)),
    size = rep(NA_character_, length(entries)),
    creation_date = vapply(entries, function(x) {
      if (!is.list(x)) return(NA_character_)
      x$creationDate %||% NA_character_
    }, character(1)),
    stringsAsFactors = FALSE
  )
}
