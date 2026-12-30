# List a Kaggle model's variations

Lists every framework/variation of a public Kaggle model, to help find
the handle to pass to \[load_model()\].

## Usage

``` r
list_model_variations(model)
```

## Arguments

- model:

  \`"owner/model"\` or a \`https://www.kaggle.com/models/owner/model\`
  link.

## Value

A data frame with columns \`framework\`, \`variation\`, \`version\`
(latest version number) and \`handle\`.

## See also

\[load_model()\]

## Examples

``` r
if (FALSE) { # \dontrun{
kaggle_variations("qwen-lm/qwen2.5")
} # }
```
