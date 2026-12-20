# ➗ Interest, `interest_value()`

Simple or compound interest on an amount, at a rate you supply.

> [!NOTE]
> These are estimates for learning, not financial advice.

**📑 Contents:** [How it works](#-how-it-works) · [Worked example](#-worked-example) · [Using it](#-using-it) · [Left out](#-left-out) · [Sources](#-sources)

## 🧮 How it works

```mermaid
flowchart LR
    A["💰 Amount, rate<br/>and years"] --> B{"➗ Simple or<br/>compound?"}
    B -->|Simple| C["P × r × t"]
    B -->|Compound| D["P × ((1 + r÷m)^(m×t) − 1)"]
    C --> E["📈 Interest and<br/>final amount"]
    D --> E

    classDef input fill:#E3F2FD,stroke:#1E88E5,color:#0D47A1;
    classDef step fill:#FFF8E1,stroke:#FB8C00,color:#E65100;
    classDef out fill:#E8F5E9,stroke:#43A047,color:#1B5E20;
    class A input;
    class B,C,D step;
    class E out;
```

With principal `P`, yearly rate `r`, `t` years and `m` additions a year:

```
simple      I = P · r · t
compound    I = P · ((1 + r/m)^(m·t) − 1)
```

## 📝 Worked example

₹1,00,000 at 10% for 3 years: **₹30,000** simple, **₹33,100** compound yearly.

## 🔌 Using it

Give a vector of amounts, or a data frame with an `id` column (no repeats). `print()`, `summary()` and `plot()` work on the result.

### 📥 Inputs

| Input | Default | Meaning |
|---|---|---|
| `principal` (`x` for a vector) | required | Amount, ₹ |
| `rate` | required | Yearly rate in percent |
| `years` | required | Number of years |
| `type` | `"simple"` | `"simple"` or `"compound"` |
| `per_year` | `1` | Times a year interest is added, for compound |

### 📤 Outputs

| Column | Meaning |
|---|---|
| `id`, `principal`, `rate`, `years`, `type`, `per_year` | The inputs |
| `interest` | Interest earned or charged |
| `value` | Principal plus interest |

### ▶️ Example

```r
library(arthacalc)
interest_value(100000, rate = 10, years = 3)
interest_value(100000, rate = 10, years = 3, type = "compound", per_year = 4)
```

### ⛔ Errors

A negative or missing number, an unknown `type`, or `per_year` below 1.

## 🚧 Left out

Day count conventions, tax on interest and changing rates.

## 🔗 Sources

Standard financial mathematics; there are no rule tables.
