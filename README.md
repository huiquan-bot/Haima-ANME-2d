# Haima ANME-2d

**Genome-resolved marine Methanoperedenaceae reveal recurrent enrichment in low-methane cold-seep microhabitats**

We profiled 25 metagenomes from six sediment cores collected at the Haima cold seep in the South China Sea in 2018 and 2020. The 12 libraries from 2018 yielded 331 metagenome-assembled genomes (MAGs).

## Quick start

Run either example from the repository root using base R or Python 3. Both use synthetic data.

```sh
Rscript examples/relative_abundance.R examples/counts.tsv
python3 scripts/aai_matrix.py examples/aai_summary.tsv
```

Expected outputs · [ANME-2d percentages](examples/expected.tsv) · [Average amino acid identity (AAI) matrix](examples/aai_expected.tsv)

## Analyses

| Analysis | Scope |
| --- | --- |
| [MAG reconstruction](docs/ANALYSES.md#mag-reconstruction) | Read filtering, assembly, binning and genome selection |
| [Community profiling](docs/ANALYSES.md#community-profiling) | ANME-2d as a percentage of archaeal and prokaryotic SSU reads |
| [Phylogeny and AAI](docs/ANALYSES.md#phylogeny-and-aai) | Community trees, ANME-2d phylogenies and AAI across 73 genomes |
| [Divergence times](docs/ANALYSES.md#divergence-times) | Bayesian dating of the Haima lineage |
| [Metabolic potential](docs/ANALYSES.md#metabolic-potential) | Carbon, nitrogen and sulfur pathways across 12 libraries |
| [Population genomics](docs/ANALYSES.md#population-genomics) | Variation across 17 MAGs from five ANME lineages |

[Run with your own data](scripts/README.md) · [Software versions](docs/ANALYSES.md#software-versions) · [Songze Chen’s MAG workflow](https://github.com/SongzeCHEN/MetaGenome-MAG-Analysis/tree/cc206cd0c9c448e96bc352492027f3f49c4b56da/Mag_analysis)
