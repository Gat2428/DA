install.packages("MASS")
library(MASS)

data(mammals)

head(mammals)
str(mammals)

pearson <- cor(mammals$body, mammals$brain,
               method = "pearson")

spearman <- cor(mammals$body, mammals$brain,
                method = "spearman")

cat("Pearson correlation =", pearson, "\n")
cat("Spearman correlation =", spearman, "\n")

plot(mammals$body,
     mammals$brain,
     main = "Body Weight vs Brain Weight",
     xlab = "Body Weight",
     ylab = "Brain Weight",
     pch = 19)

log_pearson <- cor(log(mammals$body),
                   log(mammals$brain),
                   method = "pearson")

log_spearman <- cor(log(mammals$body),
                    log(mammals$brain),
                    method = "spearman")

cat("Log Pearson correlation =", log_pearson, "\n")
cat("Log Spearman correlation =", log_spearman, "\n")

plot(log(mammals$body),
     log(mammals$brain),
     main = "Log Body Weight vs Log Brain Weight",
     xlab = "Log Body Weight",
     ylab = "Log Brain Weight",
     pch = 19)
