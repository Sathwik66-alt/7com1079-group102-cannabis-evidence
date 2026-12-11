# 01_load_clean.R - load the dataset and prepare the two variables in the RQ
# Output: df with condition, evidence_score (IV) and popular_interest (DV)

# encoding = "UTF-8" keeps names such as "Alzheimer's" intact on any computer
df <- read.csv("data/CanabisBenefits.csv", check.names = FALSE,
               encoding = "UTF-8")
stopifnot(nrow(df) == 69, ncol(df) == 14)

# Rename by position: the evidence header contains line breaks
names(df)[1] <- "condition"
names(df)[4] <- "evidence_score"     # IV, ordinal: 0 = harmful ... 6 = strong
names(df)[5] <- "popular_interest"   # DV, ratio: Google search results

df$condition        <- trimws(df$condition)
df$evidence_score   <- as.numeric(df$evidence_score)
df$popular_interest <- as.numeric(df$popular_interest)

# No missing values, scores on the 0-6 scale, counts positive (log axis later)
stopifnot(!anyNA(df$evidence_score), !anyNA(df$popular_interest),
          all(df$evidence_score %in% 0:6), all(df$popular_interest > 0))

df <- df[, c("condition", "evidence_score", "popular_interest")]
