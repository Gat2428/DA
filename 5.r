sieve <- function(n) {
    prime <- rep(TRUE, n)

    if (n >= 1) {
        prime[1] <- FALSE
    }

    if (n >= 2) {
        for (i in 2:floor(sqrt(n))) {
            if (prime[i]) {
                for (j in seq(i * i, n, by = i)) {
                    prime[j] <- FALSE
                }
            }
        }
    }

    return(prime)
}

displayPrimes <- function(prime, n) {
    cat("Prime numbers up to", n, "are:\n")

    for (i in 2:n) {
        if (prime[i]) {
            cat(i, " ")
        }
    }
}

n <- as.integer(readline("Enter the limit: "))

primeNumbers <- sieve(n)

displayPrimes(primeNumbers, n)
