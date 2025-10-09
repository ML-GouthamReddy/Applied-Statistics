# Data visualization using ggplot2
library(ggplot2) # library required for data visualization
#aes ==> What variables are going to be communicated in which way

#Plotting histogram
ggplot(mtcars,aes(x=mpg)) +
  geom_histogram() +
  labs(x= "miles per gallon")

#Plotting frequency polygon plot
ggplot(mtcars,aes(x=mpg)) +
  geom_freqpoly() +
  labs(x= "miles per gallon")

ggplot(mtcars,aes(x=wt)) +
  geom_freqpoly() +
  labs(x= "weight(1000 lbs)")

# Histogram + frequency polygon
ggplot(mtcars,aes(x=mpg)) +
  geom_freqpoly() +
  geom_histogram() +
  labs(x= "miles per gallon")

#Plotting with 2 variables
ggplot(mtcars, aes(x=mpg, y = disp))+
  geom_point()+
  labs(x="miles per gallon",y="displacement" )+
  geom_smooth(method='lm')

## Along with class diff.
ggplot(mtcars, aes(x=mpg, y = disp,colour = cyl))+
  geom_point()+
  labs(x="miles per gallon",y="displacement" ) +
  scale_color_gradient(low="blue", high="red")

ggplot(mtcars, aes(x=mpg, y=disp, colour=factor(cyl))) +
  geom_point(size=3) +
  labs(x="Miles per Gallon", y="Displacement", colour="Cylinders") +
  scale_color_brewer(palette="Dark2")

