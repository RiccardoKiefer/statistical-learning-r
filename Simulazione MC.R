n = 1000

# valori di x su cui calcolare la densita' 
a = seq(0,10,by=0.01)
lambda = 2

fx_stima = c()
y = rexp(n,lambda)
z = dgamma(a,exp(y),1)

for(i in 1:length(a))
{
     # densita' condizionata
  fzgiveny = dgamma(a[i], exp(y),1)
     # stima di fx nel punto a[i]
  fx_stima[i] = sum(fzgiveny)/n
}
plot(a,fx_stima)
lines(a,fx_stima, col=2)