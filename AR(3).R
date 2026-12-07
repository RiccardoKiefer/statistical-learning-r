x = c()
alpha1 = 0.7
alpha2 = -0.5
alpha3 = 0.3
sigma2 = 1.5
x[1] = 0
x[2] = 1
x[3] = 2 
for(i in 4:500)
{
  x[i] = rnorm(1,alpha1*x[i-1] + alpha2*x[i-2] + alpha3*x[i-3], sigma2^2)
}

x = x[-c(1,400)] #tolgo prima ed ultima osservazione 
par(mfrow=c(1,3))
par("mar"=c(5,5,4,2))
plot(x, type="l", main="sim", cex.main=3, cex.lab=3, cex.axis=3, xlab="Time", ylab = "Sim")
acf(x, main = "Acf", cex.main=3, cex.lab=3, cex.axis=3)
pacf(x, main="p-Acf", cex.main=3, cex.lab=3, cex.axis=3)
