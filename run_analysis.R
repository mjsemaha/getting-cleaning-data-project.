## run_analysis.R
## Getting and Cleaning Data - Course Project
##
## This script takes the UCI HAR Dataset (smartphone accelerometer and gyroscope data) and:
##   1. Merges the training and test sets into one data set
##   2. Keeps only the mean and standard deviation of each measurement
##   3. Replaces activity codes (1-6) with descriptive activity names
##   4. Gives the variables clear, descriptive names
##   5. Creates a second tidy data set with the average of each variable
##      for each activity and each subject, and writes it to tidy_data.txt
##
## How to run: set your working directory to the folder that contains this script,
## then run source("run_analysis.R"). If the data folder "UCI HAR Dataset" is not
## there, the script downloads and unzips it first.

library(dplyr)

## Step 0. Get the data
## ---------------------------------------------------------------------------
zip_url  <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!dir.exists(data_dir)) {
    if (!file.exists(zip_file)) {
        download.file(zip_url, zip_file, mode = "wb")
    }
    unzip(zip_file)
}

## Read the lookup tables
## ----------------------------------------------------------------------------------
## features.txt: 561 rows, column 1 = column number, column 2 = feature name
features <- read.table(file.path(data_dir, "features.txt"),
                       col.names = c("index", "feature"),
                       stringsAsFactors = FALSE)

## activity_labels.txt: 6 rows, column 1 = code (1-6), column 2 = name (WALKING, ...)
activity_labels <- read.table(file.path(data_dir, "activity_labels.txt"),
                              col.names = c("code", "activity"),
                              stringsAsFactors = FALSE)

## Read one part of the data ("train" or "test")
## Each part has 3 files with the same number of rows:
##   subject_<part>.txt  -> who did the activity (1 to 30)
##   y_<part>.txt        -> which activity (code 1 to 6)
##   X_<part>.txt        -> the 561 measurements
## ---------------------------------------------------------------------------
read_part <- function(part) {
    path <- file.path(data_dir, part)
    subject  <- read.table(file.path(path, paste0("subject_", part, ".txt")),
                           col.names = "subject")
    activity <- read.table(file.path(path, paste0("y_", part, ".txt")),
                           col.names = "activity")
    measures <- read.table(file.path(path, paste0("X_", part, ".txt")))
    cbind(subject, activity, measures)   # side by side: subject | activity | V1..V561
}

## Step 1. Merge the training and test sets into one data set
## ---------------------------------------------------------------------------------
train  <- read_part("train")   # 7352 rows
test   <- read_part("test")    # 2947 rows
merged <- rbind(train, test)   # stacked on top of each other: 10299 rows, 563 columns


## Step 2. Keep only the mean and standard deviation of each measurement
## We keep features whose name contains "-mean()" or "-std()". This gives 66
## features. meanFreq() and the angle(...Mean) variables are left out, because
## they are not the mean of a signal (see README.md).
## ---------------------------------------------------------------------------
keep <- grep("-(mean|std)\\(\\)", features$feature)   # positions among the 561 features

## In 'merged', columns 1-2 are subject and activity, so the measurement
## columns are shifted by 2.
merged <- merged[, c(1, 2, keep + 2)]
names(merged) <- c("subject", "activity", features$feature[keep])

## Step 3. Use descriptive activity names
## Replace the numbers 1-6 with WALKING, WALKING_UPSTAIRS, ... by matching
## against activity_labels.txt
## ---------------------------------------------------------------------------
merged$activity <- factor(merged$activity,
                          levels = activity_labels$code,
                          labels = activity_labels$activity)

## Step 4. Label the data set with descriptive variable names
## e.g. "tBodyAcc-mean()-X" becomes "TimeBodyAccelerometerMeanX"
## ---------------------------------------------------------------------------
new_names <- names(merged)
new_names <- gsub("^t", "Time", new_names)
new_names <- gsub("^f", "Frequency", new_names)
new_names <- gsub("Acc", "Accelerometer", new_names)
new_names <- gsub("Gyro", "Gyroscope", new_names)
new_names <- gsub("Mag", "Magnitude", new_names)
new_names <- gsub("BodyBody", "Body", new_names)      # fixes a typo in the original names
new_names <- gsub("-mean\\(\\)", "Mean", new_names)
new_names <- gsub("-std\\(\\)", "STD", new_names)
new_names <- gsub("-", "", new_names)                 # "-X" -> "X"
names(merged) <- new_names

## Step 5. Second, independent tidy data set:
## the average of each variable for each activity and each subject
## 30 subjects x 6 activities = 180 rows, 2 id columns + 66 averages = 68 columns
## ---------------------------------------------------------------------------
tidy_data <- merged %>%
    group_by(subject, activity) %>%
    summarise(across(everything(), mean), .groups = "drop") %>%
    arrange(subject, activity)

write.table(tidy_data, "tidy_data.txt", row.names = FALSE)
