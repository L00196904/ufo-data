# import dataset
ufo_data <- read.csv('ufo.csv')

# View dataframe 
View(ufo_data)

# structure of the dataframe
str(ufo_data)

#first 15 records
head(ufo_data, 15)

#number of rows
nrow(ufo_data)


#convert datetime into proper date format
ufo_data$datetime <- as.Date(ufo_data$datetime, format = "%m/%d/%Y")
View(ufo_data)

#prove datetime is converted into date variable
str(ufo_data)

# display the column names
names(ufo_data)

#update variable names
library(data.table)
setnames(ufo_data, old = c("duration..seconds.", "duration..hours.min.", "date.posted"), 
         new = c("DurationSeconds", "DurationHrsMins", "DatePosted"))
View(ufo_data)
names(ufo_data)

#change date type of date posted column
ufo_data$DatePosted <- as.Date(ufo_data$DatePosted, format = "%m/%d/%Y")
View(ufo_data)
str(ufo_data)


# change latitude into numerical variable
ufo_data$latitude <- as.numeric(ufo_data$latitude)
str(ufo_data)


library(mice)
install.packages("VIM")
library(VIM)

# Number of records with no missing values
sum(complete.cases(ufo_data))

# Number of records in datetime
sum(is.na(ufo_data$datetime))

# Variable with the largest number of missing values
colSums(is.na(ufo_data))
which.max(colSums(is.na(ufo_data)))

# Percentage of complete data
mean(complete.cases(ufo_data)) * 100


# Sort data by shape and then city
ufo_sorted <- ufo_data[order(ufo_data$shape, ufo_data$city), ]
View(ufo_sorted)

# Extract selected columns
sorted_ufo_data <- ufo_sorted[, c("datetime",
                                  "city",
                                  "country",
                                  "shape")]
View(sorted_ufo_data)

# Display first 15 rows
head(sorted_ufo_data, 15)

# Display structure of new data frame
str(sorted_ufo_data)

# Create subset for country = "gb" and shape = "disk"
ufo_gb_disk <- subset(ufo_data,
                      country == "gb" & shape == "disk")

# Display number of records
nrow(ufo_gb_disk)


# Save modified UFO data frame
write.csv(ufo_data,
          "modified_ufo.csv",
          row.names = FALSE)

# Save GB disk subset
write.csv(ufo_gb_disk,
          "ufo_gb.csv",
          row.names = FALSE)

# Save sorted UFO data
write.csv(sorted_ufo_data,
          "sorted_ufo.csv",
          row.names = FALSE)

# Check working directory
getwd()
