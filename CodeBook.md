# Code Book

This code book describes the data in `tidy_data.txt`, the variables it contains, and every transformation that `run_analysis.R` applies to the raw data.

## 1. The raw data

**Source:** Human Activity Recognition Using Smartphones Data Set, UCI Machine Learning Repository
<http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones>

**The experiment:** 30 volunteers aged 19–48 each performed six activities (walking, walking upstairs, walking downstairs, sitting, standing, laying) while wearing a Samsung Galaxy S II smartphone on the waist. The phone's accelerometer and gyroscope recorded 3-axial linear acceleration and 3-axial angular velocity at 50 Hz. The signals were filtered for noise and cut into windows of 2.56 seconds with 50% overlap (128 readings per window). From each window, 561 features were computed. The volunteers were randomly split into a training set (70%, 21 subjects) and a test set (30%, 9 subjects).

**Files used by the script:**

| File | Content |
|---|---|
| `features.txt` | Names of the 561 features |
| `activity_labels.txt` | Activity codes (1–6) and their names |
| `train/X_train.txt`, `test/X_test.txt` | The 561 feature values per window (7,352 and 2,947 rows) |
| `train/y_train.txt`, `test/y_test.txt` | Activity code for each window |
| `train/subject_train.txt`, `test/subject_test.txt` | Subject ID (1–30) for each window |

The `Inertial Signals` folders hold the raw signal readings and are not needed for this project.

## 2. Transformations

1. **Merge:** for each of train and test, subject, activity and the 561 features were bound column-wise; the two sets were then stacked row-wise. Result: 10,299 rows × 563 columns.
2. **Extract:** only features whose names contain `-mean()` (mean value) or `-std()` (standard deviation) were kept: 33 means + 33 standard deviations = 66 features. `meanFreq()` and `angle(...)` variables were excluded because they are not the mean or standard deviation of a measurement.
3. **Activity names:** activity codes were replaced with the labels in `activity_labels.txt` and stored as a factor.
4. **Variable names:** the original feature names were made descriptive with these replacements:

| Original | Replaced with |
|---|---|
| leading `t` | `Time` (time-domain signal) |
| leading `f` | `Frequency` (frequency-domain signal, after a Fast Fourier Transform) |
| `Acc` | `Accelerometer` |
| `Gyro` | `Gyroscope` |
| `Mag` | `Magnitude` (Euclidean norm of the X, Y, Z signals) |
| `BodyBody` | `Body` (corrects a duplication in the original names) |
| `-mean()` | `Mean` |
| `-std()` | `STD` |
| `-X`, `-Y`, `-Z` | `X`, `Y`, `Z` (axis of the signal) |

5. **Summarise:** the data were grouped by `subject` and `activity`, and the mean of each of the 66 variables was computed for each group. Result: 180 rows (30 subjects × 6 activities) × 68 columns, written to `tidy_data.txt`.

## 3. Variables in `tidy_data.txt`

### Identifiers

| # | Variable | Description | Values |
|---|---|---|---|
| 1 | `subject` | ID of the volunteer | Integer, 1 to 30 |
| 2 | `activity` | Activity performed | `WALKING`, `WALKING_UPSTAIRS`, `WALKING_DOWNSTAIRS`, `SITTING`, `STANDING`, `LAYING` |

### Measurements

Each of the 66 measurement columns holds the **average**, for one subject and one activity, of a mean or standard-deviation feature from the original data.

**Units:** in the original data all features were normalized and bounded within [-1, 1], so the values have no units. (Before normalization, accelerometer signals were in standard gravity units *g* and gyroscope signals in radians per second.)

**How to read a name**, e.g. `TimeBodyAccelerometerJerkMeanX`:
- `Time` / `Frequency`: time domain or frequency domain
- `Body` / `Gravity`: the body-motion or gravity part of the acceleration signal
- `Accelerometer` / `Gyroscope`: which sensor
- `Jerk`: derived from the rate of change of the signal (body linear acceleration and angular velocity over time)
- `Magnitude`: size of the 3-D signal, computed with the Euclidean norm
- `Mean` / `STD`: mean or standard deviation of the signal in each window
- `X` / `Y` / `Z`: axis

