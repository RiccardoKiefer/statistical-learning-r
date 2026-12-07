delta = 3
w = rnorm(100,delta,2)
x = cumsum(w)
par(mfrow=c(1,3))
par("mar"=c(5, 5, 4, 2))
plot(x, type="l", main="sim", cex.main=2, cex.lab=2, cex.axis=2, xlab="Time", ylab="Sim")
lines(x,delta*x, type='l', col='red')
acf(x, main="Acf", cex.main=2, cex.lab=2, cex.axis=2)
pacf(x, main="p-Acf", cex.main=2, cex.lab=2, cex.axis=2)

# differenze prime

plot(diff(x), type="l", main="sim", cex.main=2, cex.lab=2, cex.axis=3, xlab="Time", ylab="Sim")
acf(diff(x), main="Acf", cex.main=2, cex.lab=2, cex.axis=2)
pacf(diff(x), main="p-Acf", cex.main=2, cex.lab=2, cex.axis=2)


