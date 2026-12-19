# Illustrative example for Figure 1b using synthetic SSU read counts.
args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) {
  stop("Usage: Rscript examples/relative_abundance.R examples/counts.tsv")
}

counts <- read.delim(args[1], colClasses = c(sample = "character"))
columns <- c("anme2d", "archaea", "bacteria")
if (!all(c("sample", columns) %in% names(counts)) || !nrow(counts)) {
  stop("Expected sample, anme2d, archaea and bacteria in a nonempty TSV file.")
}
if (anyNA(counts$sample) || any(!nzchar(counts$sample)) || anyDuplicated(counts$sample)) {
  stop("Each sample must have a unique identifier.")
}
valid_counts <- function(x) {
  is.numeric(x) && all(is.finite(x) & x >= 0 & x == floor(x))
}
if (!all(vapply(counts[columns], valid_counts, logical(1))) ||
    any(counts$anme2d > counts$archaea)) {
  stop("Use nonnegative integer counts. ANME-2d is a subset of Archaea.")
}

percentage <- function(part, total) {
  ifelse(total > 0, 100 * as.numeric(part) / total, NA_real_)
}
prokaryotes <- as.numeric(counts$archaea) + counts$bacteria
result <- data.frame(
  sample = counts$sample,
  anme2d_pct_archaea = percentage(counts$anme2d, counts$archaea),
  anme2d_pct_prokaryotes = percentage(counts$anme2d, prokaryotes)
)
write.table(result, file = stdout(), sep = "\t", row.names = FALSE, quote = FALSE)
