# Haima ANME-2d

## Overview

**Genome-resolved marine Methanoperedenaceae reveal recurrent enrichment in low-methane cold-seep microhabitats**

We compared microbial communities and sediment geochemistry across six cold-seep cores collected at Haima in the South China Sea in 2018 and 2020. We used 25 metagenomes to profile microbial communities and the 12 metagenomes from 2018 to reconstruct genomes, assess metabolic potential and compare population genomic variation among ANME lineages.

> **Repository in preparation.** The [small example](#quick-start) illustrates the two abundance measures used in Figure 1b. The workflow outline identifies where the original study scripts, inputs and commands will be added.

[Dependencies](#dependencies) · [Pipeline steps](#pipeline-steps) · [Figure index](#figure-index) · [Data access](#data-access)

## Quick start

The example uses three synthetic samples and base R. It reads counts of SSU rRNA gene reads assigned to ANME-2d, all archaea and all bacteria. Archaeal counts already include ANME-2d.

From the repository root, run

```sh
Rscript examples/relative_abundance.R examples/counts.tsv
```

Compare the output with [expected.tsv](examples/expected.tsv). For sample `demo_A`, 20 of 80 archaeal reads belong to ANME-2d (25%). Including the 120 bacterial reads brings the total to 200 prokaryotic reads (10% ANME-2d). A zero denominator gives `NA`.

## Dependencies

| Analysis | Software and reference databases |
| --- | --- |
| Read processing | fastp 0.19.5, BBMap 38.92 |
| Community profiling | phyloFlash 3.4.2, SILVA 138.1, VSEARCH 2.28.1, QIIME 2 2024.1, BWA-MEM, CoverM 0.3.1 |
| Assembly | SPAdes 3.15.4, MEGAHIT |
| Binning and refinement | databinning 1.0.0, MetaBAT 2 (2.15 and 2.9.1), MetaDecoder 1.0.16, MetaBinner 1.4.4, COMEBin 1.0.3, MAGScoT 1.0.0, SemiBin2 2.2.0, Vamb 5.0.2, DAS Tool |
| Genome quality and dereplication | MDMcleaner 0.8.7, CheckM2 1.1.0, dRep 3.4.0 |
| Taxonomy and phylogeny | GTDB-Tk with GTDB R226, BLASTN with GTDB archaeal SSU R207, MAFFT 7.520, trimAl 1.4, IQ-TREE 3.0.0, iTOL, CompareM |
| Molecular dating | MCMCTree (PAML), Tracer |
| Metabolic and population profiling | DiTing 0.95, inStrain 1.7.5 |
| Statistics and plotting | R 4.4.2, lme4 1.1-38, pbkrtest 0.5.5, Python 3.12.4, Matplotlib 3.8.4 |

The [setup and run guide](docs/SETUP.md) records the environment, installation steps and timing information for each workflow as it is added.

## Pipeline steps

The numbered sections correspond to the editable blocks in [workflow.sh](workflow.sh). Use the [script index](scripts/README.md) to record commands, file formats and expected outputs.

### 1. Sediment geochemistry and sample metadata

Link measurements to the cruise, core and sediment horizon or surface habitat. Retain separate identifiers for living-clam and dead-shell surface sediments. Plot methane, sulfate, dissolved inorganic carbon and its carbon isotope composition against depth.

### 2. Read quality control

Trim adapters and filter low-quality reads with fastp. Remove reads matching the contaminant reference with BBMap. Retain paired reads and record counts per library.

### 3. SSU rRNA gene profiling

Reconstruct and classify SSU rRNA genes, map reads to the nonredundant sequences and aggregate counts by taxon and sample. Calculate the two ANME-2d percentages from the same count table.

| Measure | Calculation |
| --- | --- |
| Within Archaea | 100 × ANME-2d reads / archaeal reads |
| Within prokaryotes | 100 × ANME-2d reads / (archaeal reads + bacterial reads) |

### 4. Assembly, binning and genome selection

Assemble individual 2018 libraries and co-assemble libraries within each core. Refine candidate bins and retain genomes with at least 50% completeness and at most 10% contamination. Dereplicate at 99% average nucleotide identity.

### 5. Genome taxonomy, abundance and community trees

Assign taxonomy with GTDB-Tk and estimate genome abundance with CoverM. Infer separate archaeal and bacterial marker-protein trees. Generate annotation tracks for taxonomy, genome quality and abundance.

### 6. ANME-2d phylogeny and genome similarity

Compare the Haima sequences with reference sequences and historical Larsen B clones. Infer separate trees from 16S rRNA genes and 36 concatenated single-copy marker proteins. Calculate pairwise average amino acid identity.

### 7. Divergence-time estimation

Use the concatenated marker alignment, tree topology and calibration constraints for Bayesian dating with MCMCTree. Inspect traces and effective sample sizes in Tracer.

### 8. Community metabolic profiles

Summarise carbon, nitrogen and sulfur pathways from DiTing output. For each row, divide by its maximum across the 12 libraries and retain the unscaled maximum for the figure.

### 9. Population genomic analysis

Use inStrain profiles to compare linkage disequilibrium (D′), pN/pS and SNV density across five ANME lineages. Retain MAG–sample pairs with mean coverage ≥10× for the primary analysis and ≥5× for the sensitivity analysis. Fit mixed-effects models with lineage as a fixed effect and crossed random intercepts for MAG and sample.

## Figure index

| Figure | Analysis | Steps |
| --- | --- | --- |
| Fig. 1 | Geochemistry, community profiles and both ANME-2d percentages | 1–3 |
| Fig. 2 | Genome phylogenies, quality and abundance | 4–5 |
| Fig. 3 | 16S rRNA gene and genome phylogenies | 6 |
| Fig. 4 | Carbon, nitrogen and sulfur pathway profiles | 8 |
| Fig. 5 | Population genomic variation at ≥10× coverage | 9 |
| Fig. S1 | Sedimentary organic carbon, nitrogen and stable isotopes | 1 |
| Fig. S2 | Archaeal, bacterial and combined community composition | 2–3 |
| Fig. S3 | Pairwise amino acid identity | 6 |
| Fig. S4 | Population genomic variation at ≥5× coverage | 9 |
| Fig. S5 | Time-calibrated archaeal phylogeny | 7 |

## Data access

| Dataset | Identifier | Sample key |
| --- | --- | --- |
| Metagenomic reads | [PRJNA1554010](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA1554010) | Supplementary Table S1 |
| 2018 genome assemblies | [PRJEB129291](https://www.ebi.ac.uk/ena/browser/view/PRJEB129291) | Supplementary Table S4 |
| Reference genomes and sequences | Individual accessions | Supplementary Table S5 |

<!-- Before release, add the verified links to the study input tables, the citation and the authors' chosen software licence. -->
