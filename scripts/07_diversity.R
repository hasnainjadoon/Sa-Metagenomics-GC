# Alpha and beta diversity analysis
# install.packages(c("vegan", "ggplot2"))
# BiocManager::install("phyloseq")  # optional

library(vegan)
library(ggplot2)

# ---- load data ----
tax <- read.delim("../results/merged/merged_taxonomy.tsv",
                   comment.char = "#", row.names = 1)
meta <- read.csv("../config/metadata.csv", row.names = 1)

# keep species level only (rows with "s__")
sp <- tax[grep("s__", rownames(tax)), ]
sp <- t(sp)  # samples as rows

# match samples
common <- intersect(rownames(sp), rownames(meta))
sp   <- sp[common, ]
meta <- meta[common, ]

# ---- alpha diversity ----
alpha <- data.frame(
  Shannon = diversity(sp, index = "shannon"),
  Simpson = diversity(sp, index = "simpson"),
  Richness = specnumber(sp),
  Group = meta$group
)

p1 <- ggplot(alpha, aes(Group, Shannon, fill = Group)) +
  geom_boxplot() + theme_minimal() +
  ggtitle("Shannon diversity by group")
ggsave("../results/alpha_diversity.pdf", p1, width = 5, height = 4)

# stats
wilcox.test(Shannon ~ Group, data = alpha)

# ---- beta diversity ----
bc <- vegdist(sp, method = "bray")
pcoa <- cmdscale(bc, eig = TRUE, k = 2)
pcoa_df <- data.frame(PC1 = pcoa$points[,1],
                       PC2 = pcoa$points[,2],
                       Group = meta$group)

p2 <- ggplot(pcoa_df, aes(PC1, PC2, color = Group)) +
  geom_point(size = 3) + theme_minimal() +
  ggtitle("PCoA on Bray-Curtis distance")
ggsave("../results/beta_diversity_pcoa.pdf", p2, width = 6, height = 5)

# PERMANOVA
set.seed(42)
perm <- adonis2(bc ~ group, data = meta, permutations = 999)
print(perm)

cat("Diversity analysis done.\n")
