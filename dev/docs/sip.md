# 📈 Monthly investment (SIP), `sip_value()`

What the same amount invested every month may grow to. The return is your assumption, not a promise.

> [!NOTE]
> These are illustrations, not investment advice.

**📑 Contents:** [How it works](#-how-it-works) · [Worked example](#-worked-example) · [Using it](#-using-it) · [Left out](#-left-out) · [Sources](#-sources)

## 🧮 How it works

```mermaid
flowchart LR
    A["💸 Monthly amount"] --> D["📐 A × ((1 + i)^n − 1) ÷ i × (1 + i)"]
    B["📈 Yearly return<br/>÷ 12 = i"] --> D
    C["⏳ Months n"] --> D
    D --> E["🏁 Value at the end,<br/>amount invested and gain"]

    classDef input fill:#E3F2FD,stroke:#1E88E5,color:#0D47A1;
    classDef step fill:#FFF8E1,stroke:#FB8C00,color:#E65100;
    classDef out fill:#E8F5E9,stroke:#43A047,color:#1B5E20;
    class A,B,C input;
    class D step;
    class E out;
```

With monthly rate `i = r / 12` and `n` months, paid at the **start** of each month:

```
value = A · ((1 + i)^n − 1) / i · (1 + i)
```

With a zero return the value is `A · n`.

## 📝 Worked example

₹10,000 a month at 12% for 10 years: invested ₹12,00,000, value **₹23,23,391**.

## 🔌 Using it

Give a vector of monthly amounts, or a data frame with an `id` column (no repeats). `print()`, `summary()` and `plot()` work on the result.

### 📥 Inputs

| Input | Default | Meaning |
|---|---|---|
| `monthly` (`x` for a vector) | required | Amount each month, ₹ |
| `rate` | required | Assumed yearly return in percent |
| `years` | required | Years, a whole number of months |

### 📤 Outputs

| Column | Meaning |
|---|---|
| `id`, `monthly`, `rate`, `years` | The inputs |
| `invested` | Total paid in |
| `gain` | Value less invested |
| `value` | Final value |

### ▶️ Example

```r
library(arthacalc)
sip_value(10000, rate = 12, years = 10)
```

### ⛔ Errors

A negative or missing number, or a part month.

## 🚧 Left out

Step-up SIP, the monthly amount needed for a goal, fund charges and tax.

## 🔗 Sources

Standard financial mathematics; there are no rule tables.
