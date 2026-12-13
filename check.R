# check.R: run before any analysis. Stops with an error if something is off.
# Usage: Rscript check.R              (checks the simulated data)
#        Rscript check.R data/raw/answers.csv   (checks the real data, locally)

args <- commandArgs(trailingOnly = TRUE)
data_file <- if (length(args) > 0) args[1] else "data/simulated/simulated_answers.csv"

design <- read.csv("design/design.csv", stringsAsFactors = FALSE)
d <- read.csv(data_file, stringsAsFactors = FALSE)

handovers <- c("agent_only", "ask_owner", "ask_community")
values <- c("low", "high")

# 1. The design table has exactly the six cells, each once, and an image for each
stopifnot(nrow(design) == 6)
stopifnot(setequal(paste(design$handover, design$kit_value),
                   paste(rep(handovers, each = 2), values)))
stopifnot(all(file.exists(file.path("design/mockups", design$image))))

# 2. Only known factor levels in the data
stopifnot(all(d$handover %in% handovers), all(d$kit_value %in% values))

# 3. Every respondent rated all six screens, each once
per_person <- table(d$respondent)
stopifnot(all(per_person == 6))
stopifnot(!any(duplicated(d[, c("respondent", "handover", "kit_value")])))

# 4. Trust inside the 1-7 scale, no missing values
stopifnot(all(!is.na(d$trust)), all(d$trust >= 1 & d$trust <= 7))

# 5. Screen positions 1-6 per person (random order was recorded)
stopifnot(all(tapply(d$position, d$respondent, function(p) setequal(p, 1:6))))

cat("All checks passed:", length(per_person), "respondents,", nrow(d), "ratings\n")
cat("Cell means (trust):\n")
print(round(tapply(d$trust, list(d$handover, d$kit_value), mean), 2))
