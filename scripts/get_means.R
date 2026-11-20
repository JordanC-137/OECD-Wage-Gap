# Isolate dataset to solely means
OECD_wage_gap_2015.2024_means_medians <- read.csv("data/OECD_wage_gap_2015-2024_means_medians.csv")

OECD_wage_gap_2015.2024_means <- OECD_wage_gap_2015.2024_means_medians[OECD_wage_gap_2015.2024_means_medians$AGGREGATION_OPERATION == "MEAN",]