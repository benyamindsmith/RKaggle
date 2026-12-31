#' Delete cached downloads
#'
#' Removes models and data kept in this package's default cache directory. A
#' `cache_dir` you chose yourself is never touched.
#'
#' @param older_than Only delete downloads that are at least this many days
#'   old. The default, `0`, deletes everything.
#' @param ask Ask for confirmation first?
#' @return The paths of the deleted downloads, invisibly.
#' @seealso [load_model()]
#' @examples
#' \dontrun{
#' clear_model_cache(older_than = 90)
#' }
#' @export
clear_model_cache <- function(older_than = 0, ask = interactive()) {
  root <- .default_cache_dir()
  entries <- list.dirs(root, recursive = FALSE)
  age <- as.numeric(difftime(Sys.time(), file.mtime(entries), units = "days"))
  entries <- entries[age >= older_than]
  if (!length(entries)) {
    message("Nothing to delete in ", root)
    return(invisible(character(0)))
  }

  files <- list.files(entries, recursive = TRUE, full.names = TRUE, all.files = TRUE)
  size <- sum(file.size(files), na.rm = TRUE)
  message(
    "Cached in ", root, " (", round(size / 1024^2, 1), " MB):\n  ",
    paste(basename(entries), collapse = "\n  ")
  )
  if (ask && !.ask_yes_no("Delete these downloads?")) {
    return(invisible(character(0)))
  }
  unlink(entries, recursive = TRUE)
  if (!length(list.files(root, all.files = TRUE, no.. = TRUE))) {
    unlink(root, recursive = TRUE)
    .consent_env[["cache"]] <- NULL
  }
  invisible(entries)
}
