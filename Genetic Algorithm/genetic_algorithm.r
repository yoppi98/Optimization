library(GA)
item <- c(
  "Fresh water",
  "Canned food",
  "First aid kit",
  "Flashlight",
  "Knife",
  "Rope",
  "Blanket",
  "Map",
  "Fishing rod"
)

weight <- c(6, 8, 3, 2, 1, 4, 5, 1, 7)

value <- c(15, 20, 10, 6, 8, 9, 7, 5, 13)
# Here Define the condition. 
max_weight <- 20

x <- c(1, 0, 1, 0, 1, 0, 0, 1, 0)

weight <- c(6, 8, 3, 2, 1, 4, 5, 1, 7)

# Create the function here that we want to optimize
fitness = function(x){
  total_weight = sum(x*weight)
  total_value = sum(x*value)
  
  if(total_weight > max_weight){
    return(0)
  }
  else
  {
    return(total_value)
  }
}

GA <- ga(type='binary', fitness =fitness, nBits = length(item), maxiter = 300, popSize = 50)

summary(GA)

sum(GA@solution*weight)
