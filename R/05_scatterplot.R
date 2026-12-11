# data
set.seed(1079)
x_jit   <- jitter(df$evidence_score, amount = 0.15)
y_k     <- df$popular_interest / 1000
y_ticks <- c(1, 3, 10, 30, 100, 300, 1000, 3000, 10000)
n_score <- table(factor(df$evidence_score, levels = 0:6))
named   <- match(c("Multiple Sclerosis (MS)", "Depression", "Chronic Pain",
                   "Sturge-Weber Syndrome"), df$condition)

# plot
png("figures/Figure1_scatter_interest_vs_evidence.png",
    width = 2200, height = 1700, res = 300)
par(mar = c(6, 7.2, 5, 1))
plot(x_jit, y_k, log = "y", xlim = c(-0.5, 6.5), ylim = c(1, 10000),
     pch = 1, lwd = 1.5, col = "darkgreen",
     xaxt = "n", yaxt = "n", xlab = "", ylab = "", main = "")
axis(1, at = 0:6)
mtext(paste0("n = ", n_score), side = 1, at = 0:6, line = 2, cex = 0.7)
title(xlab = paste("Evidence score (0 = harmful,",
                   "1 = no/insufficient evidence, 6 = strong)"),
      line = 3.8)
axis(2, at = y_ticks, labels = format(y_ticks, big.mark = ",", trim = TRUE),
     las = 1)
title(ylab = "Popular interest\n(Google search results, thousands, log scale)",
      line = 4.4)

# trend
abline(lm(log10(y_k) ~ df$evidence_score), col = "red", lwd = 2)

# labels
text(x_jit[named], y_k[named], labels = df$condition[named],
     pos = c(2, 4, 4, 4), cex = 0.7)
title(main = paste("Popular interest vs strength of evidence",
                   "for cannabis as a treatment"),
      line = 2.6, cex.main = 1.05)
mtext("69 health conditions; Information is Beautiful dataset, studies to 2018",
      side = 3, line = 1.2, cex = 0.85)
legend("bottomright",
       legend = c("Health condition (one point each)",
                  "Linear trend (fitted on log scale)"),
       pch = c(1, NA), pt.lwd = c(1.5, NA), lty = c(NA, 1), lwd = c(NA, 2),
       col = c("darkgreen", "red"), bty = "n", cex = 0.8)
invisible(dev.off())
