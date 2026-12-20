# ⏰ Late filing cost, `late_filing_cost()`

What a late income tax return costs in fee and interest.

> [!NOTE]
> These are estimates for learning, not professional tax advice.

**📑 Contents:** [How it works](#-how-it-works) · [Worked example](#-worked-example) · [Using it](#-using-it) · [Left out](#-left-out) · [Sources](#-sources)

## 🧮 How it works

```mermaid
flowchart LR
    A["📅 Filing date<br/>and due date"] --> B["⏱️ Months late"]
    C["💼 Total income"] --> D["💸 Fee under 234F"]
    B --> E["📈 Interest under 234A<br/>1% a month"]
    F["🧾 Tax unpaid"] --> E
    D --> G["⏰ Cost of<br/>filing late"]
    E --> G

    classDef input fill:#E3F2FD,stroke:#1E88E5,color:#0D47A1;
    classDef step fill:#FFF8E1,stroke:#FB8C00,color:#E65100;
    classDef out fill:#E8F5E9,stroke:#43A047,color:#1B5E20;
    class A,C,F input;
    class B,D,E step;
    class G out;
```

| Part | Rule | Label |
|---|---|---|
| Fee (234F) | None up to ₹2,50,000 of income; ₹1,000 up to ₹5,00,000; ₹5,000 above | ₹5,000 **Official**, the rest **Secondary** |
| Interest (234A) | 1% of unpaid tax for each month or part month after the due date | **Secondary** |
| Due date | 31 July after the financial year, unless you give `due_date` | **Secondary** |

## 📝 Worked example

Income ₹12,00,000, ₹20,000 unpaid, filed 15 September 2026: fee ₹5,000 and interest ₹400, **₹5,400** in all.

## 🔌 Using it

Give a vector of total incomes, or a data frame with an `id` column (no repeats). `print()`, `summary()` and `plot()` work on the result.

### 📥 Inputs

| Input | Default | Meaning |
|---|---|---|
| `total_income` (`x` for a vector) | required | Total taxable income, ₹ |
| `tax_unpaid` | required | Tax unpaid on the due date |
| `filing_date` | required | Date of filing |
| `due_date` | 31 July | Due date, if yours differs |
| `financial_year` | none | Required when `due_date` is not given |

### 📤 Outputs

| Column | Meaning |
|---|---|
| `id`, `total_income`, `tax_unpaid`, `due_date`, `filing_date` | The inputs |
| `months_late` | Months or part months |
| `late_fee` | Section 234F fee |
| `interest` | Section 234A interest |
| `total_cost` | Fee plus interest |

### ▶️ Example

```r
library(arthacalc)
late_filing_cost(1200000, tax_unpaid = 20000, filing_date = "2026-09-15", financial_year = 2025)
```

### ⛔ Errors

Filing after 31 December of the year due, a bad date, a negative amount, or neither `due_date` nor `financial_year`.

## 🚧 Left out

Returns filed after 31 December, interest under 234B and 234C, and rounding the unpaid tax. The fee assumes a return was required when income is above ₹2,50,000; your basic exemption may be higher. Business and audit cases have later due dates.

## 🔗 Sources

- **Official:** [ITR-1 FAQ](https://www.incometax.gov.in/iec/foportal/help/all-topics/e-filing-services/ITR1-FAQ)
- **Secondary:** [Interest and fees (IndiaFilings)](https://www.indiafilings.com/income-tax/interest-fee-penalty)
