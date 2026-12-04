initial_data_file_path <- "./data/OECD.ELS.SAE,DSD_EARNINGS@GENDER_WAGE_GAP,1.1,filtered,2026-11-15 11-49-45.csv"
resultant_data_file_path <- "./data/wage_gaps_years_2015_2025"

initial_data <- read.csv(initial_data_file_path)

# Get desired columns
DESIRED_COLUMNS <- c("REF_AREA", "Reference.area", "AGGREGATION_OPERATION",
                     "TIME_PERIOD", "OBS_VALUE")

initial_data_specific_columns <- initial_data[DESIRED_COLUMNS]

# Get solely means
means_data <- initial_data_specific_columns[initial_data_specific_columns$AGGREGATION_OPERATION == "MEAN",]

# Output file
write.csv(means_data, resultant_data_file_path)