# To print --> "print()" 
print("First R Code")
print(5)
print(7 + 6)
a = 20 
print(a + 4)
b <- "Hello"
print(b*5) 
# Output: Error in b * 5 : non-numeric argument to binary operator
# Like in python we cannot use this multiplication operator to print,
# the same variable{storing string} n times.


#Various types of Assignment operators:
x<- 10
y = 11
z <<- 24
12 -> x1
15 ->> y1

print(x)
print(y)
print(z)
print(x1)
print(y1)

# To print all variables at once
# 1
cat(x,y,z,x1,y1) 
# 2 
A=paste("x:",x,"y:",y, "z:",z,"x1:",x1,"y1:",y1)
print(A)
# 3 
print(sprintf("x: %d, y:%d , z: %d , x1 :%d, y1: %d",x,y,z,x1,y1))


# Assigning vector of values to a variable
vec <- c(2,3,4,5)
print(vec) 
vec2 <- c(2,3,4,5,"Hello")
print(vec2)

# To check variables Data type and space occupied
class(A)
class(vec)
class(vec2) # ==> Return High level data type

typeof(vec)
typeof(vec2) # ==> Return actual detailed datatype

str(vec) 
str(vec2) # ==> Structure of variable + type description

object.size(x) # Has some meta data info which takes up space
object.size(vec)
object.size(vec2)