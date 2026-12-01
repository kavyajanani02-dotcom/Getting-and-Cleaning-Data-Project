# Getting and Cleaning Data - Course Project

This repo has my solution for the Getting and Cleaning Data course project.
It uses the UCI HAR Dataset (Samsung Galaxy S smartphone accelerometer data).

## Files
- `run_analysis.R` - the only script. Does the whole analysis.
- `CodeBook.md` - describes the variables, the data and the cleaning steps.
- `tidy_data.txt` - the final tidy data set (180 rows x 68 columns).

## How to run
1. Install dplyr: `install.packages("dplyr")`
2. Put `run_analysis.R` in your working directory.
3. Run `source("run_analysis.R")`.

The script downloads and unzips the data automatically if it is not already
in the working directory. It writes `tidy_data.txt` to the working directory.
To read the result back: `read.table("tidy_data.txt", header = TRUE)`

## What the script does
1. Merges the training and test sets (measurements, subject ids, activity ids).
2. Keeps only the mean() and std() measurements (66 variables).
3. Replaces activity ids with descriptive activity names.
4. Renames the variables to descriptive names.
5. Creates a second tidy data set with the average of each variable for each
   activity and each subject, and saves it as `tidy_data.txt`.