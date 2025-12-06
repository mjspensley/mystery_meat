#!/bin/zsh

# remove any pre-existing fasta files
rm -f sample*.fa

# for each sample out of A B C and D
for sample in A B C D; do

    # create new sample fasta file with header
    echo ">Sample_${sample}" > sample${sample}.fa

    # create temporary working fasta to collect parts
    touch wrk${sample}.fa
  
    # process each part (1, 2, 3) separately
    for part in 1 2 3; do
    
        # filter bases by phred score 20 (99% accuracy) using seqtk, substitute masked bases with N
        # remove spaces and sample headers using sed, extract sequence using grep
        # trim new line then append to working fasta file
        seqtk seq -q 5 -n N sample${sample}*part${part}.FASTQ \
        | sed -e 's/ //g' -e 's/@sample._part_.//g' | grep '^[ATCGNYRWSKMDVHBXN-]*$' \
        | tr -d '\n' >> wrk${sample}.fa

    done

    # use fold to limit line length to 80 characters (typical fasta format)
    fold -w 80 wrk${sample}.fa >> sample${sample}.fa

done

# remove working files
rm -f wrk*.fa