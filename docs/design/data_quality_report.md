# Movie Ratings and Genre Analysis System
## Data Quality Report

### 1. Dataset Overview

The project uses the MovieLens 100K dataset from GroupLens Research.

- **Dataset:** MovieLens 100K
- **Rating records:** 100,000
- **Users:** 943
- **Movies:** 1,682
- **Rating scale:** 1–5
- **Format:** Original dataset files
- **Source:** GroupLens Research

### 2. Data Quality Checks

| Quality Check | Finding | Status |
|---|---|---|
| Total rating records | 100,000 records | Verified |
| Record structure | Each rating record contains 4 fields | Verified |
| Malformed records | 0 | Verified |
| Rating range | Expected scale is 1–5 | Verified from dataset documentation and sample |
| Sample missing values | No missing fields in first 5 inspected records | Sample verified |
| Full-file missing values | Not fully counted | Not verified |
| Duplicate records | Full-file duplicate count not obtained | Not verified |
| Invalid user/movie references | Full-file validation not performed | Not verified |
| Inconsistent values | Full-file validation not performed | Not verified |

### 3. Sample Data Inspection

The first five records inspected in the original `u.data` file were:

| User ID | Movie ID | Rating | Timestamp |
|---:|---:|---:|---:|
| 196 | 242 | 3 | 881250949 |
| 186 | 302 | 3 | 891717742 |
| 22 | 377 | 1 | 878887116 |
| 244 | 51 | 2 | 880606923 |
| 166 | 346 | 1 | 886397596 |

The inspected records contain all four expected fields. The ratings in this sample are within the expected 1–5 range.

### 4. Data Cleaning Status

No cleaning or modification was performed during Phase II. The original MovieLens files were preserved in the `data/raw/` directory.

The following activities remain planned for the data preparation and implementation phase:

- Full-file missing-value validation
- Full-file duplicate-record validation
- Validation of user and movie references
- Validation of rating values
- Review of timestamp formats
- Verification of movie-genre relationships
- Documentation of any transformations during import

### 5. Conclusion

The MovieLens dataset contains 100,000 rating records, and the rating file structure was verified. All records were confirmed to have the expected four-field structure, with zero malformed records detected.

A sample of the first five records was inspected and found to contain complete fields and ratings within the expected range. Full-file checks for missing values, duplicate records, invalid references, and inconsistent values have not yet been completed.

The dataset is suitable for the planned database design. Further data validation and cleaning will be completed during the data preparation and implementation phase. The original dataset files were not altered during Phase II.
