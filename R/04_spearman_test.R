# test
spearman <- cor.test(df$evidence_score, df$popular_interest,
                     method = "spearman", exact = FALSE)
print(spearman)

# decision
cat(sprintf("Spearman's rho = %.3f, p-value = %.3f, n = %d\n",
            spearman$estimate, spearman$p.value, nrow(df)))
cat(if (spearman$p.value < 0.05) "p < 0.05: reject H0.\n" else
      "p >= 0.05: fail to reject H0.\n")
