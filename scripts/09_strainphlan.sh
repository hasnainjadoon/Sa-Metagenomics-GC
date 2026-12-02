#!/bin/bash
# Strain-level analysis with StrainPhlAn 4
# Looks at S. anginosus strain variation across samples

MPDIR="../results/metaphlan"
OUTDIR="../results/strainphlan"
THREADS=8
MARKER="s__Streptococcus_anginosus"

mkdir -p $OUTDIR

# step 1: extract sample markers from MetaPhlAn bowtie2 outputs
sample2markers.py \
    -i ${MPDIR}/*.bowtie2.bz2 \
    -o ${OUTDIR}/consensus_markers \
    --nprocs $THREADS

# step 2: extract clade markers for S. anginosus
extract_markers.py \
    -c $MARKER \
    -o ${OUTDIR}/clade_markers

# step 3: build strain tree
strainphlan \
    -s ${OUTDIR}/consensus_markers/*.pkl \
    -m ${OUTDIR}/clade_markers/${MARKER}.fna \
    -o $OUTDIR \
    -c $MARKER \
    --nprocs $THREADS \
    --mutation_rates

echo "StrainPhlAn done. Tree + SNV data in $OUTDIR"
