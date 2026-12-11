# How Group 102 works in this repository

The git log is part of our report: Appendix B shows it and section 5.5 comments on it. Do your own tasks, signed in to your own GitHub account, so the log shows who did what.

## Rules (from Tutorial 3 and Practical 2)

1. `git pull` before you start, and again before you push.
2. One task = one branch = one pull request (PR). Never commit straight to `main`.
3. Small commits, each with a meaningful message.
4. Never force-push. Never delete the repository or a branch someone else is using.
5. Never edit `data/CanabisBenefits.csv` by hand. All changes to the data happen in R.
6. A PR is merged only after another member has reviewed it.

## One-time setup (each member, on your own computer)

```
git config --global user.name  "Your Full Name"
git config --global user.email "your-github-email"
git clone https://github.com/Sathwik66-alt/7com1079-group102-cannabis-evidence.git
```

Repository owner (Sathwik):

- Settings > Collaborators: add all four members and **7com1079@herts.ac.uk**.
- Settings > Branches: protect `main` (require a pull request and one approval). If GitHub says the rule won't be enforced on a private repository, follow it by hand.

## The loop for every task

```
git checkout main
git pull origin main
git checkout -b feat/histogram               # branch name from the task table
# add your script and its source() line at the end of the list in Analysis.R,
# then in RStudio open the .Rproj and Source Analysis.R: no errors
git add R/03_histogram.R Analysis.R          # your files only, not figures/ or output/
git commit -m "Add histogram of popular interest with normal curve"
git push -u origin feat/histogram
```

Then on GitHub: **Compare & pull request**, add the reviewer from the table, and describe what changed and why. The reviewer comments or approves. If the reviewer asks for changes, commit them on the same branch and push again; the PR updates itself.

After approving, the reviewer merges with **Create a merge commit**, never *Squash and merge* or *Rebase and merge*. A merge commit keeps every member's own commits in `main`'s history, and those commits are what Appendix B shows. After each merge, everyone runs `git checkout main` and `git pull origin main`.

## Review checklist (reviewer ticks each box in the PR)

- [ ] `Analysis.R` runs from a fresh pull with no errors or warnings
- [ ] Base R only; no absolute paths (`C:/Users/...`)
- [ ] Figures: title with population and time frame, axis labels with units, axes extend beyond the data, legend
- [ ] RQ and hypotheses wording unchanged
- [ ] Code only: no comments except a one-word label before a block
- [ ] Commit messages say what changed

## Commit messages

Imperative mood, at most 72 characters, saying what changed and why it matters:

- Good: `Add Spearman test of popular interest vs evidence score`
- Bad: `update`, `final`, `changes`, `fixed stuff`

Write the message yourself, about what you actually changed. Report section 5.5 quotes commits from the real log, so it is written last, from `output/git_log.txt`.

## Who does what (equal shares)

Each member owns one step of the analysis code, one report section, one review and their own evaluation paragraph.

| Member | R script (analysis step) | Report section | Reviews |
|---|---|---|---|
| Sathwik Reddy Kumbam | `01_load_clean.R` (load, rename, checks) and `Analysis.R` (runner) | 1.2 data set; final assembly | Spearman test PR |
| Karthikeya Kosuru | `02_describe.R` (descriptive statistics, Tables 1 and 2) | 1. Introduction | Scatterplot PR |
| Meghana Muddu | `03_histogram.R` (Figure 2, normality check that decides the test) | 2. Background research and references | Describe PR |
| Tharun Kesana | `04_spearman_test.R` (hypothesis test and decision) | 4. Analysis and 6. Conclusions | Load and clean PR |
| Tharun Raj Gogula | `05_scatterplot.R` (Figure 1, the main plot) | 3. Visualisation | Histogram PR |

Prepared versions of every file are in the shared `repo-structure` folder. Before committing your file:
- read it line by line;
- run it in RStudio;
- change anything you would do differently;
- write a commit message that says what you changed.

Commit in small steps: a first version, then fixes after review. Don't add everything in one commit.

## Tasks, order and owners

| Step | Branch | Files | Owner | Reviewer |
|---|---|---|---|---|
| 1 | `setup/repo-structure` | README.md, CONTRIBUTING.md, .gitignore, .Rproj, data/ | Sathwik | Karthikeya |
| 2 | `feat/load-clean` | Analysis.R, R/01_load_clean.R | Sathwik | Tharun Kesana |
| 2b | `chore/tidy-scripts` | Analysis.R, R/01_load_clean.R (code only, no comments) | Sathwik | Tharun Raj |
| 3 | `feat/describe` | R/02_describe.R, its line in Analysis.R | Karthikeya | Meghana |
| 4 | `feat/histogram` | R/03_histogram.R, its line in Analysis.R | Meghana | Tharun Raj |
| 5 | `feat/spearman-test` | R/04_spearman_test.R, its line in Analysis.R | Tharun Kesana | Sathwik |
| 6 | `feat/scatterplot` | R/05_scatterplot.R, its line in Analysis.R | Tharun Raj | Karthikeya |
| 7 | `run-outputs` | figures/*.png, output/Rscript.log, output/Table*.csv | Sathwik | Tharun Kesana |
| 8 | `tidy-readme` | .gitattributes, README.md (test and result) | Karthikeya | Meghana |
| 9 | `update-contributing` | CONTRIBUTING.md | Meghana | Karthikeya |
| 10 | `final-log` | output/git_log.txt, then the tag `v1.0-submission` | Meghana | Karthikeya |

Steps run one at a time, in order. Start yours only after the previous PR is merged and you have pulled `main`. Each code step (3 to 6) adds its script and its `source()` line to `Analysis.R`, so `Analysis.R` runs cleanly after every merge. The report itself is written outside Git, in our shared Word document: each owner checks their section against its sources, and each member writes their own evaluation paragraph.

## Deadline

Monday 14 December 2026: final check, git log and tag, then submit the report and the CSV.

## Merge conflicts (Practical 2, Part 8)

If `git pull` reports a conflict, open the file, keep the right lines between `<<<<<<<` and `>>>>>>>`, delete the markers, then run `git add <file>`, `git commit` and `git push`. Separate files per task keep conflicts rare.

## Before submission (step 10)

```
git log --date=short --pretty=format:"%h | %ad | %an | %s" > output/git_log.txt
git tag -a v1.0-submission -m "Version submitted on Canvas"
git push origin main --tags
```

`output/git_log.txt` goes into Appendix B as text, not a screenshot.
