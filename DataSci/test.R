 a1 <- sample (-10:10, 1)
b1 <- sample (-10:10, 1)
c1 <- sample(-10:10, 1)

 a2 <- sample (-10:10, 1)
b2 <- sample (-10:10, 1)
c2 <- sample (-10:10, 1)

 A <- matrix(c(a1, b1, a2, b2), nrow = 2, byrow = TRUE)
B <- c(c1, c2)

print(A)
print(B)

augmented_matrix <- cbind(A,B)
print(augmented_matrix)

determinant_A <- det(A)
if (determinant_A == 0){
  cat("The system doesn't have a unique solution\n")
} else {
  cat("The system has a unique solution\n")
}

 augmented_matrix[1, ] <- augmented_matrix[1, ] / augmented_matrix[1, 1] # Make pivot 1
augmented_matrix[2, ] <- augmented_matrix[2, ] - augmented_matrix[2, 1] * augmented_matrix[1, ]
augmented_matrix[2, ] <- augmented_matrix[2, ] / augmented_matrix[2, 2] # Make second pivot 1
augmented_matrix[1, ] <- augmented_matrix[1, ] - augmented_matrix[1, 2] * augmented_matrix[2, ]
 solution_gauss <- augmented_matrix[, 3]
print(solution_gauss)

solution_solve <- solve(A,B)
print(solution_solve)

A_inverse <- solve(A)
solution_alt <- A_inverse %*% B 
print(solution_alt)

f1 <- function (x) { (c1 - a1 * x)/b1 }
f2 <- function (x) { (c2 - a2 * x)/b2 }
x_vals <- seq(-10, 10, by = 0.1)

plot(x_vals, f1(x_vals), type = "l", col = "blue", lwd = 2, ylim = c(0, 10),
     xlab = "x", ylab = "y", main = "Visualization of the System of Linear Equations")
lines(x_vals, f2(x_vals), col = "red", lwd = 2)

points(solution_solve[1], solution_solve[2], col = "green", pch = 19, cex = 1.5)

legend("topright", legend(
  "topright",
  legend = c(
    paste(a1, "x +", b1, "y =", c1),
    paste(a2, "x +", b2, "y =", c2),
    "Solution"
  ),
  col = c("blue", "red", "green"),
  lwd = 2,
  pch = c(NA, NA, 19)
)
,
       col = c("blue", "red", "green"), lwd = 2, pch = c(NA, NA, 19))