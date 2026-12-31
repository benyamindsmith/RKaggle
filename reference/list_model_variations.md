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
# \donttest{
list_model_variations("qwen-lm/qwen2.5")
#>       framework               variation version
#> 36         gguf           0.5b-instruct       1
#> 37         gguf           1.5b-instruct       1
#> 38         gguf            14b-instruct       1
#> 39         gguf            32b-instruct       1
#> 40         gguf             3b-instruct       1
#> 41         gguf            72b-instruct       1
#> 42         gguf             7b-instruct       1
#> 1  transformers                    0.5b       1
#> 2  transformers           0.5b-instruct       1
#> 3  transformers       0.5b-instruct-awq       1
#> 4  transformers 0.5b-instruct-gptq-int4       1
#> 5  transformers 0.5b-instruct-gptq-int8       1
#> 6  transformers                    1.5b       1
#> 7  transformers           1.5b-instruct       1
#> 8  transformers       1.5b-instruct-awq       1
#> 9  transformers 1.5b-instruct-gptq-int4       1
#> 10 transformers 1.5b-instruct-gptq-int8       1
#> 11 transformers                     14b       1
#> 12 transformers            14b-instruct       1
#> 13 transformers        14b-instruct-awq       1
#> 14 transformers  14b-instruct-gptq-int4       1
#> 15 transformers  14b-instruct-gptq-int8       1
#> 16 transformers                     32b       1
#> 17 transformers            32b-instruct       1
#> 18 transformers        32b-instruct-awq       1
#> 19 transformers  32b-instruct-gptq-int4       1
#> 20 transformers  32b-instruct-gptq-int8       1
#> 21 transformers                      3b       1
#> 22 transformers             3b-instruct       1
#> 23 transformers         3b-instruct-awq       1
#> 24 transformers   3b-instruct-gptq-int4       1
#> 25 transformers   3b-instruct-gptq-int8       1
#> 26 transformers                     72b       1
#> 27 transformers            72b-instruct       1
#> 28 transformers        72b-instruct-awq       1
#> 29 transformers  72b-instruct-gptq-int4       1
#> 30 transformers  72b-instruct-gptq-int8       1
#> 31 transformers                      7b       1
#> 32 transformers             7b-instruct       1
#> 33 transformers         7b-instruct-awq       1
#> 34 transformers   7b-instruct-gptq-int4       1
#> 35 transformers   7b-instruct-gptq-int8       1
#>                                                    handle
#> 36                   qwen-lm/qwen2.5/gguf/0.5b-instruct/1
#> 37                   qwen-lm/qwen2.5/gguf/1.5b-instruct/1
#> 38                    qwen-lm/qwen2.5/gguf/14b-instruct/1
#> 39                    qwen-lm/qwen2.5/gguf/32b-instruct/1
#> 40                     qwen-lm/qwen2.5/gguf/3b-instruct/1
#> 41                    qwen-lm/qwen2.5/gguf/72b-instruct/1
#> 42                     qwen-lm/qwen2.5/gguf/7b-instruct/1
#> 1                     qwen-lm/qwen2.5/transformers/0.5b/1
#> 2            qwen-lm/qwen2.5/transformers/0.5b-instruct/1
#> 3        qwen-lm/qwen2.5/transformers/0.5b-instruct-awq/1
#> 4  qwen-lm/qwen2.5/transformers/0.5b-instruct-gptq-int4/1
#> 5  qwen-lm/qwen2.5/transformers/0.5b-instruct-gptq-int8/1
#> 6                     qwen-lm/qwen2.5/transformers/1.5b/1
#> 7            qwen-lm/qwen2.5/transformers/1.5b-instruct/1
#> 8        qwen-lm/qwen2.5/transformers/1.5b-instruct-awq/1
#> 9  qwen-lm/qwen2.5/transformers/1.5b-instruct-gptq-int4/1
#> 10 qwen-lm/qwen2.5/transformers/1.5b-instruct-gptq-int8/1
#> 11                     qwen-lm/qwen2.5/transformers/14b/1
#> 12            qwen-lm/qwen2.5/transformers/14b-instruct/1
#> 13        qwen-lm/qwen2.5/transformers/14b-instruct-awq/1
#> 14  qwen-lm/qwen2.5/transformers/14b-instruct-gptq-int4/1
#> 15  qwen-lm/qwen2.5/transformers/14b-instruct-gptq-int8/1
#> 16                     qwen-lm/qwen2.5/transformers/32b/1
#> 17            qwen-lm/qwen2.5/transformers/32b-instruct/1
#> 18        qwen-lm/qwen2.5/transformers/32b-instruct-awq/1
#> 19  qwen-lm/qwen2.5/transformers/32b-instruct-gptq-int4/1
#> 20  qwen-lm/qwen2.5/transformers/32b-instruct-gptq-int8/1
#> 21                      qwen-lm/qwen2.5/transformers/3b/1
#> 22             qwen-lm/qwen2.5/transformers/3b-instruct/1
#> 23         qwen-lm/qwen2.5/transformers/3b-instruct-awq/1
#> 24   qwen-lm/qwen2.5/transformers/3b-instruct-gptq-int4/1
#> 25   qwen-lm/qwen2.5/transformers/3b-instruct-gptq-int8/1
#> 26                     qwen-lm/qwen2.5/transformers/72b/1
#> 27            qwen-lm/qwen2.5/transformers/72b-instruct/1
#> 28        qwen-lm/qwen2.5/transformers/72b-instruct-awq/1
#> 29  qwen-lm/qwen2.5/transformers/72b-instruct-gptq-int4/1
#> 30  qwen-lm/qwen2.5/transformers/72b-instruct-gptq-int8/1
#> 31                      qwen-lm/qwen2.5/transformers/7b/1
#> 32             qwen-lm/qwen2.5/transformers/7b-instruct/1
#> 33         qwen-lm/qwen2.5/transformers/7b-instruct-awq/1
#> 34   qwen-lm/qwen2.5/transformers/7b-instruct-gptq-int4/1
#> 35   qwen-lm/qwen2.5/transformers/7b-instruct-gptq-int8/1
# }
```
