#fastp 0.23.2
work_path=$PWD
cd ${work_path}

files_location=${work_path}/Jesse_Karin_rawdata
out_path=${work_path}/Jesse_Karin_clean_reads

file=${files_location}/*_L002_R1_001.fastq.gz

for i in $file
do
  echo $i
if [[ $i =~ ${files_location}/(.*)_L002_R1_001.fastq.gz ]] ;then
#  if [[ $i =~ ${files_location}/(.*)_merged_2lanes_R1_001.fastq.gz ]] ;then
     num=${BASH_REMATCH[1]}
     echo $num
fastp --in1 $i --in2 ${files_location}/${num}_L002_R2_001.fastq.gz \
--out1 ${out_path}/${num}.r1_paired.fq.gz \
--out2 ${out_path}/${num}.r2_paired.fq.gz \
--unpaired1 ${out_path}/${num}.r1_unpaired.fq.gz \
--unpaired2 ${out_path}/${num}.r2_unpaired.fq.gz \
-j "${out_path}/${num}.json" \
-h "${out_path}/${num}.html" && echo "$num fastp reads qc done"

  fi
done
