n <- 10
p <- 0.25

x <- 0:n
pmf <- dbinom(x, size = n, prob = p)

barplot(pmf,
        names.arg = x,
        col = "red",
        main = "Binomial Distribution (n=15, p=0.65)",
        xlab = "Number of Successes",
        ylab = "Probability")






p1 <- 0.62
p2 <- 0.75

pmf1 <- dbinom(x, size = n, prob = p1)
pmf2 <- dbinom(x, size = n, prob = p2)

plot(x, pmf1, type = "o", col = "blue",
     main = "Effect of Probability on Binomial PMF",
     xlab = "Successes", ylab = "Probability")

lines(x, pmf2, type = "o", col = "orange")

legend("topright",
       legend = c("p = 0.65", "p = 0.35"),
       col = c("blue", "orange"),
       lty = 1)








lambda <- 7

x <- 0:60
pmf <- dpois(x, lambda)

plot(x, pmf,
     type = "h",
     lwd = 3,
     col = "purple",
     main = "Poisson Distribution (λ = 7)",
     xlab = "Number of Events",
     ylab = "Probability")









pmf_low <- dpois(x, 3)
pmf_high <- dpois(x, 11)

plot(x, pmf_low, type = "o", col = "darkgreen",
     main = "Effect of Lambda on Poisson PMF",
     xlab = "Events", ylab = "Probability")

lines(x, pmf_high, type = "o", col = "red")

legend("topright",
       legend = c("λ = 3", "λ = 11"),
       col = c("darkgreen", "red"),
       lty = 1)






mu <- 40
sigma <- 3

x <- seq(20, 80, length = 200)
y <- dnorm(x, mean = mu, sd = sigma)

plot(x, y,
     type = "l",
     lwd = 2,
     col = "black",
     main = "Normal Distribution (μ = 50, σ = 8)",
     xlab = "X",
     ylab = "Density")









y1 <- dnorm(x, mean = 50, sd = 4)
y2 <- dnorm(x, mean = 50, sd = 12)

plot(x, y1, type = "l", col = "green",
     main = "Effect of Standard Deviation",
     xlab = "X", ylab = "Density")

lines(x, y2, col = "magenta")

legend("topright",
       legend = c("σ = 4", "σ = 12"),
       col = c("green", "magenta"),
       lty = 1)












