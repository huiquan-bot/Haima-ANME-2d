# ANME-2d abundance calculation

## Requirements

Install [R](https://cran.r-project.org/) and check that `Rscript --version` works in your terminal. The calculation uses base R and runs on a desktop computer without additional R packages or reference databases. The optional [shell wrapper](../workflow.sh) requires Bash.

## Run the example

From the repository root, run the R script on the [synthetic count table](../examples/counts.tsv).

```sh
Rscript examples/relative_abundance.R examples/counts.tsv
```

The output is a tab-separated table with one row per sample. Compare it with [expected.tsv](../examples/expected.tsv), or use Bash to run and check the example automatically.

```sh
bash workflow.sh --check
```

A successful check prints `Example output matches examples/expected.tsv.` and exits with status 0.

## Use your own counts

Prepare a tab-separated file with one header row and one record per sample.

| Column | Contents |
| --- | --- |
| `sample` | Unique sample identifier |
| `anme2d` | Reads assigned to ANME-2d |
| `archaea` | All archaeal reads, including ANME-2d |
| `bacteria` | All bacterial reads |

Use nonnegative integer counts. The ANME-2d count must be no larger than the archaeal count. Run the following command from the repository root with your table saved as `counts.tsv`.

```sh
Rscript examples/relative_abundance.R counts.tsv > observed.tsv
```

The output columns `anme2d_pct_archaea` and `anme2d_pct_prokaryotes` give percentages on a 0–100 scale. A zero denominator produces `NA`. For example, `demo_C` has no archaeal reads and 75 bacterial reads, so its two results are `NA` and 0%.

The [Bash wrapper](../workflow.sh) runs the same calculation. Use `bash workflow.sh` for the example or `bash workflow.sh counts.tsv` for your own table.
