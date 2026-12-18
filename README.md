# SARS-CoV-2 Variant Calling Pipeline

## Overview

This project presents a basic implementation of an end-to-end bioinformatics pipeline for identifying genomic variants in SARS-CoV-2 using next-generation sequencing (NGS) data.

Starting from raw sequencing reads (FASTQ), the pipeline performs quality control, preprocessing, alignment, and variant calling to generate a Variant Call Format (VCF) file containing detected mutations.

---

## Dataset

* Paired-end sequencing dataset: **ERR5314373**
* Source: European Nucleotide Archive (ENA)

---

## Tools Used

* **FastQC** – Quality assessment of raw sequencing data
* **fastp** – Read trimming and preprocessing
* **BWA** – Alignment to reference genome
* **SAMtools** – File conversion, sorting, and indexing
* **Picard Tools** – Duplicate marking and read group addition
* **GATK (HaplotypeCaller)** – Variant calling

---

## Pipeline Workflow

1. Download and extract raw sequencing data
2. Download and prepare SARS-CoV-2 reference genome
3. Perform quality control using FastQC
4. Trim reads using fastp
5. Re-evaluate quality after trimming
6. Align reads to reference genome using BWA
7. Convert SAM to BAM, sort and index using SAMtools
8. Mark duplicates using Picard
9. Add read group information
10. Perform variant calling using GATK

---

## Key Output

* **sarscov2_variants.vcf** – Contains detected genomic variants relative to the SARS-CoV-2 reference genome

---

## Highlights

* Successfully implemented a complete NGS data analysis pipeline
* Worked with real-world sequencing data
* Debugged common issues including:

  * Missing reference indices
  * GATK configuration errors
  * Read group requirements

---

## Notes

* The dataset showed high sequencing quality; minimal trimming was required
* This pipeline was executed and debugged independently for learning and demonstration purposes

---

## Future Improvements

* Variant annotation using viral-specific tools (e.g., ENSEMBL VEP, Nextclade)
* Comparative analysis with known SARS-CoV-2 variants
* Visualization of mutations across the genome

---

## Author

**Shreya Y. Bankar**

---
