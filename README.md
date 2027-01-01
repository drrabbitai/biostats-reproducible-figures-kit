# Biostats Reproducible Figures Kit

MIT-licensed, publication-ready Python and R scripts for reproducible biomedical figures and checks — zero proprietary lock-in, zero fabricated data.

> Built for PhD candidates, postdocs, and bioinformatics researchers following publisher rules requiring **data plots to be generated reproducibly from raw underlying data**.

## Included Scripts

| File | Method / Output | Reference / Dataset |
| :--- | :--- | :--- |
| `scripts/qpcr_ddct.py` | Pure-stdlib Livak `2^-ΔΔCt` fold-change calculator & sanity checks | `data/livak2001_qpcr_demo.csv` (illustrative demo data in Livak & Schmittgen 2001 format) |
| `scripts/kaplan_meier_r.R` | Publication-width Kaplan-Meier survival curve + risk table + log-rank test (`survival` / `survminer`) | `survival::lung` (built-in public dataset) |
| `scripts/volcano_ggplot2.R` | Colorblind-safe DESeq2 volcano plot (`ggplot2` + `ggrepel`, 300 DPI TIFF/PDF export) | Any standard `log2FoldChange` / `padj` CSV |
| `scripts/bcg_forest_metafor.R` | Random-effects meta-analysis forest plot (`metafor`, exact DL `τ²` / `I²`) | `metafor::dat.bcg` (public BCG vaccine trials) |
| `checklists/journal-figure-widths.md` | Exact single/1.5/double-column mm widths & 300/600 DPI targets for *Nature*, *Cell*, *Science*, *Elsevier*, and *PLOS* | Official author artwork guidelines |

## Companion No-Login Browser Tools (Optional)

If you want to quickly sanity-check calculations in a browser without installing R/Python locally:
- qPCR `2^-ΔΔCt` Calculator (client-side, no login): https://yila.ai/qpcr-calculator
- Kaplan-Meier Survival Curve Generator (client-side, no login): https://yila.ai/kaplan-meier-curve-generator
- Crossref Reference & Retraction Checker (browser-direct to Crossref, no login; non-DOI books/Chinese journals may not be indexed): https://yila.ai/reference-checker

## Quick Start

```bash
python3 scripts/qpcr_ddct.py data/livak2001_qpcr_demo.csv
```

## License

MIT License — see `LICENSE`.
