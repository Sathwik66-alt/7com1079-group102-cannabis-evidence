dir.create("figures", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)
sink("output/Rscript.log", split = TRUE)

source("R/01_load_clean.R")

sink()
