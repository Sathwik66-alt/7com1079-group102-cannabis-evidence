# load
df <- read.csv("data/CanabisBenefits.csv", check.names = FALSE,
               encoding = "UTF-8")
stopifnot(nrow(df) == 69, ncol(df) == 14)

# clean
names(df)[1] <- "condition"
names(df)[4] <- "evidence_score"
names(df)[5] <- "popular_interest"
df$condition        <- trimws(df$condition)
df$evidence_score   <- as.numeric(df$evidence_score)
df$popular_interest <- as.numeric(df$popular_interest)
df <- df[, c("condition", "evidence_score", "popular_interest")]

# checks
stopifnot(!anyNA(df$evidence_score), !anyNA(df$popular_interest),
          all(df$evidence_score %in% 0:6), all(df$popular_interest > 0))
