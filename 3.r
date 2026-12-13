A <- matrix(1:9, nrow = 3, byrow = TRUE)

cat("Matrix A:\n")
print(A)

B <- matrix(10:18, nrow = 3, byrow = TRUE)

cat("Matrix B:\n")
print(B)

cat("Transpose of Matrix A:\n")
print(t(A))

cat("Transpose of Matrix B:\n")
print(t(B))

cat("Addition of Matrices A and B:\n")
print(A + B)

cat("Subtraction of Matrices A and B:\n")
print(A - B)

cat("Element-wise Multiplication:\n")
print(A * B)

cat("Matrix Multiplication:\n")
print(A %*% B)
