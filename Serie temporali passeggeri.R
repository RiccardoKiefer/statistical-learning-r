library(datasets)
plot(AirPassengers, cex=1.5, ylab="Passengers")

# decomposizione della serie temporale nelle sue componenti 
ts.stl <- stl(log(AirPassengers), "periodic")
plot(ts.stl)

acf(AirPassengers)
reminder = stl(AirPassengers, "periodic")$time.series[,3]
acf(reminder)

