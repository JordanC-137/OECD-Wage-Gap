# Isolate dataset to solely means

install.packages("dplyr")
library("dplyr")

OECD_wage_gap_2015.2024_means_medians <- read.csv("data/OECD_wage_gap_2015-2024_means_medians.csv")

OECD_wage_gap_2015.2024_means <- OECD_wage_gap_2015.2024_means_medians[OECD_wage_gap_2015.2024_means_medians$AGGREGATION_OPERATION == "MEAN",]

wage_gaps_2015 <- OECD_wage_gap_2015.2024_means[OECD_wage_gap_2015.2024_means$TIME_PERIOD == 2015,]
wage_gaps_2025 <- OECD_wage_gap_2015.2024_means[OECD_wage_gap_2015.2024_means$TIME_PERIOD == 2025,]

wage_gaps_2015_and_2025 <- merge(x = wage_gaps_2015, y = wage_gaps_2025[c("Reference.area", "TIME_PERIOD", "OBS_VALUE")], by = "Reference.area",
                                 all = FALSE)

wage_gaps_2015_and_2025["Change_over_decade"] = wage_gaps_2015_and_2025["OBS_VALUE.y"] - wage_gaps_2015_and_2025["OBS_VALUE.x"]
wage_gaps_2015_and_2025 <- wage_gaps_2015_and_2025[order(wage_gaps_2015_and_2025$Change_over_decade),]
