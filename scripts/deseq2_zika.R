library(DESeq2)

# Read count table
counts <- read.delim(
  "results/simple_counts_clean.txt",
  header = TRUE,
  row.names = 1,
  check.names = FALSE
)

# Rename columns to clean sample names
colnames(counts) <- c(
  "Mock1_1",
  "Mock2_1",
  "ZIKV1_1",
  "ZIKV2_1",
  "Mock1_2",
  "Mock2_2",
  "ZIKV1_2",
  "ZIKV2_2"
)

# Make gene names unique if needed
rownames(counts) <- make.unique(rownames(counts))

# Sample information
coldata <- data.frame(
  row.names = colnames(counts),
  condition = factor(c(
    "mock",
    "mock",
    "zika",
    "zika",
    "mock",
    "mock",
    "zika",
    "zika"
  ))
)

# Create DESeq2 object
dds <- DESeqDataSetFromMatrix(
  countData = round(counts),
  colData = coldata,
  design = ~ condition
)

# Keep genes with enough reads
dds <- dds[rowSums(counts(dds)) > 10, ]

# Run differential expression
dds <- DESeq(dds)

# Compare zika vs mock
res <- results(dds, contrast = c("condition", "zika", "mock"))

# Sort by adjusted p-value
res <- res[order(res$padj), ]

# Save results
write.csv(as.data.frame(res), "results/zika_deseq2_results.csv")

# Save normalized counts
norm_counts <- counts(dds, normalized = TRUE)
write.csv(norm_counts, "results/zika_normalized_counts.csv")

print("DESeq2 analysis finished.")
