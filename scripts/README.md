# Study scripts

Use a numbered directory for each step as the original scripts are added. Retain script filenames when other files depend on them. Record the exact commands in [workflow.sh](../workflow.sh).

| Suggested directory | Input | Expected product |
| --- | --- | --- |
| `01_geochemistry/` | Core metadata and measurements | Depth profiles and matched sample table |
| `02_read_qc/` | Paired reads | Filtered reads and QC summary |
| `03_ssu_profiles/` | Filtered reads and SSU references | Taxon counts and within-sample percentages |
| `04_genome_recovery/` | 2018 reads grouped by core | Nonredundant MAGs and quality table |
| `05_genome_profiles/` | MAGs, marker proteins and mapped reads | Genome trees and iTOL tracks |
| `06_anme_phylogeny/` | ANME-2d and reference sequences | Alignments, trees and AAI matrix |
| `07_molecular_dating/` | Alignment, topology, calibrations and control files | Posterior ages and dated tree |
| `08_pathways/` | DiTing pathway abundance table | Scaled values, row maxima and heatmaps |
| `09_population_genomics/` | MAG–sample observations | Mixed-model tests, diagnostics and boxplots |

## Per-script documentation

Copy this block into each analysis directory and replace the bracketed fields.

```markdown
### [Script name and figure panels]

- Purpose — [analysis or transformation]
- Environment — [software versions and dependencies]
- Inputs — [file paths, column definitions and units]
- Command — [exact command from the repository root]
- Outputs — [filenames and expected contents]
- Verification — [reference values or other checks]
- Runtime — [measured time and hardware]
```
