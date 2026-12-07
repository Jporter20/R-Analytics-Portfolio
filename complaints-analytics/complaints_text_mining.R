# Complaints Text Mining
# Frequent terms in selected complaint categories, plus a simple bar chart.

rm(list = ls())
gc(reset = TRUE)

library(tm)
library(SnowballC)
library(wordcloud)
library(RColorBrewer)

use_sample_data <- TRUE
repo_root <- if (dir.exists("data")) "." else ".."
data_dir <- file.path(repo_root, "data")
output_dir <- file.path(repo_root, "output")
if (!dir.exists(output_dir)) dir.create(output_dir, recursive = TRUE)

if (use_sample_data) {
  complaints <- read.csv(file.path(data_dir, "sample_complaint_descriptions.csv"), stringsAsFactors = FALSE)
} else {
  stop("Set use_sample_data <- TRUE, or load a private complaints extract.")
}

# Original filter: credit-reporting categories, received_date after 2019
focus <- subset(
  complaints,
  category_value %in% c("Credit Bureau Reporting", "Credit Reporting")
)

docs <- Corpus(VectorSource(focus$description))
docs <- tm_map(docs, content_transformer(tolower))
docs <- tm_map(docs, removeNumbers)
docs <- tm_map(docs, removeWords, stopwords("english"))
docs <- tm_map(docs, removePunctuation)
docs <- tm_map(docs, stripWhitespace)

dtm <- TermDocumentMatrix(docs)
m <- as.matrix(dtm)
v <- sort(rowSums(m), decreasing = TRUE)
term_freq <- data.frame(word = names(v), freq = v, row.names = NULL)
print(head(term_freq, 10))
write.csv(term_freq, file.path(output_dir, "complaint_term_frequencies.csv"), row.names = FALSE)

set.seed(1234)
png(file.path(output_dir, "complaint_wordcloud.png"), width = 800, height = 600)
wordcloud(
  words = term_freq$word,
  freq = term_freq$freq,
  min.freq = 1,
  max.words = 200,
  random.order = FALSE,
  rot.per = 0.35,
  colors = brewer.pal(8, "Dark2")
)
dev.off()

png(file.path(output_dir, "complaint_top_words.png"), width = 800, height = 500)
barplot(
  term_freq$freq[seq_len(min(10, nrow(term_freq)))],
  las = 2,
  names.arg = term_freq$word[seq_len(min(10, nrow(term_freq)))],
  col = "lightblue",
  main = "Most frequent words in credit-reporting complaint categories",
  ylab = "Word frequency"
)
dev.off()

message("Wrote term frequencies, word cloud, and bar chart to ", output_dir)
