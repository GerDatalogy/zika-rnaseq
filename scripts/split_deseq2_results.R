# Read DESeq2 results
res <- read.csv(
  "results/zika_deseq2_results.csv",
  row.names = 1,
  check.names = FALSE
)

# Significant genes by adjusted p-value
sig <- subset(res, !is.na(padj) & padj < 0.05)

# Upregulated in Zika
up <- subset(sig, log2FoldChange > 0)

# Downregulated in Zika
down <- subset(sig, log2FoldChange < 0)

# Save files
write.csv(sig, "results/zika_significant_genes.csv")
write.csv(up, "results/zika_upregulated_genes.csv")
write.csv(down, "results/zika_downregulated_genes.csv")

cat("Significant genes:", nrow(sig), "\n")
cat("Upregulated genes:", nrow(up), "\n")
cat("Downregulated genes:", nrow(down), "\n")
