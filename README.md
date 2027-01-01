# FASTQ Quality Control Pipeline using Nextflow

![Nextflow](https://img.shields.io/badge/Nextflow-DSL2-23aa62)
![Docker](https://img.shields.io/badge/Docker-enabled-blue)

## Overview

A reproducible Nextflow DSL2 pipeline for quality control and trimming of single-end NGS FASTQ reads.

The pipeline automates:
- Raw read quality assessment using FastQC.
- Adapter trimming and quality filtering using fastp.
- Post-trimming quality assessment using FastQC.
- Aggregation of QC reports using MultiQC.

## Workflow

```text
Raw FASTQ
    |
    v
  FastQC
    |
    v
  fastp
    |
    v
Trimmed FASTQ
    |
    v
  FastQC
    |
    v
  MultiQC
    |
    v
Combined QC Report
```

## Tools and Technologies

- Nextflow DSL2
- FastQC
- fastp
- MultiQC
- Docker
- Bash and Linux
- Git and GitHub

## Dataset

Tested using:
- Three yeast sequencing datasets: SRR6357070, SRR6357071 and SRR6357072.
- Additional dataset: ERR1593315.

**Input format:** Single-end compressed FASTQ (`.fastq.gz`).

## Results

Successfully executed on all four datasets, generating:
- Trimmed FASTQ files.
- fastp HTML and JSON reports.
- Raw and trimmed FastQC reports.
- Combined MultiQC HTML reports.

## How to Run

### Prerequisites

- Java 17
- Nextflow
- Docker
- Linux or WSL2

### Installation and Execution

Clone the repository:

```bash
git clone https://github.com/Parineeta129/nextflow-fastqc-multiqc.git
cd nextflow-fastqc-multiqc
```

Place your `.fastq.gz` files inside a folder named `data`, then run:

```bash
nextflow run main.nf -profile docker --reads "data/*.fastq.gz" --outdir "results"
```

Open `results/multiqc/multiqc_report.html` to view the combined QC report.

## Future Improvements

- Paired-end read support.
- Genome alignment and downstream variant analysis.
- Automated SRA data downloading.

## Author

**Parineeta Jain**  
ME Biotechnology | Aspiring Bioinformatics Researcher

[GitHub Profile](https://github.com/Parineeta129)

[Project Repository](https://github.com/Parineeta129/nextflow-fastqc-multiqc)
