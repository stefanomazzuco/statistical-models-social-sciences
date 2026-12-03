## ===========================================================================
## analysis/21-ess-data/02-descrittive.R
## Reliability of the attitude score, education gradient, region sizes.
## Figure output/figures/ess_descriptive.pdf
## ===========================================================================

ess <- readRDS("data/processed/ess_attitudes_clean.rds")
d <- ess$d

## Cronbach's alpha of the three items (complete cases)
X <- na.omit(d[, c("imbgeco", "imueclt", "imwbcnt")])
alpha <- 3/2 * (1 - sum(apply(X, 2, var)) / var(rowSums(X)))
round(alpha, 3)                         # 0.878: one dimension

summary(d$att)
round(cor(X), 2)

## respondents per region: median 87, 13 regions below 20, Melilla 1
nj <- table(d$reg)
summary(as.numeric(nj))
sort(nj)[1:10]

## mean attitude by years of education (point size ~ number of respondents)
pdf("output/figures/ess_descriptive.pdf", width = 9, height = 4)
par(mfrow = c(1, 2), mar = c(4, 4, 1, 1))
m.edu <- tapply(d$att, d$eduyrs, mean)
n.edu <- tapply(d$att, d$eduyrs, length)
plot(as.numeric(names(m.edu)), m.edu, pch = 19, cex = sqrt(n.edu) / 20,
     xlab = "Years of education", ylab = "Mean attitude (0-10)")
abline(lm(att ~ eduyrs, data = d), col = "red", lty = 2)
hist(log10(as.numeric(nj)), breaks = 30, col = "grey80", border = "white",
     xlab = "Respondents per region", main = "", xaxt = "n")
axis(1, at = 0:3, labels = c(1, 10, 100, 1000))
dev.off()