| # | Variable |
|---|---|
| 3 | `TimeBodyAccelerometerMeanX` |
| 4 | `TimeBodyAccelerometerMeanY` |
| 5 | `TimeBodyAccelerometerMeanZ` |
| 6 | `TimeBodyAccelerometerSTDX` |
| 7 | `TimeBodyAccelerometerSTDY` |
| 8 | `TimeBodyAccelerometerSTDZ` |
| 9 | `TimeGravityAccelerometerMeanX` |
| 10 | `TimeGravityAccelerometerMeanY` |
| 11 | `TimeGravityAccelerometerMeanZ` |
| 12 | `TimeGravityAccelerometerSTDX` |
| 13 | `TimeGravityAccelerometerSTDY` |
| 14 | `TimeGravityAccelerometerSTDZ` |
| 15 | `TimeBodyAccelerometerJerkMeanX` |
| 16 | `TimeBodyAccelerometerJerkMeanY` |
| 17 | `TimeBodyAccelerometerJerkMeanZ` |
| 18 | `TimeBodyAccelerometerJerkSTDX` |
| 19 | `TimeBodyAccelerometerJerkSTDY` |
| 20 | `TimeBodyAccelerometerJerkSTDZ` |
| 21 | `TimeBodyGyroscopeMeanX` |
| 22 | `TimeBodyGyroscopeMeanY` |
| 23 | `TimeBodyGyroscopeMeanZ` |
| 24 | `TimeBodyGyroscopeSTDX` |
| 25 | `TimeBodyGyroscopeSTDY` |
| 26 | `TimeBodyGyroscopeSTDZ` |
| 27 | `TimeBodyGyroscopeJerkMeanX` |
| 28 | `TimeBodyGyroscopeJerkMeanY` |
| 29 | `TimeBodyGyroscopeJerkMeanZ` |
| 30 | `TimeBodyGyroscopeJerkSTDX` |
| 31 | `TimeBodyGyroscopeJerkSTDY` |
| 32 | `TimeBodyGyroscopeJerkSTDZ` |
| 33 | `TimeBodyAccelerometerMagnitudeMean` |
| 34 | `TimeBodyAccelerometerMagnitudeSTD` |
| 35 | `TimeGravityAccelerometerMagnitudeMean` |
| 36 | `TimeGravityAccelerometerMagnitudeSTD` |
| 37 | `TimeBodyAccelerometerJerkMagnitudeMean` |
| 38 | `TimeBodyAccelerometerJerkMagnitudeSTD` |
| 39 | `TimeBodyGyroscopeMagnitudeMean` |
| 40 | `TimeBodyGyroscopeMagnitudeSTD` |
| 41 | `TimeBodyGyroscopeJerkMagnitudeMean` |
| 42 | `TimeBodyGyroscopeJerkMagnitudeSTD` |
| 43 | `FrequencyBodyAccelerometerMeanX` |
| 44 | `FrequencyBodyAccelerometerMeanY` |
| 45 | `FrequencyBodyAccelerometerMeanZ` |
| 46 | `FrequencyBodyAccelerometerSTDX` |
| 47 | `FrequencyBodyAccelerometerSTDY` |
| 48 | `FrequencyBodyAccelerometerSTDZ` |
| 49 | `FrequencyBodyAccelerometerJerkMeanX` |
| 50 | `FrequencyBodyAccelerometerJerkMeanY` |
| 51 | `FrequencyBodyAccelerometerJerkMeanZ` |
| 52 | `FrequencyBodyAccelerometerJerkSTDX` |
| 53 | `FrequencyBodyAccelerometerJerkSTDY` |
| 54 | `FrequencyBodyAccelerometerJerkSTDZ` |
| 55 | `FrequencyBodyGyroscopeMeanX` |
| 56 | `FrequencyBodyGyroscopeMeanY` |
| 57 | `FrequencyBodyGyroscopeMeanZ` |
| 58 | `FrequencyBodyGyroscopeSTDX` |
| 59 | `FrequencyBodyGyroscopeSTDY` |
| 60 | `FrequencyBodyGyroscopeSTDZ` |
| 61 | `FrequencyBodyAccelerometerMagnitudeMean` |
| 62 | `FrequencyBodyAccelerometerMagnitudeSTD` |
| 63 | `FrequencyBodyAccelerometerJerkMagnitudeMean` |
| 64 | `FrequencyBodyAccelerometerJerkMagnitudeSTD` |
| 65 | `FrequencyBodyGyroscopeMagnitudeMean` |
| 66 | `FrequencyBodyGyroscopeMagnitudeSTD` |
| 67 | `FrequencyBodyGyroscopeJerkMagnitudeMean` |
| 68 | `FrequencyBodyGyroscopeJerkMagnitudeSTD` |
