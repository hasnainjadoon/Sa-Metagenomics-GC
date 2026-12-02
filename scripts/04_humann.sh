#!/bin/bash
# Functional profiling with HUMAnN 3
# Needs: humann, plus chocophlan + uniref databases downloaded

INDIR="../data/kneaddata_out"
OUTDIR="../results/humann"
THREADS=8

mkdir -p $OUTDIR

for SDIR in ${INDIR}/*/; do
    SAMPLE=$(basename $SDIR)
    # HUMAnN wants a single concatenated input
    cat ${SDIR}/${SAMPLE}_paired_1.fastq ${SDIR}/${SAMPLE}_paired_2.fastq \
        > ${SDIR}/${SAMPLE}_cat.fastq

    echo "HUMAnN on $SAMPLE ..."
    humann \
        --input ${SDIR}/${SAMPLE}_cat.fastq \
        --output ${OUTDIR}/${SAMPLE} \
        --threads $THREADS

    rm ${SDIR}/${SAMPLE}_cat.fastq
done

echo "Functional profiling done. Check $OUTDIR"
