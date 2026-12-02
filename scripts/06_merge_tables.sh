#!/bin/bash
# Merge per-sample MetaPhlAn and HUMAnN tables into one matrix each

MPDIR="../results/metaphlan"
HUDIR="../results/humann"
MERGED="../results/merged"

mkdir -p $MERGED

# merge MetaPhlAn profiles
merge_metaphlan_tables.py ${MPDIR}/*_profile.txt > ${MERGED}/merged_taxonomy.tsv
echo "Merged taxonomy table: ${MERGED}/merged_taxonomy.tsv"

# merge HUMAnN pathway + gene family tables
humann_join_tables -i $HUDIR -o ${MERGED}/merged_pathabundance.tsv \
    --file_name pathabundance
humann_join_tables -i $HUDIR -o ${MERGED}/merged_genefamilies.tsv \
    --file_name genefamilies

# normalise to relative abundance / CPM
humann_renorm_table -i ${MERGED}/merged_pathabundance.tsv \
    -o ${MERGED}/merged_pathabundance_relab.tsv --units relab
humann_renorm_table -i ${MERGED}/merged_genefamilies.tsv \
    -o ${MERGED}/merged_genefamilies_cpm.tsv --units cpm

echo "All merged tables in $MERGED"
