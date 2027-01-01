// Mini project STARTER: fill in the TODOs (full answer: solutions/mini-project/main.nf)
params.reads  = "../data_yeast/*.fastq.gz"
params.outdir = "results"

process FASTP {
     container 'quay.io/biocontainers/fastp:0.23.4--h5f740d0_0'
     publishDir "${params.outdir}/fastp", mode: 'copy'
     
     input:
     path reads

     output: 
     path "*.trimmed.fastq.gz", emit:trimmed
     path "*.html", emit: html 
     path "*.json", emit:json

     script:
     """
     fastp \\
     -i ${reads} \\
     -o ${reads.simpleName}.trimmed.fastq.gz \\
     -h ${reads.simpleName}.html \\
     -j ${reads.simpleName}.json
     """
     }

process FASTQC {
    container 'quay.io/biocontainers/fastqc:0.12.1--hdfd78af_0'
    publishDir "${params.outdir}/fastqc", mode: 'copy'

    input:
    path reads

    output:
    path "*_fastqc.zip",  emit: zips
    path "*_fastqc.html", emit: html

    script:
    """
    fastqc ${reads}
    """
}

process FASTQC_TRIMMED {
    container 'quay.io/biocontainers/fastqc:0.12.1--hdfd78af_0'
    publishDir "${params.outdir}/fastqc_trimmed", mode: 'copy'

    input:
    path reads

    output:
    path "*_fastqc.zip",  emit: zips
    path "*_fastqc.html", emit: html

    script:
    """
    mv ${reads} trimmed_${reads.name}
    fastqc trimmed_${reads.name}
    """
}


process MULTIQC {
    container 'quay.io/biocontainers/multiqc:1.25.1--pyhdfd78af_0'
    publishDir "${params.outdir}/multiqc", mode: 'copy'

    input:
    path zips

    output:
    path "multiqc_report.html"
    path "multiqc_data"

    script:
    """
    multiqc .
    """
}

workflow {
    reads_ch = channel.fromPath(params.reads)
    FASTP(reads_ch)
    FASTQC(reads_ch)
    FASTQC_TRIMMED(FASTP.out.trimmed)
    MULTIQC(FASTQC.out.zips.mix(FASTQC_TRIMMED.out.zips).collect())
}
