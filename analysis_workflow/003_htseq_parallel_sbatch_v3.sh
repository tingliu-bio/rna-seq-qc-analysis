#!/bin/bash
#
#SBATCH -N 1 # Ensure that all cores are on one machine
#SBATCH -p himem
#SBATCH -c 6
#SBATCH --mem=61440M
#SBATCH -t 3-00:00 # Runtime in D-HH:MM
#SBATCH -J htseq
#SBATCH --array=0-23 # job array index - number of jobs = numb of unique samples in file_path folder; e.g. 6samples then --array=0-5

module load HTSeq/0.11.0


work_path=$SLURM_SUBMIT_DIR
cd ${work_path}

if [ ! -d  $work_path/count_out ]
then mkdir -p $work_path/count_out
fi

files_location=${work_path}/all_bams
out_path=${work_path}/count_out
cd $out_path

genomic_ref="/cluster/projects/kridelgroup/resources/Gencode_human/hg38/STAR_genome_Files"
#ls ${file_path}/*.r1_paired.fq.gz  > ${work_path}/bam_files_list.txtt

samples=${work_path}/bam_files_list.txt
echo $sample
prefixs=($(cat $samples))
echo $prefixs
input_fq1=${prefixs[${SLURM_ARRAY_TASK_ID}]}

if [[ "$input_fq1" =~ ${files_location}/(.*)Aligned.sortedByCoord.out.bam ]]
 then
	echo "$input_fq1"
	prefix="${BASH_REMATCH[1]}"
	echo "$prefix"
  htseq-count -f bam -r pos -m union -s reverse ${input_fq1} ${genomic_ref}/gencode.v38.primary_assembly.annotation.gtf >$prefix  && echo "$num htSeq done"

#the "-r pos" is necessary here if your bam/sam file is not sorted by name the read mates in two consecutive lines, otherwise you will have 2x read count per gene
#another option is sorting the bam/sam files, then you can use "-r name' option, like running the command as below first
#samtools sort -n -O bam -o ${prefix}.namesorted.bam ${input_fq1}

fi
