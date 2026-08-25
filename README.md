
### Transcriptome: RNA-seq Data Analysis


# RNA-seq Analysis Workflow

<img src="RNA-seq_QC.png" alt="RNAseq_QC" width="600"/>

## 1. Quality Control

Key QC metrics:
- rRNA contamination rate 
- Percentage of aligned coding bases (Picard RnaSeqMetrics) 
- Insert size distribution (Qualimap bamqc) 
- STAR alignment summary statistics

Tier2: sample passed
rrna_contam_perct<=35 &&
picard_RnaMetrics_perct>=5 (PF_BASES/PF_ BASES)

STAR_log files per sample were collected as well to evaluate the mapping quality


#### 2. Data Processing

**Pre-processing:** Adapter trimming and low-quality base removal (Trimmomatic)

**Alignment:** STAR (splice-aware, two-pass mapping)
- Reference genome: GRCh38 primary assembly
- Annotation: Gencode v38
- create a genome index (consistent with the software version)
human genome build- “GRCh38.primary_assembly.genome.fa”
annotation file  - “gencode.v8.annotation.gtf”

**Quantification:** HTSeq-count → per-gene raw count matrix
- counting: using the resulting BAM files as input to htseq-count/0.11.0 to obtain the raw counts per gene per sample, then merging per-sample read counts into the final expression matrix [[Code]](003_htseq_parallel_sbatch_v3_grch37.sh)


## 3. Batch Effect Assessment and Correction

- **BatchQC** was used to investigate the batch effect. Two input files are required:
  - A gene by sample matrix with gene IDs in the first column and sample IDs as column headers. The cells contain quantile normalized expression values.
  - A metadata file with sample IDs in the first column and information about the samples in the remainder. It should include the suspected batch variables, such as Sequencing Platform, Date, Biopsy Site, etc., as well as your classifier (e.g. tumor type).
- **ComBat-seq** was used to adjust the batch effect: it takes an untransformed raw count matrix and a known batch variable as input.
- **Optional:** filter out low-expression genes using the `filterByExpr` function from edgeR.