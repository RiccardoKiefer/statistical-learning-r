nsim = 2000
n = 101
matrixSim = matrix(NA, ncol=n, nrow=nsim)

for(i in 1:nsim)
{
  w = rnorm(n,0,2)
  x = cumsum(w)
  matrixSim[i,] = x
} 

par(mfrow=c(1,3))
f1 = function(y)
{
  cor(y,matrixSim[,1,drop=F])
}

# t = 1

AutoCor = apply(matrixSim[,],2,f1)
plot(1:length(AutoCor)-1, AutoCor, ylim = c(0,1), type = 'h', xlim=c(0,15), main='t=1')


# t = 10 

f2 = function(y)
{
  cor(y,matrixSim[,10,drop=F])
}

AutoCor = apply(matrixSim[,-c(1:9)],2,f2)
plot(1:length(AutoCor)-1, AutoCor, ylim = c(0,1), type = 'h', xlim=c(0,15), main='t=10')


# t = 50 

f3 = function(y)
{
  cor(y,matrixSim[,50,drop=F])
}

AutoCor = apply(matrixSim[,-c(1:49)],2,f3)
plot(1:length(AutoCor)-1, AutoCor, ylim = c(0,1), type = 'h', xlim=c(0,15), main='t=50')
