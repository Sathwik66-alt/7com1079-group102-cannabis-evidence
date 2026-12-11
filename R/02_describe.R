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

# tables
table1 <- head(df, 5)
table2 <- data.frame(
  evidence_score  = sort(unique(df$evidence_score)),
  conditions      = as.vector(table(df$evidence_score)),
  median_interest = as.vector(tapply(x, df$evidence_score, median)))

cat("\nConditions and median popular interest per evidence score (Table 2):\n")
print(table2, row.names = FALSE)
cat("\nFirst five rows of the variables used (Table 1):\n")
print(table1, row.names = FALSE)

write.csv(table1, "output/Table1_first_five_rows.csv",
          row.names = FALSE, fileEncoding = "UTF-8")
write.csv(table2, "output/Table2_median_interest_by_score.csv",
          row.names = FALSE, fileEncoding = "UTF-8")
