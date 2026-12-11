# histogram
interest_k <- df$popular_interest / 1000
bin_width  <- 250

png("figures/Figure2_histogram_popular_interest.png",
    width = 2200, height = 1500, res = 300)
par(mar = c(5, 5, 5, 1))
hist(interest_k, breaks = seq(0, 5000, by = bin_width),
     xlim = c(0, 5000), ylim = c(0, 30),
     col = "grey80", border = "white", las = 1, xaxt = "n", main = "",
     xlab = "Popular interest (Google search results, thousands)",
     ylab = "Number of health conditions")
axis(1, at = seq(0, 5000, by = 500),
     labels = format(seq(0, 5000, by = 500), big.mark = ","))

# labels
title(main = "Distribution of popular interest in cannabis as a treatment",
      line = 2.6, cex.main = 1.05)
mtext("69 health conditions; Information is Beautiful dataset, studies to 2018",
      side = 3, line = 1.2, cex = 0.85)
invisible(dev.off())
