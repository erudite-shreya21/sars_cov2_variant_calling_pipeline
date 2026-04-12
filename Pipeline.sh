########## SARS CoV-2 Variant Calling #################
STEP-1: Downloading the Datasets 
####################################################### 

wget ftp://ftp.sra.ebi.ac.uk/vol1/fastq/ERR531/003/ERR5314373/ERR5314373_1.fastq.gz
wget ftp://ftp.sra.ebi.ac.uk/vol1/fastq/ERR531/003/ERR5314373/ERR5314373_2.fastq.gz

#File Extraction 

gunzip ERR5314373_1.fastq.gz  ERR5314373_2.fastq.gz

#Downloading the Reference Genome 

wget https://ftp.ncbi.nlm.nih.gov/genomes/all/GCF/009/858/895/GCF_009858895.2_ASM985889v3/GCF_009858895.2_ASM985889v3_genomic.fna.gz

gunzip GCF_009858895.2_ASM985889v3_genomic.fna.gz

#Change the file name for easy reference

mv GCF_009858895.2_ASM985889v3_genomic.fna sarscov2.fa

########################################################
STEP-2: Indexing the Reference 
########################################################
bwa index sarscov2.fa

samtools faidx sarscov2.fa

picard-tools CreateSequenceDictionary \
R=sarscov2.fa \
O=sarscov2.dict

########################################################
STEP-3: Quality Check 
########################################################

fastqc ERR5314373_1.fastq ERR5314373_2.fastq

########################################################
STEP-4: Adapter Trimming for Standardization 
########################################################
fastqc trimmed_1.fastq trimmed_2.fastq

########################################################
STEP-5: Alignment
########################################################

fastp \
-i ERR5314373_1.fastq \
-I ERR5314373_2.fastq \
-o trimmed_1.fastq \
-O trimmed_2.fastq \
-h fastp_report.html \
-j fastp.json

bwa mem sarscov2.fa trimmed_1.fastq trimmed_2.fastq > aligned.sam

########################################################
STEP-6: Converting SAM file to BAM file and sorting it
########################################################

samtools view -Sb aligned.sam > aligned.bam
samtools sort aligned.bam -o aligned_sorted.bam
samtools index aligned_sorted.bam

########################################################
STEP-7: Duplicating using  Picard-Tools 
########################################################

picard-tools MarkDuplicates \
I=aligned_sorted.bam \
O=dedup.bam \
M=metrics.txt

#Index again
samtools index dedup.bam

########################################################
STEP-8: Variant Calling
########################################################

#Add read groups
picard-tools AddOrReplaceReadGroups \
I=dedup.bam \
O=rg.bam \
RGID=1 \
RGLB=lib1 \
RGPL=ILLUMINA \
RGPU=unit1 \
RGSM=sample1

#Run GATK 
java -jar "/mnt/d/linux basics/WSL_basics/gatk-4.3.0.0/gatk-package-4.3.0.0-local.jar" \
HaplotypeCaller \
-R sarscov2.fa \
-I rg.bam \
-O output.vcf



