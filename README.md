# mystery_meat

## Project overview

Illegally imported meat is a significant and growing issue in the UK posing a risk to public health and wildlife conservation efforts. With that in mind, an analysis pipeline has been developed to identify the species of origin of four samples of "mystery meat" seized at Heathrow Airport by the UK Border Force as there are concerns the samples were obtained from endagered or protected species.

## Key features

This analysis pipeline takes unknown sample DNA sequences from FASTQ files and produces an estimated phylogenetic tree that can be used to identify closely related species, and thus infer the likely species of origin.

## Repository structure

For the sake of simplicity, all required scripts and files can be found in the main repository folder. However, additional websites are required for the completion of the pipeline.

NCBI BLAST: https://blast.ncbi.nlm.nih.gov/Blast.cgi

EMBL-EBI Job Dispatchr: https://www.ebi.ac.uk/jdispatcher/msa

## Installation and usage instructions

### Install Seqtk

Seqtk is a useful tool for processing sequences in FASTQ and FASTA format. In this pipeline, it has been used to mask low quality reads in the input FASTQ sequences. To install from the command line, enter the following:

```zsh
git clone https://github.com/lh3/seqtk.git;
cd seqtk; make
```

The only library dependency is `zlib`. Please see https://github.com/lh3/seqtk for further guidance on installation and usage.

### Install BioPython

BioPython is a collection of useful tools for processing biological data in python. In this pipeline, it has been used to translate nucleotide sequences to amino acids sequences and to construct the end phylogenetic tree. To install from the command line, enter the following:

```zsh
pip install biopython
```

Please see https://biopython.org/wiki/Download for further guidance on installation and usage.


### Usage instructions

1. Unzip `samples.zip` and ensure FASTQ files are in the correct format, this being `sampleX_partY.FASTQ`, where X is a letter (A-D) and Y is a number (1-3).

2. Run the `concatenate_sequences.sh` shell script. This will loop over each FASTQ file, extract the nucleotide sequences and concatenate parts 1-3 together into one sequence per sample A-D.

3. Navigate to the NCBI BLAST website (https://blast.ncbi.nlm.nih.gov/Blast.cgi) and use each concatenated sample sequence to BLAST against the NCBI Nucelotide Collection. Select 3-5 phylogenetically diverse BLAST hits and download aligned sequences. Keep only the aligned sequence with the highest E value, percentage coverage, and percentage identity for each BLAST result.

    `homologs.fa` contains the reference sequences used in this anaylsis.

4. Identify the oldest evolutionary divergence of your reference sequences and identify a species from the divergence prior to this to be used as an outgroup. Identify the gene being examined (COX-1 in this case) and search NCBI for the sequence of this gene in your outgroup.

    In this analysis, Callorhinchus capensis was selected as the outgroup, the nucleotide sequence for which can be found in `outgroup.fa`.

5. Run the `translate_sequences.py` python script. This will loop over all fasta files in the directory, extract the nucleotide sequences and translate them in all three forward reading frames into amino acid sequences, dividing each into sequence into a collection of fragments separated by a stop codons and storing the longest fragment found in any reading frame for each nucleotide sequence. The longest amino acid sequence for the samples, homologs and outgroup are then written to a new fasta `translated.fa`.

6. Run the `clean_headers.sh` shell script. This cleans and standardises the translated sequence headers, so that all headers either show ">Sample_X" or ">Genus_species".

7. Navigate to the EMBL-EBI Job Dispatcher website (https://www.ebi.ac.uk/jdispatcher/msa) and upload `translated.fa` file and submit job. When completed, navigate to the results files tab and download the "alignment in FASTA format converted by Seqret". Rename the file to `msa.fa` and move it to this directory.

8. Run the `construct_tree.py` python script. This constructs a phylogenetic tree using the blosum62 substitution matrix with a neighbour joining method and saves it to a nexus file. This file can then be visualised in your software of choice. FigTree was utilised in this case.