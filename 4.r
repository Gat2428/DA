factorial <- function(n) {
    if (n == 0) {
        return(1)
    } else {
        return(n * factorial(n - 1))
    }
}

number <- as.integer(readline(prompt = "Enter a number: "))

if (number < 0) {
    cat("Factorial is not defined for negative numbers.\n")
} else {
    result <- factorial(number)
    cat(paste("The factorial of", number, "is", result, "\n"))
}
