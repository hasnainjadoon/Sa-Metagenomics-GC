#!/bin/bash
# Alternative taxonomy with Kraken2 + Bracken
# Download a Kraken2 DB first (e.g. k2_standard or k2_pluspf)

INDIR="../data/kneaddata_out"
OUTDIR="../results/kraken2"
KRAKEN_DB="/path/to/kraken2_db"   # <-- set this
THREADS=8
READ_LEN=150

mkdir -p $OUTDIR

for SDIR in ${INDIR}/*/; do
    SAMPLE=$(basename $SDIR)
    R1=${SDIR}/${SAMPLE}_paired_1.fastq
    R2=${SDIR}/${SAMPLE}_paired_2.fastq

    echo "Kraken2 on $SAMPLE ..."
    kraken2 --db $KRAKEN_DB \
        --paired $R1 $R2 \
        --threads $THREADS \
        --report ${OUTDIR}/${SAMPLE}.kreport \
        --output ${OUTDIR}/${SAMPLE}.kraken

    # species-level abundance with Bracken
    bracken -d $KRAKEN_DB \
        -i ${OUTDIR}/${SAMPLE}.kreport \
        -o ${OUTDIR}/${SAMPLE}.bracken \
        -r $READ_LEN -l S

done

echo "Kraken2 + Bracken done."
