# Which regime has the lower tax

Which regime has the lower tax

## Usage

``` r
better_regime(difference)
```

## Arguments

- difference:

  new regime tax less old regime tax

## Value

`"new"`, `"old"` or `"same"` (within half a paisa), `NA` where
`difference` is missing

## Examples

``` r
better_regime(c(-5000, 0, 8000))
#> [1] "new"  "same" "old" 
```
