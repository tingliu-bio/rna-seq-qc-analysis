#!/bin/bash
#SBATCH -N 1 # Ensure that all cores are on one machine
#SBATCH -p himem
#SBATCH -c 2
#SBATCH --mem=31440M
#SBATCH -t 4-20:00 # Runtime in D-HH:MM
#SBATCH -J Picard_RNAQC

work_path=$SLURM_SUBMIT_DIR
cd ${work_path}

module load picard/2.6.0

if [ ! -d  $work_path/picard_RnaMetrics ]
then mkdir -p $work_path/picard_RnaMetrics
fi

files_location=${work_path}/input_bams
out_path=${work_path}/picard_RnaMetrics
#cd $out_path

genomic_ref="/cluster/projects/kridelgroup/resources/Gencode_human/hg38/STAR_genome_Files"
#ls ${files_location}/*.bam > ${work_path}/bam_list.txt
samples="${work_path}/bam_list.txt"


for input_bam in `cat ${samples}`
do
if [[ "$input_bam" =~ ${files_location}/(.*)Aligned.sortedByCoord.out.bam ]]
 then
 echo "$input_bam"
 prefix="${BASH_REMATCH[1]}"
 echo "$prefix"
java -jar $picard_dir/picard.jar CollectRnaSeqMetrics I=${input_bam} O=$out_path/${prefix} STRAND_SPECIFICITY=NONE REFERENCE_SEQUENCE=/cluster/projects/kridelgroup/resources/Gencode_human/hg38/STAR_genome_Files/GRCh38.primary_assembly.genome.fa REF_FLAT=/cluster/projects/kridelgroup/resources/Gencode_human/hg38/supp/refFlat.txt && echo "$prefix picard rnaseq done"

fi
done

