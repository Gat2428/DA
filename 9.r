employee_data <- data.frame(
    id = 1:20,
    name = c("John", "Jane", "Alice", "Bob", "Charlie",
             "David", "Emma", "Frank", "Grace", "Helen",
             "Ivy", "Jack", "Karen", "Leo", "Mary",
             "Nina", "Oliver", "Peter", "Quinn", "Rachel"),

    salary = c(25000, 30000, 35000, 40000, 45000,
               50000, 55000, 60000, 65000, 70000,
               75000, 80000, 85000, 90000, 95000,
               100000, 105000, 110000, 115000, 120000),

    start_date = as.Date(c(
        "2022-01-10", "2021-11-05", "2020-08-15",
        "2023-03-20", "2019-12-25", "2021-06-30",
        "2022-05-12", "2020-02-18", "2023-09-08",
        "2022-07-01", "2022-03-15", "2021-04-22",
        "2023-02-09", "2020-10-17", "2019-07-03",
        "2021-09-14", "2020-06-28", "2023-01-05",
        "2019-05-21", "2022-11-10"
    )),

    dept = c("HR", "IT", "IT", "Finance", "IT",
             "HR", "Finance", "IT", "HR", "IT",
             "Finance", "HR", "IT", "Finance", "IT",
             "HR", "Finance", "IT", "HR", "IT")
)

print(employee_data)

write.csv(employee_data, "input.csv", row.names = FALSE)

employee_data <- read.csv("input.csv")

num_rows <- nrow(employee_data)
num_columns <- ncol(employee_data)

cat("Total number of rows:", num_rows, "\n")
cat("Total number of columns:", num_columns, "\n")

max_salary <- max(employee_data$salary)

cat("Maximum salary:", max_salary, "\n")

employee_with_max_salary <- employee_data[
    employee_data$salary == max_salary, ]
cat("De tails of e m p lo yee with m ax im um salary:\n\n")
print(employee_with_max_salary)

it_department_employees <- employee_data[
    employee_data$dept == "IT", ]
cat("\n E m p loye es w orking in the IT De partm e nt:\n\n")
print(it_department_employees)

it_department_high_salary <- it_department_employees[
    it_department_employees$salary > 20000, ]
cat("\n E m p loye es w orking in the IT De partm e nt w hose salary is gre ate r than
20 00 0:\n\n")
print(it_department_high_salary)

write.csv(it_department_high_salary,
          "output.csv", row.names = FALSE)
cat(" \n\n Em ploye es w orking in the IT D epartm e nt w hose salary is g re ater than 20 00 0
de tails(d ata) sav ed to o utp ut.csv \n")
