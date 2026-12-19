# Haima ANME-2d

## Overview

**Genome-resolved marine Methanoperedenaceae reveal recurrent enrichment in low-methane cold-seep microhabitats**

We compared microbial communities and sediment geochemistry across six cold-seep cores collected at Haima in the South China Sea in 2018 and 2020. We used 25 metagenomes to profile microbial communities and the 12 metagenomes from 2018 to reconstruct genomes, assess metabolic potential and compare population genomic variation among ANME lineages.

[Quick start](#quick-start) · [Dependencies](#dependencies) · [Pipeline steps](#pipeline-steps) · [Analysis inputs and outputs](scripts/README.md)

## Quick start

Calculate the percentage of ANME-2d reads among archaeal reads and among all prokaryotic reads. The example uses three synthetic samples and requires only base R.

```sh
Rscript examples/relative_abundance.R examples/counts.tsv
```

In `demo_A`, 20 of 80 archaeal reads belong to ANME-2d (25%). The same 20 reads account for 10% of the 200 archaeal and bacterial reads combined. The script returns `NA` for a zero denominator.

Run `bash workflow.sh --check` to compare the example with the [expected output](examples/expected.tsv). The [run guide](docs/SETUP.md) describes the input format for your own samples.

## Dependencies

| Analysis | Software and reference databases |
| --- | --- |
| Read processing | fastp 0.19.5, BBMap 38.92 |
| Community profiling | phyloFlash 3.4.2, SILVA 138.1, VSEARCH 2.28.1, QIIME 2 2024.1, BWA-MEM, CoverM 0.3.1 |
| Assembly | SPAdes 3.15.4, MEGAHIT |
| Binning and refinement | databinning 1.0.0, MetaBAT 2 (2.15 and 2.9.1), MetaDecoder 1.0.16, MetaBinner 1.4.4, COMEBin 1.0.3, MAGScoT 1.0.0, SemiBin2 2.2.0, Vamb 5.0.2, DAS Tool |
| Genome quality and dereplication | MDMcleaner 0.8.7, CheckM2 1.1.0, dRep 3.4.0 |
| Taxonomy and phylogeny | GTDB-Tk 2.6.1 with GTDB R226 (community MAGs), GTDB-Tk 2.4.0 with GTDB R220 (ANME genome tree), BLASTN with GTDB archaeal SSU R207, MAFFT 7.520, trimAl 1.4, IQ-TREE 3 (3.0.1 for the ANME trees), iTOL, CompareM 0.1.2 |
| Molecular dating | MCMCTree (PAML), Tracer |
| Metabolic and population profiling | DiTing 0.95, inStrain 1.7.5 |
| Statistics and plotting | R 4.4.2, lme4 1.1-38, pbkrtest 0.5.5, Python 3.12.4, Matplotlib 3.8.4 |

## Pipeline steps

### 1. Read processing and MAG reconstruction

We trimmed adapters and filtered reads with fastp, then removed reads matching the `hg19_main_mask_ribo_animal_allplant_allfungus` reference with BBMap. We used the filtered read pairs from all 25 libraries for community profiling and the 12 libraries from 2018 for genome reconstruction.

[Songze Chen’s MetaGenome-MAG-Analysis](https://github.com/SongzeCHEN/MetaGenome-MAG-Analysis/tree/cc206cd0c9c448e96bc352492027f3f49c4b56da/Mag_analysis) provides reference scripts for [read processing](https://github.com/SongzeCHEN/MetaGenome-MAG-Analysis/blob/cc206cd0c9c448e96bc352492027f3f49c4b56da/Mag_analysis/01_Raw_Sequence_Quality_Control_FastpBBmap.sh), [binning of co-assemblies](https://github.com/SongzeCHEN/MetaGenome-MAG-Analysis/blob/cc206cd0c9c448e96bc352492027f3f49c4b56da/Mag_analysis/03c_mkBinMutipleSample_withCoassembleMutipleSample_Metabat2VambSemibin2.sh#L54-L67) and [genome quality assessment](https://github.com/SongzeCHEN/MetaGenome-MAG-Analysis/blob/cc206cd0c9c448e96bc352492027f3f49c4b56da/Mag_analysis/04_final_mags_MDMcleaner_drep_gtdbtk_iqtree_metabolic_coverM.sh#L136-L175). The table summarises the two assembly strategies used at Haima.

| Stage | Individual assemblies | Co-assemblies |
| --- | --- | --- |
| Input | One library per assembly | Libraries from the same sediment core |
| Assembly | SPAdes with k-mer sizes 21, 33, 55, 77, 99 and 127 | MEGAHIT with k-mer sizes 31, 59, 87, 115 and 143 |
| Binning | Multi-sample binning in databinning with MetaBAT 2 v2.15, MetaDecoder, MetaBinner and COMEBin | SemiBin2 (`single_easy_bin`), Vamb and MetaBAT 2 v2.9.1 |
| Refinement | MAGScoT | DAS Tool consolidated the eight MetaBAT 2 bin sets |

We retained contigs longer than 1 kb and estimated coverage by mapping reads from the same core with BWA-MEM through CoverM. For co-assemblies, we ran MetaBAT 2 with a minimum contig length of 1,500 bp and all eight combinations of `--maxP` (60 or 95), `--minS` (60 or 95) and `--maxEdges` (200 or 500).

We screened bins with MDMcleaner and assessed genome quality with CheckM2. We retained genomes with ≥50% completeness and ≤10% contamination and dereplicated them at 99% average nucleotide identity with dRep (`-comp 50 -con 10 -sa 0.99`). We classified the 331 representative metagenome-assembled genomes (MAGs) with GTDB-Tk using GTDB R226.

### 2. SSU rRNA gene-based community profiling

We reconstructed small-subunit (SSU) rRNA genes with phyloFlash, collapsed identical sequences with VSEARCH and assigned taxonomy with QIIME 2 against SILVA 138.1. We mapped reads to the nonredundant sequences with BWA-MEM and counted mapped reads with CoverM (`count`, `--min-read-percent-identity 1 --min-read-aligned-percent 1`).

We grouped Methanoperedenaceae reads as ANME-2d and kept unresolved ANME-2a/2b reads in a separate group. Both percentages use the same ANME-2d read count for each sample.

| Measure | Calculation |
| --- | --- |
| ANME-2d within Archaea (%) | 100 × ANME-2d reads / archaeal reads |
| ANME-2d within prokaryotes (%) | 100 × ANME-2d reads / (archaeal reads + bacterial reads) |

The [R example](examples/relative_abundance.R) calculates both percentages from sample-level counts.

### 3. Phylogenetic and comparative genomic analyses

The commands below use relative paths and the standard `iqtree3` executable name. The two GTDB-Tk analyses use separate reference releases.

#### Community trees and MAG abundance

We classified the 331 Haima MAGs in a single GTDB-Tk run with GTDB R226. The classification included 32 archaeal and 299 bacterial genomes.

```bash
gtdbtk classify_wf --genome_dir 01_MAGs_331 --out_dir gtdbtk_results \
  --extension fa --cpus 32 --pplacer_cpus 8
```

We analysed archaeal and bacterial marker alignments separately in IQ-TREE 3, midpoint-rooted the two trees and annotated them in iTOL. We estimated MAG abundance using the TPM metric in CoverM. Within each core and domain, we summed each MAG’s TPM across depths and divided by the sum for all MAGs. For the tree rings, we applied log₁₀(TPM + 1) to each sample value before summing and normalising.

#### ANME-2d 16S rRNA gene tree

We compared Haima 16S rRNA gene sequences with reference sequences, including historical Larsen B clones. We checked assignments with BLASTN against the archaeal subset of GTDB SSU R207, aligned the sequences with MAFFT (`--auto --anysymbol`) and trimmed the alignment with trimAl. The final alignment contained 106 sequences and 896 nucleotide positions.

```bash
iqtree3 -s trimal_16s.aln -m MFP -bb 1000 -nt AUTO
```

#### ANME-2d genome tree

We used GTDB-Tk 2.4.0 with GTDB R220 to obtain the archaeal marker alignment for 76 genomes. The alignment comprised 70 reference genomes, three Haima ANME-2d MAGs and three ANME-2a/2b outgroups. We used the GTDB-Tk user alignment as the input to IQ-TREE (10,101 amino acid positions).

```bash
gtdbtk classify_wf --genome_dir dereplicated_genomes --out_dir gtdb_76 \
  -x fa --cpus 32 --skip_ani_screen
gzip -dc gtdb_76/align/gtdbtk.ar53.user_msa.fasta.gz > anme-2d_frontie.fasta
iqtree3 -s anme-2d_frontie.fasta -m MFP -bb 1000 -nt AUTO
```

For both ANME trees, we used IQ-TREE 3.0.1 with ModelFinder and 1,000 ultrafast bootstrap replicates. The best-fitting models under BIC were GTR+F+R4 for the 16S rRNA gene alignment and Q.PLANT+F+I+R5 for the protein alignment. The recorded random seeds were 929274 and 523442, respectively.

#### Pairwise average amino acid identity

We excluded the three outgroups and calculated average amino acid identity (AAI) for all 2,628 unique pairs of the remaining 73 genomes with CompareM 0.1.2. The commands below use a separate directory containing the 73 ingroup genomes in FASTA format with the `.fa` extension.

```bash
comparem aai_wf --cpus 32 --file_ext fa genomes_73 comparem_results
python3 scripts/aai_matrix.py comparem_results/aai/aai_summary.tsv > AAI_mean_matrix.tsv
```

The [matrix conversion script](scripts/aai_matrix.py) reads the `Mean AAI` column, mirrors each pair across the diagonal and assigns 100% self-identity. The resulting 73 × 73 matrix contains one row and one column per genome.

### 4. Divergence-time estimation

We estimated node ages with MCMCTree in PAML using a concatenated protein alignment, an archaeal tree topology and soft bounds on selected deep nodes. We inspected parameter traces and effective sample sizes in Tracer and summarised the posterior age of the divergence between the Haima lineage and its closest sampled non-marine relatives.

### 5. Community metabolic profiling

We used DiTing to estimate community-level metabolic potential across the 12 libraries from 2018. We selected carbon, nitrogen and sulfur pathways and markers from `pathways_relative_abundance.tab` and divided each sample value by the maximum for its row. We retained the unscaled row maximum alongside the normalised values.

### 6. Population genomic analyses

We mapped reads from the 2018 libraries to 17 MAGs representing ANME-1, ANME-2a, ANME-2c, ANME-2d and ANME-3. We ran `inStrain profile` with default settings and summarised linkage disequilibrium (D′), pN/pS and single-nucleotide variant density per kilobase for each MAG–sample pair.

We used a minimum mean genome coverage of 10× for the primary analysis and 5× for the sensitivity analysis. We applied a logit transformation to D′ and a natural logarithm to pN/pS and variant density. For each metric and coverage threshold, we fitted a linear mixed-effects model by restricted maximum likelihood in lme4.

```r
response ~ lineage + (1 | MAG) + (1 | sample)
```

We tested the overall lineage effect with a Kenward–Roger F test in pbkrtest, comparing the full model with a model retaining both random intercepts and omitting lineage. We plotted observations on their original scales.
