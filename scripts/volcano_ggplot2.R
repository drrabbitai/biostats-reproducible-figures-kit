# Colorblind-safe DESeq2 volcano plot template (ggplot2 + ggrepel)
library(ggplot2)
library(ggrepel)

make_volcano <- function(csv_path, out_pdf = "volcano_89mm.pdf", lfc_cut = 1.0, padj_cut = 0.05) {
  df <- read.csv(csv_path, stringsAsFactors = FALSE)
  df$neg_log10_padj <- -log10(pmax(df$padj, 1e-300))
  df$status <- ifelse(
    df$padj < padj_cut & df$log2FoldChange >= lfc_cut, "Up",
    ifelse(df$padj < padj_cut & df$log2FoldChange <= -lfc_cut, "Down", "NS")
  )
  top_genes <- head(df[order(df$padj), ], 12)

  p <- ggplot(df, aes(x = log2FoldChange, y = neg_log10_padj, color = status)) +
    geom_point(size = 0.9, alpha = 0.75) +
    geom_vline(xintercept = c(-lfc_cut, lfc_cut), linetype = "dashed", linewidth = 0.35, color = "grey50") +
    geom_hline(yintercept = -log10(padj_cut), linetype = "dashed", linewidth = 0.35, color = "grey50") +
    geom_text_repel(data = top_genes, aes(label = gene), size = 2.4, max.overlaps = 15, show.legend = FALSE) +
    scale_color_manual(values = c(Down = "#0072B2", NS = "#BDBDBD", Up = "#D55E00")) +
    labs(x = expression(log[2]~fold~change), y = expression(-log[10]~adjusted~italic(P)), color = NULL) +
    theme_classic(base_size = 8) +
    theme(legend.position = "top")

  ggsave(out_pdf, plot = p, width = 89, height = 85, units = "mm")
  invisible(p)
}
