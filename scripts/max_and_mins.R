install.packages("dplyr")
library("dplyr")

# 2015 Max and mins
data_2015 <- OECD_wage_gap_2015.2024_means_medians[OECD_wage_gap_2015.2024_means_medians$TIME_PERIOD == 2015,]
minimum_gap_in_2015 <- min(data_2015$OBS_VALUE)
maximum_gap_in_2015 <- max(data_2015$OBS_VALUE)

min_2015_data <- data_2015[data_2015$OBS_VALUE == minimum_gap_in_2015, ]
min_2015_data[c("Reference.area", "OBS_VALUE")]

max_2015_data <- data_2015[data_2015$OBS_VALUE == maximum_gap_in_2015, ]
max_2015_data[c("Reference.area", "OBS_VALUE")]

# Work out largest differences in Wage Gap
just_means <- OECD_wage_gap_2015.2024_means_medians[OECD_wage_gap_2015.2024_means_medians$AGGREGATION_OPERATION == "MEAN",]
dplyr_stat <- just_means %>% group_by(REF_AREA) %>% summarise(mean.gap = max(OBS_VALUE) - min(OBS_VALUE))
View(dplyr_stat)
# 2024 Max and mins
