// a process that downloads a FASTA file given an accession number

process download_refseq {
    conda "bioconda::entrez-direct=24.0"

    input:
        val accession

    output:
        path "$accession-refseq.fasta"

    script:

    """
    esearch -db nucleotide -query "$accession" \
    | efetch -format fasta > "$accession-refseq.fasta" \

    """

}

// parameters defined here
//params.accession = "M21012"

workflow {
download_refseq()
}