a1 <- sample(-10:10, 1)
b1 <- sample(-10:10, 1)
c1 <- sample(-10:10, 1)
d1 <- sample(-10:10, 1)

a2 <- sample(-10:10, 1)
b2 <- sample(-10:10, 1)
c2 <- sample(-10:10, 1)
d2 <- sample(-10:10, 1)

a3 <- sample(-10:10, 1)
b3 <- sample(-10:10, 1)
c3 <- sample(-10:10, 1)
d3 <- sample(-10:10, 1)



A <- matrix(
  c(a1, b1, c1,
    a2, b2, c2,
    a3, b3, c3),
  nrow = 3,
  byrow = TRUE
)

B <- c(d1, d2, d3)

print(A)
print(B)

augmented_matrix <- cbind(A, B)
print(augmented_matrix)

determinant_A <- det(A)

if (abs(determinant_A) == 0) {
  cat("The system does not have a unique solution.\n")
} else {
  cat("The system has a unique solution.\n")
}

gauss_jordan_3d <- function(A, B) {
  augmented_matrix <- cbind(A, B)
  n <- nrow(A)
  
  for (i in 1:n) {
    
    
    augmented_matrix[i, ] <- augmented_matrix[i, ] / augmented_matrix[i, i]
    
    for (j in 1:n) {
      if (j != i) {
        augmented_matrix[j, ] <-
          augmented_matrix[j, ] -
          augmented_matrix[j, i] * augmented_matrix[i, ]
      }
    }
  }
  
  augmented_matrix[, n + 1]
}

solution_gauss_3 <- gauss_jordan_3d(A, B)
print(solution_gauss_3)

solution_solve_3 <- solve(A, B)
print(solution_solve_3)

A_inverse <- solve(A)
solution_alt <- A_inverse %*% B
print(solution_alt)

library(rgl)

plane1 <- function(x, y) (d1 - a1 * x - b1 * y) / c1
plane2 <- function(x, y) (d2 - a2 * x - b2 * y) / c2
plane3 <- function(x, y) (d3 - a3 * x - b3 * y) / c3

x_vals <- seq(-10, 10, length.out = 30)
y_vals <- seq(-10, 10, length.out = 30)

z1 <- outer(x_vals, y_vals, plane1)
z2 <- outer(x_vals, y_vals, plane2)
z3 <- outer(x_vals, y_vals, plane3)

open3d()

surface3d(x_vals, y_vals, z1, color = "blue", alpha = 0.5)
surface3d(x_vals, y_vals, z2, color = "red", alpha = 0.5)
surface3d(x_vals, y_vals, z3, color = "green", alpha = 0.5)

solution <- solve(A, B)
points3d(solution[1], solution[2], solution[3], col = "black", size = 10)

legend_text <- c(
  paste(a1, "x +", b1, "y +", c1, "z =", d1),
  paste(a2, "x +", b2, "y +", c2, "z =", d2),
  paste(a3, "x +", b3, "y +", c3, "z =", d3),
  "Solution"
)
legend_text <- c(
  paste(a1, "x +", b1, "y +", c1, "z =", d1),
  paste(a2, "x +", b2, "y +", c2, "z =", d2),
  paste(a3, "x +", b3, "y +", c3, "z =", d3),
  "Solution"
)