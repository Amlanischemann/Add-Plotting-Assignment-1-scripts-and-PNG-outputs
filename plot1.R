
load_two_days <- function() {
  fn <- "household_power_consumption.txt"
  x <- read.table(fn, header = TRUE, sep = ";", na.strings = "?",
                  colClasses = c("character","character", rep("numeric", 7)))
  x <- subset(x, Date %in% c("1/2/2007","2/2/2007"))
  x$Datetime <- as.POSIXct(strptime(paste(x$Date, x$Time), "%d/%m/%Y %H:%M:%S"))
  x
}

dat <- load_two_days()
png("plot1.png", width = 480, height = 480)
hist(dat$Global_active_power, col = "red",
     main = "Global Active Power",
     xlab = "Global Active Power (kilowatts)")
dev.off()

