# 📊 Growth rate, `cagr()`

The steady yearly rate that turns a starting value into an end value.

> [!NOTE]
> These are estimates for learning, not investment advice.

**📑 Contents:** [How it works](#-how-it-works) · [Worked example](#-worked-example) · [Using it](#-using-it) · [Left out](#-left-out) · [Sources](#-sources)

## 🧮 How it works

```mermaid
flowchart LR
    A["💼 Start value"] --> C["📐 (end ÷ start)<br/>^(1 ÷ years) − 1"]
    B["🏁 End value<br/>and years"] --> C
    C --> D["📊 Growth rate<br/>per year"]

    classDef input fill:#E3F2FD,stroke:#1E88E5,color:#0D47A1;
    classDef step fill:#FFF8E1,stroke:#FB8C00,color:#E65100;
    classDef out fill:#E8F5E9,stroke:#43A047,color:#1B5E20;
    class A,B input;
    class C step;
    class D out;
```

```
cagr = (end / start)^(1 / years) − 1
```

## 📝 Worked example

₹1,00,000 to ₹2,00,000 in 5 years: **14.87%** a year.

## 🔌 Using it

Give a vector of starting values, or a data frame with an `id` column (no repeats). `print()`, `summary()` and `plot()` work on the result.

### 📥 Inputs

| Input | Default | Meaning |
|---|---|---|
| `start_value` (`x` for a vector) | required | Value at the start, above 0 |
| `end_value` | required | Value at the end |
| `years` | required | Years between, above 0 |

### 📤 Outputs

| Column | Meaning |
|---|---|
| `id`, `start_value`, `end_value`, `years` | The inputs |
| `cagr` | Growth rate, percent a year |

### ▶️ Example

```r
library(arthacalc)
cagr(100000, end_value = 200000, years = 5)
```

### ⛔ Errors

A start value or years of 0 or less, or a negative number.

## 🚧 Left out

`xirr()` and IRR, for money paid in or out on several dates.

## 🔗 Sources

Standard financial mathematics; there are no rule tables.
