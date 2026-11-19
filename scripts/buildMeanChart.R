# Build chart of mean data for latest available year (2025)

data <- subset(x = OECD_wage_gap_2015.2024_means_medians, 
               subset = TIME_PERIOD == 2024 & AGGREGATION_OPERATION == "MEAN",
               select = c(REF_AREA, OBS_VALUE))
data <- data[order(-data$OBS_VALUE),]

ten_highest_wage_gap_nations <- head(data, n=10)
ten_lowest_wage_gap_nations <- tail(data, n=10)

barplot(height = ten_highest_wage_gap_nations$OBS_VALUE, names.arg = ten_highest_wage_gap_nations$REF_AREA,
        main = "10 largest Wage Gap Countries",
        xlab = "Country Code",
        ylab = "Wage Gap as Percentage Difference",
        ylim = c(0, 30))

barplot(height = ten_lowest_wage_gap_nations$OBS_VALUE, names.arg = ten_lowest_wage_gap_nations$REF_AREA,
        main = "10 lowest Wage Gap Countries",
        xlab = "Country Code",
        ylab = "Wage Gap as Percentage Difference",
        ylim = c(0, 10))
