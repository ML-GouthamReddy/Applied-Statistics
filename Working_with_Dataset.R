library(readr) #Open the package named "readr" and gives access to the functions in it.
library(dplyr)
install.packages("tidyverse")
Scooby<- read_csv("Scooby-Doo Completed.csv") #imports csv data set
View(Scooby) # View the data set imported

spec(Scooby)

data() #all the data sets available to use
data(package = .packages(all.available = TRUE)) # This gives all data sets present in the packages

# Working on mtcars data set
View(mtcars)
?mtcars # The ? gives more description of mtcars
# similarly ? can be used for all other functions to get their description
?mean 
?var
# Both glimpse and str also give a top level view of the data set {but str==> truncates values while dplr doesnt}
#{glimpse is a part of dplyr library while str is a base R function}
glimpse(mtcars) 
str(mtcars)
?str
?glimpse

?filter
filter(mtcars, hp>=120) #All rows/cars  whose Gross horsepower >= 120
mtcars_filtered <- filter(mtcars,  hp>=120)
View(mtcars_filtered)
# Similarly as we did above we can do it for all the colums or variables

# mutate the data set
?mutate
mtcars_updated <- mutate(mtcars, kmpl = 0.425144 * mpg )
glimpse(mtcars_updated)

# A pipe is an operator that allows us to pass the result of one function directly into the next function.
mtcars_Changed <- mtcars %>%  # {Pipe} shortcut: ctrl + shift + M
  mutate(mtcars, kmpl = 0.425144 * mpg )

View(mtcars_Changed)
?group_by
mtcars %>% 
  group_by(gear) %>% #(Group_by ==> Operations will be performed by group)
  summarise(mean(hp),median(cyl))
  summarise(across(c(cyl, disp, hp, wt, qsec), mean))