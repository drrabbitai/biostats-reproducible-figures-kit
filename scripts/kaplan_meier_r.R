# Reproducible Kaplan-Meier curve (survival + survminer) on built-in lung dataset
library(survival)
library(survminer)

data(lung)
fit <- survfit(Surv(time, status == 2) ~ sex, data = lung)
lr <- survdiff(Surv(time, status == 2) ~ sex, data = lung)
p_val <- 1 - pchisq(lr$chisq, length(lr$n) - 1)
cat(sprintf("Log-rank chi2 = %.4f, p = %.4g\n", lr$chisq, p_val))

p <- ggsurvplot(
  fit,
  data = lung,
  pval = TRUE,
  conf.int = TRUE,
  risk.table = TRUE,
  palette = c("#0072B2", "#D55E00"),
  legend.labs = c("Male", "Female"),
  xlab = "Follow-up time (days)",
  ggtheme = theme_classic(base_size = 8)
)

ggsave("km_lung_180mm.pdf", plot = print(p), width = 180, height = 140, units = "mm")
