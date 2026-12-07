para = 3 # parametri
parb = 1.2

# calcoliamo il massimo 
moda = (para-1)/(para+parb-2) # vedi distribuzione beta
m = dbeta(moda,para,parb) #max

## campioni U e Y 
n = 10000   # numero di campioni
Y = runif(n,0,1)
U = runif(n,0,m)
X = Y[U < dbeta(Y,para,parb)]
U_X = U[U < dbeta(Y,para,parb)]
# plot densita'
xseq = seq(0,1,by=0.01)
plot(xseq, dbeta(xseq,para,parb), ylim=c(0,m), type="l", lwd=2,)
points(Y,U, pch=20, cex = 0.1)
points(X,U_X, pch=20, cex = 0.1, col=2)
lines(density(X, from=0, to = 1), col=2, lwd=2)
p_acc = 1/m
