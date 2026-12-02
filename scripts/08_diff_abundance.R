# Differential abundance with MaAsLin2
# BiocManager::install("Maaslin2")

library(Maaslin2)

# ---- load data ----
tax <- read.delim("../results/merged/merged_taxonomy.tsv",
                   comment.char = "#", row.names = 1)
meta <- read.csv("../config/metadata.csv", row.names = 1)

# species level
sp <- tax[grep("s__", rownames(tax)), ]
sp <- as.data.frame(t(sp))

# ---- run MaAsLin2 ----
fit <- Maaslin2(
  input_data     = sp,
  input_metadata = meta,
  output         = "../results/maaslin2_out",
  fixed_effects  = c("group"),
  normalization  = "TSS",
  transform      = "LOG",
  min_abundance  = 0.001,
  min_prevalence = 0.1
)

cat("MaAsLin2 results in ../results/maaslin2_out\n")
cat("Check significant_results.tsv for differentially abundant taxa.\n")

# ---- quick look at S. anginosus specifically ----
res <- read.delim("../results/maaslin2_out/significant_results.tsv")
sa <- res[grep("anginosus", res$feature), ]
if (nrow(sa) > 0) {
  cat("S. anginosus result:\n")
  print(sa)
} else {
  cat("S. anginosus not among significant hits.\n")
}
