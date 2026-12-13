employee <- data.frame(
    Experience = c(1, 2, 3, 4, 5, 6, 7, 8, 9, 10),
    Salary = c(25000, 28000, 32000, 35000, 40000,
               42000, 48000, 50000, 55000, 60000)
)

model <- lm(Salary ~ Experience, data = employee)

employee$Predicted_Salary <- predict(model, newdata = employee)

print(summary(model))
print(coef(model))

sink("coefficients.txt")

cat("Linear Regression Model: Salary vs Experience\n\n")
print(summary(model))

cat("\nRegression Coefficients:\n")
print(coef(model))

sink()

png("salary_best_fit.png", width = 800, height = 600)

plot(employee$Experience, employee$Salary,
     main = "Salary vs Years of Experience",
     xlab = "Years of Experience",
     ylab = "Salary (Rs.)",
     pch = 19,
     col = "blue")

abline(model, col = "red", lwd = 2)

legend("topleft",
       legend = c("Actual Salary", "Best Fit Line"),
       col = c("blue", "red"),
       pch = c(19, NA),
       lty = c(NA, 1),
       lwd = c(NA, 2))

dev.off()

png("actual_vs_predicted.png", width = 800, height = 600)

plot(employee$Salary, employee$Predicted_Salary,
     main = "Actual vs Predicted Salary",
     xlab = "Actual Salary (Rs.)",
     ylab = "Predicted Salary (Rs.)",
     pch = 19,
     col = "darkgreen")

abline(a = 0, b = 1, col = "red", lwd = 2)

legend("topleft",
       legend = c("Predicted Values", "Ideal Prediction Line"),
       col = c("darkgreen", "red"),
       pch = c(19, NA),
       lty = c(NA, 1),
       lwd = c(NA, 2))

dev.off()

correlation <- cor(employee$Salary, employee$Predicted_Salary)

r_squared <- summary(model)$r.squared

cat("Correlation:", correlation, "\n")
cat("R-squared:", r_squared, "\n")

cat("Intercept:", coef(model)[1], "\n")
cat("Slope:", coef(model)[2], "\n")

cat("Interpretation: Salary changes by the slope amount for each additional year of experience.\n")

cat("The intercept is the estimated salary at zero years of experience.\n")

write.csv(employee, "salary_predictions.csv", row.names = FALSE)

cat("Files saved:\n")
cat("1. salary_best_fit.png\n")
cat("2. actual_vs_predicted.png\n")
cat("3. coefficients.txt\n")
cat("4. salary_predictions.csv\n")
