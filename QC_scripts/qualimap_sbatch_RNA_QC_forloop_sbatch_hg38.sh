#!/bin/bash
#SBATCH -N 1 # Ensure that all cores are on one machine
#SBATCH -p himem
#SBATCH -c 2
#SBATCH --mem=61440M
#SBATCH -t 4-10:00 # Runtime in D-HH:MM
#SBATCH -J RNA-seq_QC

work_path=$SLURM_SUBMIT_DIR
cd ${work_path}

module load qualimap/2.2

if [ ! -d  $work_path/RNAseqQC_out_path ]
then mkdir -p $work_path/RNAseqQC_out_path
fi

files_location=${work_path}/input_bams
out_path=${work_path}/RNAseqQC_out_path
#cd $out_path

genomic_ref="/resources/Gencode_human/hg38/STAR_genome_Files"
#ls ${files_location}/*.bam > ${work_path}/bam_list.txt
samples="${work_path}/bam_list.txt"

for input_bam in `cat ${samples}`
do
if [[ "$input_bam" =~ ${files_location}/(.*)Aligned.sortedByCoord.out.bam ]]
 then
 echo "$input_bam"
 prefix="${BASH_REMATCH[1]}"
 echo "$prefix"
 if [ ! -d  $work_path/RNAseqQC_out_path/${prefix} ]
  then mkdir -p $work_path/RNAseqQC_out_path/${prefix}
 fi
 qualimap rnaseq -bam ${input_bam} -gtf ${genomic_ref}/gencode.v38.annotation.gtf -outdir $out_path/${prefix} --java-mem-size=41440M && echo "$prefix rnaseq done"
fi
done

