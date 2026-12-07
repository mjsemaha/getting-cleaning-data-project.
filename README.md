# Getting and Cleaning Data – Course Project

This repository contains my solution to the course project for *Getting and Cleaning Data* (Johns Hopkins university). The goal is to take the raw **Human Activity Recognition Using Smartphones** data set and turn it into a tidy data set that is ready for analysis.

## Files in this repository

| File | What it is |
|---|---|
| `run_analysis.R` | The only script. It downloads the data (if needed), cleans it and writes the tidy data set. |
| `CodeBook.md` | Describes the data, every variable in the tidy data set, and all the transformations applied. |
| `tidy_data.txt` | The final tidy data set produced by the script (180 rows × 68 columns). |
| `README.md` | This file. |

## How to run the script

1. Download `run_analysis.R` into a folder on your computer.
2. In R or RStudio, set that folder as the working directory, e.g. `setwd("path/to/folder")`.
3. Make sure the `dplyr` package is installed: `install.packages("dplyr")`.
4. Run `source("run_analysis.R")`.

If the folder `UCI HAR Dataset` is not already in the working directory, the script downloads and unzips it. When it finishes, `tidy_data.txt` appears in the working directory.

To read the result back into R:

```r
tidy <- read.table("tidy_data.txt", header = TRUE)
View(tidy)
```

## How the script works

There is only one script, and it runs from top to bottom in this order:

1. **Get the data**: downloads and unzips the zip file if the data folder is missing.
2. **Read the lookup tables**: `features.txt` (the 561 measurement names) and `activity_labels.txt` (activity codes 1–6 and their names).
3. **Merge training and test sets (step 1)**: for each of `train` and `test`, the subject IDs, activity codes and the 561 measurements are bound side by side with `cbind()`. The two parts are then stacked with `rbind()`, giving 10,299 rows.
4. **Extract mean and standard deviation (step 2)**: only features whose names contain `-mean()` or `-std()` are kept, which leaves 66 measurement columns. I left out `meanFreq()` (a weighted average of frequencies, not the mean of the signal) and the `angle(...)` variables (angles between vectors that only use a mean as input).
5. **Descriptive activity names (step 3)**: the codes 1–6 are replaced by `WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING` and `LAYING`.
6. **Descriptive variable names (step 4)**: abbreviations in the feature names are written out (e.g. `tBodyAcc-mean()-X` → `TimeBodyAccelerometerMeanX`). See `CodeBook.md` for the full list of rules.
7. **Tidy data set (step 5)**: the data are grouped by subject and activity, and the mean of every variable is computed. The result is written to `tidy_data.txt` with `write.table(row.names = FALSE)`.

## Why the output is tidy

- Each variable forms one column (subject, activity, and the 66 averaged measurements).
- Each observation forms one row (one subject doing one activity: 30 subjects × 6 activities = 180 rows).
- The whole table is about one kind of observational unit.

This is the *wide* form of tidy data. A *long* form (subject, activity, variable, average) would also be tidy; I chose the wide form because each measurement is a separate variable.

## Source of the data

Jorge L. Reyes-Ortiz, Davide Anguita, Alessandro Ghio, Luca Oneto. Smartlab – Non Linear Complex Systems Laboratory, Università degli Studi di Genova.
<http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>
