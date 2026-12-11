#!/bin/bash
#SBATCH -N 1 # Ensure that all cores are on one machine
#SBATCH -p himem
#SBATCH -c 2
#SBATCH --mem=61440M
#SBATCH -t 00-6:00 # Runtime in D-HH:MM
#SBATCH -J map_rrna
#SBATCH --array=0-30

work_path=$SLURM_SUBMIT_DIR
cd ${work_path}


module load bwa/0.7.15
module load samtools/1.9

if [ ! -d  $work_path/combined_fq ]
then mkdir -p $work_path/combined_fq
fi

if [ ! -d  $work_path/flagstat_report ]
then mkdir -p $work_path/flagstat_report
fi

ref_bundle="resources/rrna_ref"
files_location=${work_path}/clean_fq
combined_path=${work_path}/combined_fq
out_path=${work_path}/flagstat_report

samples=${work_path}/fq1_files_list.txt
echo $sample
prefixs=($(cat $samples))
echo $prefixs
input_fq1=${prefixs[${SLURM_ARRAY_TASK_ID}]}

if [[ "$input_fq1" =~ ${files_location}/(.*).r1_paired.fq.gz ]]
 then
        echo "$input_fq1"
        prefix="${BASH_REMATCH[1]}"
        echo "$prefix"
cat "${files_location}/${prefix}.r1_paired.fq.gz" "${files_location}/${prefix}.r2_paired.fq.gz" >"${combined_path}/${prefix}_concat.fq.gz"  && echo "** $prefix concat done **"
bwa mem -M -p -t 4 -R "@RG\tID:$prefix\tPL:ILLUMINA\tSM:$prefix" "${ref_bundle}/human_all_rRNA_mod.fasta" "${combined_path}/${prefix}_concat.fq.gz" | samtools view -bS - > "${combined_path}/${prefix}.bam" && echo "** $prefix bwa mem done **"  ## -p here is for smart pairing, get away with the error message "[mem_sam_pe] paired reads have different names:" for some samples
samtools flagstat "${combined_path}/${prefix}.bam" >${out_path}/${prefix}_flagstat.tsv && echo "** $prefix flagstat done **"

fi
