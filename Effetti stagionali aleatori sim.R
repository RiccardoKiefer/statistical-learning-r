set.seed(100)
w = rnorm(240+12,0,1)
x = rep(0, 240+12)
x[1:12] = w[1:12]
for(i in 1:240)
{
  x[i+12] = x[i]+w[i+12]
}
x = x[-c(1:12)]
par(mfrow=c(1,3))
par("mar"=c(5, 5, 4, 2))
plot(x, type="l", main="sim", cex.main=3, cex.lab=3, cex.axis=3, xlab="Time", ylab="Sim")
acf(x, main="Acf", cex.main=3, cex.lab=3, cex.axis=3)
pacf(x, main="p-Acf", cex.main=3, cex.lab=3, cex.axis=3)
