# Popular interest vs scientific evidence for medical cannabis

7COM1079 Team Research and Development Project, Group 102, University of Hertfordshire, 2026.

## Research question

Is there a correlation between popular interest in cannabis as a treatment for a health condition and the strength of scientific evidence for that treatment?

- **H0:** There is no correlation between popular interest in cannabis as a treatment for a health condition and the strength of scientific evidence for that treatment.
- **H1:** There is a correlation between popular interest in cannabis as a treatment for a health condition and the strength of scientific evidence for that treatment.

| Role | Column in `data/CanabisBenefits.csv` | Data type |
|---|---|---|
| Dependent variable | `popular interest` (number of Google search results) | Ratio |
| Independent variable | `evidence score` (0 = harmful, 1 = no/insufficient evidence, 6 = strong) | Ordinal |

Test: Spearman's rank correlation, two-sided, alpha = 0.05. The histogram (Figure 2) shows the dependent variable is not normal, so the module's decision tree points to Spearman.

## Data

`data/CanabisBenefits.csv` is dataset ds064, "Medical Marijuana & CBD" (Kaggle), compiled by Information is Beautiful: 69 rows (one per health condition) and 14 columns. The raw file is never edited by hand. All cleaning happens in `R/01_load_clean.R`.

## How to run

1. Open `7com1079-group102-cannabis-evidence.Rproj` in RStudio. This sets the working directory to the repository root.
2. Open `Analysis.R` and click **Source**, or run `Rscript Analysis.R` from the repository root.
3. Outputs: Figure 1 (scatterplot) and Figure 2 (histogram) in `figures/`; the console output in `output/Rscript.log`; Tables 1 and 2 as CSV in `output/`.

Base R only: there are no packages to install. Tested with R 4.3 and R 4.6.

## Structure

```
Analysis.R    runs the five steps below in order
R/            01_load_clean, 02_describe, 03_histogram,
              04_spearman_test, 05_scatterplot
data/         raw dataset (read-only)
figures/      figures used in the report (written by the scripts)
output/       Rscript.log (test output), Table1/Table2 CSVs, git_log.txt (Appendix B)
```

## Result

Spearman's rho = 0.067, p = 0.585, n = 69, so we fail to reject H0 (see `output/Rscript.log`).

## Team

| Member | GitHub | Owns |
|---|---|---|
| Sathwik Reddy Kumbam | Sathwik66-alt | Repository, `01_load_clean.R`, `Analysis.R`, data set section, final assembly |
| Karthikeya Kosuru | kk25acz | `02_describe.R`, introduction |
| Meghana Muddu | MeghanaMuddu | `03_histogram.R`, background research, references |
| Tharun Kesana | tk25abj | `04_spearman_test.R`, analysis, conclusions |
| Tharun Raj Gogula | Tharunraj07 | `05_scatterplot.R`, visualisation |

How we work together: see `CONTRIBUTING.md`.
