# Analysis.R - 7COM1079 Group 102: runs the whole analysis in order
#
# RQ: Is there a correlation between popular interest in cannabis as a
#     treatment for a health condition and the strength of scientific evidence
#     for that treatment?
# H0: There is no correlation between popular interest in cannabis as a
#     treatment for a health condition and the strength of scientific evidence
#     for that treatment.
# H1: There is a correlation between popular interest in cannabis as a
#     treatment for a health condition and the strength of scientific evidence
#     for that treatment.
#
# Run from the repository root (in RStudio: open the .Rproj, then Source).
# Console output is also saved to output/Rscript.log. Base R only.

dir.create("figures", showWarnings = FALSE)
dir.create("output", showWarnings = FALSE)
sink("output/Rscript.log", split = TRUE)

source("R/01_load_clean.R")

sink()
