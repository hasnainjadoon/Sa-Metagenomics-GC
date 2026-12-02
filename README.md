# Sa-Metagenomics-GC

Shotgun metagenomics analysis of *Streptococcus anginosus* in gastric cancer.

Investigating the role of *S. anginosus* as a gastric cancer-associated pathogen using publicly available whole metagenome shotgun sequencing (WMS) datasets from CNGB/CNSA.

## Pipeline overview

| Step | Script | Tool |
|------|--------|------|
| 1. Download raw data | `01_download_sra.sh` | CNGB data tools |
| 2. Quality control | `02_kneaddata_qc.sh` | KneadData + Trimmomatic |
| 3. Taxonomic profiling | `03_metaphlan.sh` | MetaPhlAn 4 |
| 4. Functional profiling | `04_humann.sh` | HUMAnN 3 |
| 5. Kraken2 taxonomy | `05_kraken2.sh` | Kraken2 + Bracken |
| 6. Merge & normalize | `06_merge_tables.sh` | MetaPhlAn/HUMAnN utils |
| 7. Diversity analysis | `07_diversity.R` | vegan, phyloseq |
| 8. Differential abundance | `08_diff_abundance.R` | MaAsLin2, LEfSe |
| 9. Strain-level analysis | `09_strainphlan.sh` | StrainPhlAn 4 |
| 10. ML classification | `10_ml_model.py` | scikit-learn |

## Data

Gastric cancer and chronic gastritis metagenomes from Qin et al. 2026 (*Cell Reports Medicine*):

> **"Distinct signatures in the human gut and oral microbiomes of gastric cancer"**
> DOI: [10.1016/j.xcrm.2026.102761](https://doi.org/10.1016/j.xcrm.2026.102761)

- **Repository:** CNGB/CNSA — Project [CNP0004342](https://db.cngb.org/data_resources/project/CNP0004342/)
- **Samples:** 404 total (312 stool + 92 saliva), GC vs ChG groups, 2 cohorts
- **Sequencing:** Shotgun WMS on DNBSEQ platform (BGI)
- **Accession list:** `config/sra_accessions.txt`

## Requirements

- CNGB data download tools (or direct access via BGI)
- KneadData 0.12+
- MetaPhlAn 4
- HUMAnN 3
- Kraken2 + Bracken
- R 4.x (vegan, phyloseq, MaAsLin2)
- Python 3.9+ (pandas, scikit-learn, matplotlib)

## Author

Hasnain Jadoon — BGI Genomics, Shenzhen
