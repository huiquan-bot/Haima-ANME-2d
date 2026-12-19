# Installation and use

## Abundance example

The example requires only base R. Install [R](https://cran.r-project.org/) and check that `Rscript --version` works in your terminal. No package installation or specialised hardware is needed for this example.

From the repository root, run

```sh
Rscript examples/relative_abundance.R examples/counts.tsv > observed.tsv
```

Compare the three rows in `observed.tsv` with [the expected table](../examples/expected.tsv). Values are percentages. The script assigns `NA` when a denominator is zero.

To use your own count table, replace `examples/counts.tsv` with a tab-separated file containing one row per sample. Use a unique identifier in `sample` and nonnegative integer counts in `anme2d`, `archaea` and `bacteria`. Include ANME-2d in the archaeal total.

## Study workflows

Add one entry per analysis environment when the archived scripts have been checked. Record installation and run times separately for the small demo and the complete workflow.

| Documentation | Information to add |
| --- | --- |
| System | Tested OS and version, CPU, memory, storage and any special hardware |
| Dependencies | Exact package versions, reference releases and environment files |
| Installation | Commands from a clean environment and measured installation time |
| Demo | Command, input path, expected files, validation checks and run time |
| Study data | How to obtain inputs and replace example paths with study paths |
| Reproduction | Figure panels, software-generated outputs and manual layout steps |
