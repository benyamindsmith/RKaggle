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
#' list_competition_files("nfl-big-data-bowl-2027")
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
      resp,
      as = "parsed", type = "application/json", simplifyVector = FALSE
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
      if (!is.list(x)) {
        return(NA_character_)
      }
      sub(paste0("^", slug, "/"), "", x$name %||% NA_character_)
    }, character(1)),
    size_bytes = vapply(entries, function(x) {
      if (!is.list(x)) {
        return(NA_real_)
      }
      as.numeric(x$totalBytes %||% NA_real_)
    }, numeric(1)),
    size = rep(NA_character_, length(entries)),
    creation_date = vapply(entries, function(x) {
      if (!is.list(x)) {
        return(NA_character_)
      }
      x$creationDate %||% NA_character_
    }, character(1)),
    stringsAsFactors = FALSE
  )
}
