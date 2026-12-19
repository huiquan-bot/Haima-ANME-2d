#!/usr/bin/env bash
# Study workflow template. Fill in each step with the verified study commands.
# Keep paths relative to the repository root and document dependencies in docs/SETUP.md.
set -euo pipefail

# 01_geochemistry
# Input: Core metadata and measurements
# Output: Depth profiles and matched sample table
# TODO: insert the archived command here.

# 02_read_qc
# Input: Paired reads
# Output: Filtered reads and QC summary
# TODO: insert the archived command here.

# 03_ssu_profiles
# Input: Filtered reads and SSU references
# Output: Taxon counts and within-sample percentages
# TODO: insert the archived command here.

# 04_genome_recovery
# Input: 2018 reads grouped by core
# Output: Nonredundant MAGs and quality table
# TODO: insert the archived command here.

# 05_genome_profiles
# Input: MAGs, marker proteins and mapped reads
# Output: Genome trees and iTOL tracks
# TODO: insert the archived command here.

# 06_anme_phylogeny
# Input: ANME-2d and reference sequences
# Output: Alignments, trees and AAI matrix
# TODO: insert the archived command here.

# 07_molecular_dating
# Input: Alignment, topology, calibrations and control files
# Output: Posterior ages and dated tree
# TODO: insert the archived command here.

# 08_pathways
# Input: DiTing pathway abundance table
# Output: Scaled values, row maxima and heatmaps
# TODO: insert the archived command here.

# 09_population_genomics
# Input: MAG–sample observations
# Output: Mixed-model tests, diagnostics and boxplots
# TODO: insert the archived command here.

# Replace this guard when the workflow is ready to run.
echo "Study workflow under preparation. See README.md for the standalone demo." >&2
exit 1
