# Analysis inputs and outputs

The six analyses in the [workflow overview](../README.md#pipeline-steps) use different subsets of the Haima libraries. Community profiling covers both sampling years. Genome reconstruction, metabolic profiling and population genomics use the 2018 libraries.

| Analysis | Inputs | Outputs |
| --- | --- | --- |
| 1. Read processing and MAG reconstruction | Paired reads and core assignments | Quality-filtered reads, 331 representative MAGs and genome quality estimates |
| 2. SSU rRNA gene-based community profiling | Filtered reads from 25 libraries and SILVA 138.1 | Taxon counts and relative abundances within Archaea and within prokaryotes |
| 3. Phylogenetic and comparative genomic analyses | MAGs, sample-level TPM estimates, 16S rRNA gene sequences and reference genomes | Community trees, abundance tracks, ANME phylogenies and a pairwise AAI matrix |
| 4. Divergence-time estimation | Marker protein alignment, tree topology and calibration constraints | Posterior node ages and a dated tree |
| 5. Community metabolic profiling | Filtered reads from 12 libraries and DiTing pathway estimates | Relative pathway profiles and unscaled row maxima |
| 6. Population genomic analyses | Reads from 12 libraries and 17 ANME MAGs | MAG–sample metrics, lineage tests and sensitivity analyses |

## Code in this repository

[relative_abundance.R](../examples/relative_abundance.R) converts per-sample SSU counts into two ANME-2d percentages. [workflow.sh](../workflow.sh) runs this calculation and provides an automated check against the [expected output](../examples/expected.tsv). See the [run guide](../docs/SETUP.md) for input requirements and usage.

[aai_matrix.py](aai_matrix.py) converts the tab-separated summary from CompareM 0.1.2 into a symmetric matrix of mean amino acid identities. It uses only the Python 3 standard library. From the repository root, run

```sh
python3 scripts/aai_matrix.py comparem_results/aai/aai_summary.tsv > AAI_mean_matrix.tsv
```

The input must include the header fields `#Genome A`, `Genome B` and `Mean AAI`. Supply one record per unordered pair. The script checks for duplicate pairs, missing comparisons among the listed genomes and values outside 0–100%. It orders the genome identifiers alphabetically and writes the matrix to standard output.
