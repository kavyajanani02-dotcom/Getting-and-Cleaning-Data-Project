# Code Book

## Source data
UCI HAR Dataset: accelerometer and gyroscope signals from the Samsung Galaxy S
smartphone, collected from 30 volunteers doing 6 activities.
http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones

## Transformations (done in run_analysis.R)
1. Training and test sets were merged into one data set (10299 observations).
2. Only the mean() and std() measurements were kept (66 of 561 features).
meanFreq() and the angle() variables were not included.
3. Activity ids were replaced with the activity names from activity_labels.txt.
4. Variable names were made descriptive (see "Naming" below).
5. The tidy data set has the average of each variable for each subject and
each activity: 30 subjects x 6 activities = 180 rows.

## Identifier variables
| Variable | Description |
  |----------|-------------|
  | subject  | Volunteer id, integer 1 to 30 |
  | activity | WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING |
  
  ## Measurement variables (66)
  All are averages (per subject and activity) of the original mean or standard
deviation values. The original features are normalized to the range [-1, 1],
so they have no units.

Naming:
  - `time` prefix: signal in the time domain. `frequency` prefix: Fast Fourier Transform applied.
- `Body` / `Gravity`: body motion component / gravity component.
- `Accelerometer` / `Gyroscope`: sensor. `Jerk`: jerk signal derived from body motion.
- `Magnitude`: magnitude of the 3 axes, calculated with the Euclidean norm.
- `Mean` / `Std`: mean value / standard deviation.
- `X`, `Y`, `Z`: axis of the signal (missing for Magnitude variables).

Variables with X, Y, Z (each has Mean and Std, so 48 variables):
  - timeBodyAccelerometer, timeGravityAccelerometer, timeBodyAccelerometerJerk,
timeBodyGyroscope, timeBodyGyroscopeJerk
- frequencyBodyAccelerometer, frequencyBodyAccelerometerJerk, frequencyBodyGyroscope

Example: `timeBodyAccelerometerMeanX`, `frequencyBodyGyroscopeStdZ`

Magnitude variables (each has Mean and Std, so 18 variables):
  - timeBodyAccelerometerMagnitude, timeGravityAccelerometerMagnitude,
timeBodyAccelerometerJerkMagnitude, timeBodyGyroscopeMagnitude,
timeBodyGyroscopeJerkMagnitude
- frequencyBodyAccelerometerMagnitude, frequencyBodyAccelerometerJerkMagnitude,
frequencyBodyGyroscopeMagnitude, frequencyBodyGyroscopeJerkMagnitude

Example: `timeBodyAccelerometerMagnitudeMean`