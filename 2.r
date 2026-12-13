revenue <- c(145000, 132000, 158000, 142000, 170000, 165000,
             180000, 175000, 160000, 155000, 168000, 182000)

expenses <- c(120000, 118000, 130000, 125000, 145000, 140000,
              150000, 148000, 138000, 140000, 142000, 150000)

tax_rate <- 0.30

profit <- revenue - expenses

profit_after_tax <- profit - (profit * tax_rate)

profit_margin <- (profit_after_tax / revenue) * 100

mean_profit <- mean(profit_after_tax)

good_months <- profit_after_tax > mean_profit

bad_months <- profit_after_tax < mean_profit

best_month <- profit_after_tax == max(profit_after_tax)

worst_month <- profit_after_tax == min(profit_after_tax)

revenue_k <- round(revenue / 1000)
expenses_k <- round(expenses / 1000)
profit_k <- round(profit / 1000)
profit_after_tax_k <- round(profit_after_tax / 1000)

profit_margin_percent <- round(profit_margin)

cat("Revenue (k):\n")
print(revenue_k)

cat("\nExpenses (k):\n")
print(expenses_k)

cat("\nProfit (k):\n")
print(profit_k)

cat("\nProfit After Tax (k):\n")
print(profit_after_tax_k)

cat("\nProfit Margin (%):\n")
print(profit_margin_percent)

cat("\nGood Months:\n")
print(good_months)

cat("\nBad Months:\n")
print(bad_months)

cat("\nBest Month:\n")
print(best_month)

cat("\nWorst Month:\n")
print(worst_month)

financial_data <- data.frame(
    Revenue = revenue,
    Expenses = expenses,
    Profit = profit,
    Profit_After_Tax = round(profit_after_tax, 2),
    Profit_Margin = round(profit_margin, 2),
    Good_Month = good_months,
    Bad_Month = bad_months,
    Best_Month = best_month,
    Worst_Month = worst_month
)

print(financial_data)

write.csv(financial_data, file = "Financial_Statement.csv",
          row.names = FALSE)

cat("\nCSV file created successfully.\n")
