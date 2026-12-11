# test
spearman <- cor.test(df$evidence_score, df$popular_interest,
                     method = "spearman", exact = FALSE)
print(spearman)
