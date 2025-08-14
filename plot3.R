
load_two_days <- function() {
  fn <- "household_power_consumption.txt"
  x <- read.table(fn, header = TRUE, sep = ";", na.strings = "?",
                  colClasses = c("character","character", rep("numeric", 7)))
  x <- subset(x, Date %in% c("1/2/2007","2/2/2007"))
  x$Datetime <- as.POSIXct(strptime(paste(x$Date, x$Time), "%d/%m/%Y %H:%M:%S"))
  x
}

dat <- load_two_days()
png("plot3.png", width = 480, height = 480)
plot(dat$Datetime, dat$Sub_metering_1, type = "l",
     xlab = "", ylab = "Energy sub metering")
lines(dat$Datetime, dat$Sub_metering_2, col = "red")
lines(dat$Datetime, dat$Sub_metering_3, col = "blue")
legend("topright",
       legend = c("Sub_metering_1","Sub_metering_2","Sub_metering_3"),
       col    = c("black","red","blue"), lty = 1, bty = "n")
dev.off()

