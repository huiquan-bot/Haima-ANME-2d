# Running the scripts

## ANME-2d relative abundance

[relative_abundance.R](../examples/relative_abundance.R) uses base R to calculate ANME-2d percentages within Archaea and within all prokaryotes. See the [input format and run instructions](../docs/SETUP.md). The optional [Bash wrapper](../workflow.sh) checks the example with `bash workflow.sh --check`.

## Pairwise AAI matrix

[aai_matrix.py](aai_matrix.py) converts the CompareM 0.1.2 summary into a symmetric matrix of mean amino acid identities using the Python 3 standard library.

From the repository root, run the [three-genome example](../examples/aai_summary.tsv) and compare the output with [aai_expected.tsv](../examples/aai_expected.tsv).

```sh
python3 scripts/aai_matrix.py examples/aai_summary.tsv
```

To process your own CompareM output, run

```sh
python3 scripts/aai_matrix.py comparem_results/aai/aai_summary.tsv > AAI_mean_matrix.tsv
```

The input must include the header fields `#Genome A`, `Genome B` and `Mean AAI`. Supply one record per unordered pair. The script checks for duplicate pairs, missing comparisons among the listed genomes and values outside 0–100%. It sorts genome identifiers alphabetically and sets the diagonal to 100%.
