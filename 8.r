data(airquality)

str(airquality)

colnames(airquality) <- c("Ozone", "Solar_R", "Wind",
                          "Temp", "Month", "Day")

print(airquality)

hist(airquality$Ozone,
     main = "Basic Histogram",
     xlab = "Ozone")

hist(airquality$Ozone,
     col = "skyblue",
     main = "Histogram of Ozone",
     xlab = "Ozone Concentration",
     ylab = "Frequency")

hist(na.omit(airquality$Solar_R),
     col = "lightgreen",
     main = "Histogram without Axes",
     xlab = "",
     ylab = "",
     axes = FALSE,
     xaxt = "n",
     yaxt = "n",
     border = "black")

mtext("Solar Radiation", side = 1, line = 3)
mtext("Frequency", side = 2, line = 3)

hist(na.omit(airquality$Wind),
     col = "salmon",
     main = "Histogram with Axis Limits",
     xlab = "Wind Speed",
     ylab = "Frequency",
     xlim = c(0, 20))

x <- na.omit(airquality$Temp)

hist(x,
     col = "lightcoral",
     border = "black",
     main = "Temperature with Density Curve",
     xlab = "Temperature",
     ylab = "Density",
     probability = TRUE)

lines(density(x), col = "blue", lwd = 2)
