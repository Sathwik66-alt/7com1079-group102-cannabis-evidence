# summary
x <- df$popular_interest
upper_fence <- quantile(x, 0.75)[[1]] + 1.5 * IQR(x)
outliers <- df$condition[x > upper_fence]

cat("Health conditions:", nrow(df), "\n\n")
cat("Popular interest (DV), Google search results:\n")
print(summary(x))
cat("Interquartile range:", format(IQR(x), big.mark = ","), "\n")
cat("Outliers above Q3 + 1.5 x IQR (", format(upper_fence, big.mark = ","),
    "): ", paste(outliers, collapse = ", "), "\n\n", sep = "")
cat("Evidence score (IV), conditions per score:\n")
print(table(factor(df$evidence_score, levels = 0:6)))
