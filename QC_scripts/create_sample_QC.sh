
current_path=$PWD
mkdir sample_QC
cd sample_QC
mkdir input_bams
mkdir clean_reads

cd $current_path/sample_QC/input_bams
ln -s $current_path/STAR_out/*Aligned.sortedByCoord.out.bam ./
ls $PWD/*.bam >../bam_list.txt


cd $current_path/sample_QC/clean_reads
ln -s $current_path/cleanfq/*_paired.fq.gz ./
ls $PWD/*r1_paired.fq.gz >../fq1_files_list.txt

cd ..
cp /RNAseq_resources/sample_QC_hg38/*.sh ./

sbatch qualimap_sbatch_BAM_QC_forloop_sbatch_hg38.sh
sbatch qualimap_sbatch_RNA_QC_forloop_sbatch_hg38.sh

sbatch picard_collectRnaSeqMetrics_forloop_sbatch_v38.sh
sbatch 001_mapping2rRNA_samtools_flagstats_forloop_sbatch_2024.sh


