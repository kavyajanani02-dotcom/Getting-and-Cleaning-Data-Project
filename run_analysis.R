## run_analysis.R
## Getting and Cleaning Data - Course Project
## Uses the UCI HAR Dataset (Samsung Galaxy S accelerometer data).

library(dplyr)

## ---- 0. Download and unzip the data (skipped if already present) ----
url      <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (file.exists("features.txt")) {
  data_dir <- "."
} else if (!file.exists(data_dir)) {
  if (!file.exists(zip_file)) download.file(url, zip_file, mode = "wb")
  unzip(zip_file)
}
} else if (!file.exists(data_dir)) {
  if (!file.exists(zip_file)) download.file(url, zip_file, mode = "wb")
  unzip(zip_file)
}

## ---- Read the shared lookup files ----
features   <- read.table(file.path(data_dir, "features.txt"),
                         col.names = c("id", "feature"),
                         stringsAsFactors = FALSE)
activities <- read.table(file.path(data_dir, "activity_labels.txt"),
                         col.names = c("activity_id", "activity"),
                         stringsAsFactors = FALSE)

## Helper: read one split ("train" or "test") into one data frame
read_split <- function(split) {
  x <- read.table(file.path(data_dir, split, paste0("X_", split, ".txt")),
                  col.names = features$feature, check.names = FALSE)
  y <- read.table(file.path(data_dir, split, paste0("y_", split, ".txt")),
                  col.names = "activity_id")
  s <- read.table(file.path(data_dir, split, paste0("subject_", split, ".txt")),
                  col.names = "subject")
  cbind(subject = s$subject, activity_id = y$activity_id, x)
}

## ---- 1. Merge the training and test sets ----
merged <- rbind(read_split("train"), read_split("test"))

## ---- 2. Keep only mean and standard deviation measurements ----
## mean() and std() only; meanFreq() and the angle(...Mean) variables are excluded
keep <- grepl("-(mean|std)\\(\\)", features$feature)
extracted <- merged[, c(TRUE, TRUE, keep)]

## ---- 3. Use descriptive activity names ----
extracted <- merge(extracted, activities, by = "activity_id")
extracted$activity_id <- NULL
extracted <- extracted[, c("subject", "activity",
                           setdiff(names(extracted), c("subject", "activity")))]

## ---- 4. Label the data set with descriptive variable names ----
nm <- names(extracted)
nm <- gsub("\\(\\)", "", nm)
nm <- gsub("-mean", "Mean", nm)
nm <- gsub("-std", "Std", nm)
nm <- gsub("-", "", nm)
nm <- sub("^t", "time", nm)
nm <- sub("^f", "frequency", nm)
nm <- gsub("Acc", "Accelerometer", nm)
nm <- gsub("Gyro", "Gyroscope", nm)
nm <- gsub("Mag", "Magnitude", nm)
nm <- gsub("BodyBody", "Body", nm)   # fixes a typo present in the raw feature names
names(extracted) <- nm

## ---- 5. Tidy data set: average of each variable per activity and subject ----
tidy_averages <- extracted %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean), .groups = "drop") %>%
  arrange(subject, activity)

write.table(tidy_averages, "tidy_data.txt", row.names = FALSE)
