# Random-effects meta-analysis forest plot on public BCG vaccine trials (metafor)
library(metafor)

data(dat.bcg)
dat <- escalc(measure = "RR", ai = tpos, bi = tneg, ci = cpos, di = cneg, data = dat.bcg)
res <- rma(yi, vi, data = dat, method = "DL")
print(res)

pdf("bcg_forest_180mm.pdf", width = 7.09, height = 5.2)
forest(res, atransf = exp, slab = paste(dat$author, dat$year, sep = ", "), header = "Author(s) and Year")
dev.off()
