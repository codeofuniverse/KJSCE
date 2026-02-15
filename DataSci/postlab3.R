prob_8 <- dbinom(8, size = 10, prob = 0.9)
print(paste("Probability of exactly 8 non-defective bulbs:", round(prob_8, 4)))

 successes <- 0:10
probs <- dbinom(successes, size = 10, prob = 0.9)
barplot(probs, names.arg = successes, col = "skyblue", 
        main = "Binomial Distribution (n=10, p=0.9)",
        xlab = "Number of Non-Defective Bulbs", ylab = "Probability")


x <- 0:10
pmf_90 <- dbinom(x, 10, 0.9)
pmf_80 <- dbinom(x, 10, 0.8)

plot(x, pmf_90, type = "b", col = "blue", pch = 16, ylim = c(0, 0.4),
     main = "PMF Shift: p=0.9 vs p=0.8", ylab = "Probability")
lines(x, pmf_80, type = "b", col = "red", pch = 17)
legend("topleft", legend=c("p=0.9", "p=0.8"), col=c("blue", "red"), pch=16:17)




n1 <- 10; n2 <- 20; p <- 0.9
mean1 <- n1 * p; mean2 <- n2 * p
sd1 <- sqrt(n1 * p * (1-p)); sd2 <- sqrt(n2 * p * (1-p))

cat("n=10: Mean =", mean1, ", SD =", sd1, "\n")
cat("n=20: Mean =", mean2, ", SD =", sd2, "\n")





prob_3 <- dpois(3, lambda = 5)
print(paste("Probability of exactly 3 calls:", round(prob_3, 4)))

 set.seed(123)
calls_per_hour <- rpois(100, lambda = 5)
hist(calls_per_hour, breaks = 15, col = "lightgreen", 
     main = "Call Volume Over 100 Hours", xlab = "Number of Calls")







x <- 0:20
pmf_5 <- dpois(x, lambda = 5)
pmf_10 <- dpois(x, lambda = 10)

plot(x, pmf_5, type = "o", col = "blue", main = "Poisson PMF: λ=5 vs λ=10")
lines(x, pmf_10, type = "o", col = "red")
legend("topright", legend=c("λ=5", "λ=10"), col=c("blue", "red"), pch=1)








prob_range <- pnorm(170, mean = 170, sd = 10) - pnorm(160, mean = 170, sd = 10)
print(paste("Probability of height between 160-170cm:", round(prob_range, 4)))

 x <- seq(130, 210, length=100)
y <- dnorm(x, mean=170, sd=10)
plot(x, y, type="l", lwd=2, main="Normal Distribution of Heights")
abline(v=c(160, 170), col="red", lty=2)












x <- seq(120, 220, length=200)
y_narrow <- dnorm(x, mean=170, sd=5)
y_wide <- dnorm(x, mean=170, sd=15)

plot(x, y_narrow, type="l", col="blue", main="Effect of Standard Deviation")
lines(x, y_wide, col="red")
legend("topright", legend=c("σ=5 (Tall/Thin)", "σ=15 (Short/Wide)"), col=c("blue", "red"), lty=1)










y_170 <- dnorm(x, mean=170, sd=10)
y_180 <- dnorm(x, mean=180, sd=10)

plot(x, y_170, type="l", col="blue", main="Mean Shift: 170cm vs 180cm")
lines(x, y_180, col="darkgreen")
