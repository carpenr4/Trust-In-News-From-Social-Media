library(readr) 
data <- read_csv("data.csv")
dim(data)
names(data)
summary(data)

# descriptive statistics for table 1
# for a qual var
table(data$most_frequent_news)
table(data$trust_news_media)

# contingency table between most frequent news and trust in news media
table(data$most_frequent_news , data$trust_news_media)

# chi squared test
chisq.test(table(data$most_frequent_news , data$trust_news_media))

# assess chi-square assumption of expected cell counts
chisq.test(table(data$most_frequent_news,
                 data$trust_news_media))$expected
