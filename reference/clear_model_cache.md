# Delete cached downloads

Removes models and data kept in this package's default cache directory.
A \`cache_dir\` you chose yourself is never touched.

## Usage

``` r
clear_model_cache(older_than = 0, ask = interactive())
```

## Arguments

- older_than:

  Only delete downloads that are at least this many days old. The
  default, \`0\`, deletes everything.

- ask:

  Ask for confirmation first?

## Value

The paths of the deleted downloads, invisibly.

## See also

\[load_model()\]

## Examples

``` r
if (FALSE) { # \dontrun{
clear_model_cache(older_than = 90)
} # }
```
