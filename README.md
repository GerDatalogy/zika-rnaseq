# Zika RNA-seq analysis

This project reproduces a simplified RNA-seq workflow based on the study:

**Zika Virus Targets Human Cortical Neural Precursors and Attenuates Their Growth**  
Cell Stem Cell, 2016.

## Project goal

The goal of this project is to analyze how Zika virus infection affects gene expression in human neural progenitor cells.

The analysis compares:

- mock control samples
- Zika-infected samples

## Data sources

- GEO Series: GSE78711
- SRA BioProject: PRJNA313294

## Workflow

1. Obtain sequence reads as FASTQ files
2. Obtain the human reference genome and gene annotation
3. Align reads to the human genome with HISAT2
4. Generate sorted and indexed BAM files
5. Visualize BAM files in IGV
6. Count reads per gene with featureCounts
7. Perform differential expression analysis with DESeq2
8. Separate significant, upregulated, and downregulated genes

## Files generated

- FASTQ files: `reads/`
- BAM files: `bam/`
- BAM index files: `bam/*.bai`
- Read count table: `results/simple_counts_clean.txt`
- DESeq2 results: `results/zika_deseq2_results.csv`
- Significant genes: `results/zika_significant_genes.csv`
- Upregulated genes: `results/zika_upregulated_genes.csv`
- Downregulated genes: `results/zika_downregulated_genes.csv`

## Results

This was a training-scale analysis using 1,000,000 reads per sample.

Using adjusted p-value threshold `padj < 0.05`, the analysis found:

- 1864 significant genes
- 903 upregulated genes in Zika-infected samples
- 961 downregulated genes in Zika-infected samples

## Notes

Large files such as FASTQ, BAM, BAI, reference genomes, and genome indices are not committed to GitHub.

Only scripts, metadata, and small result files are version controlled.
