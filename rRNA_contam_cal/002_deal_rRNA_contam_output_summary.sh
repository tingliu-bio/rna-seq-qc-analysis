##Ting Liu 2023-Apr

#the purpose of this script is to collect the rRNA contamination calculation output generated from the 'mapping and samtools flagstats' step
#there will be a 'flagstat.tsv' file generated for every single sample under the flagstat_report folder,
#this script will go over the folder, get the sample id by the name of the file
#the fifth line is the info of mapped reads, and the percentage of the mapped reads will be the info that be kept in the final report per sample
#run it by 'sh 002_deal_rRNA_contam_output_summary.sh'

#file=/cluster/projects/kridelgroup/FLOMICS/2022_combined_RNA-Seq_analysis/RNA-seq_QC/rRNA_contam_cal/TGL_n_OICR2022_rrna_mapped/*_flagstat.tsv
file=$PWD/flagstat_report/*_flagstat.tsv

outfile='all_rRNA_contam_summary_'$(date +%F)'.txt'
rm 'all_rRNA_contam_summary_'$(date +%F)'.txt'

echo -n 'sample_id' >>$outfile
echo -n -e "\t"  >>$outfile
echo 'rrna_contam_perct' >>$outfile

for i in $file
do
 sample_id=$(echo $i | awk -F '/' '{print $10}' | sed s/_flagstat.tsv//g)
   echo -n $sample_id >>$outfile
   echo -n -e "\t"  >>$outfile
   exonic_prct=`head -5 $i |tail -1|awk -F '[(|)]' '{print $2}'|awk -F '%' '{print $1}'`
   echo $exonic_prct >>$outfile
done
