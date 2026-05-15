# Genetic Algorithm

## Overview

Here, I would like to discuss a zeroth-order optimization method called the **genetic algorithm**. The genetic algorithm is named after the natural selection process observed in nature. This process mainly consists of three steps:

- Selection
- Crossover
- Mutation

We will now look at these steps in more detail.

First, **selection** is similar to natural selection. In this process, individuals with better fitness are more likely to survive and be selected for the next generation. Each individual can be selected with a certain probability based on its fitness.

Second, **crossover** can be thought of as reproduction between selected individuals. Information from two parent solutions is combined to create new offspring solutions.

Finally, **mutation** occurs with a certain probability, just as mutations occur in nature. Mutation introduces small random changes to individuals, which helps maintain diversity in the population and prevents the algorithm from getting stuck in a local optimum.

## Simple Example

Let us consider the following problem. We want to maximize

$$
\max_{x \in D} x^2
$$

where

$$
D = \{0, 1, 2, \cdots, 31\}.
$$

Of course, we already know the answer to this problem. Since \(x^2\) becomes larger as \(x\) increases for nonnegative \(x\), the maximum occurs when

$$
x = 31.
$$

Now, let us solve this problem using a **genetic algorithm**.

The first thing we need to decide is the number of individuals allowed to exist in one generation. Let us call this set \(S\), and suppose that the number of individuals in \(S\) is 4.

For the first generation, we randomly choose some individuals from the domain. For example, let

$$
S = \{13, 21, 2, 19\}.
$$

Each element in \(S\) is called an individual, and each individual represents one possible solution to the optimization problem.

Now we have all the necessary elements to start the first process, which is **selection**. As mentioned in the overview, we need some kind of probability distribution to determine which individuals are stronger.

Here, we define the selection probability as

$$
P_i = \frac{S_i^2}{\sum_{i=1}^{4} S_i^2}.
$$

For example, if

$$
S = \{13, 21, 2, 19\},
$$

then the probability of selecting \(13\) is

$$
P_{13} = \frac{13^2}{13^2 + 21^2 + 2^2 + 19^2}.
$$

Similarly, the probabilities for the other individuals are calculated using their fitness values. Since our objective function is

$$
f(x) = x^2,
$$

larger values of \(x^2\) correspond to stronger individuals.

After performing selection based on this probability distribution, we may obtain, for example,

$$
S = \{13, 21, 21, 19\}.
$$

Notice that the individual \(21\) appears twice because it has a relatively high fitness value, while the individual \(2\) disappears because it has a very low fitness value.

Now, we can reproduce offspring using these selected individuals. To do this, we first need to express each individual in binary form. Since the domain is

$$
D = \{0, 1, 2, \cdots, 31\},
$$

we can represent each number using 5 bits, because

$$
31 = 11111_2.
$$

Therefore,

$$
13 = 01101_2,
$$

$$
21 = 10101_2,
$$

$$
19 = 10011_2.
$$

Thus, the selected population can be written as

$$
S = \{01101,\ 10101,\ 10101,\ 10011\}.
$$

**Crossover**

This step can be done as follows. First, we select pairs from the selected individuals. For example, suppose we pair

$$
13 \text{ and } 21,
$$

and

$$
21 \text{ and } 19.
$$

In binary form, these are

$$
13 = 01101, \qquad 21 = 10101,
$$

and

$$
21 = 10101, \qquad 19 = 10011.
$$

To reproduce offspring, we randomly choose a crossover point and exchange the bits after that point.

For example, for the first pair,

$$
0|1101, \qquad 1|0101
$$

becomes

$$
00101, \qquad 11101.
$$

These binary strings correspond to

$$
00101 = 5,
$$

and

$$
11101 = 29.
$$

Similarly, for the second pair,

$$
101|01, \qquad 100|11
$$

becomes

$$
10111, \qquad 10001.
$$

These binary strings correspond to

$$
10111 = 23,
$$

and

$$
10001 = 17.
$$

Therefore, after the crossover step, the new offspring population is

$$
S = \{5, 29, 23, 17\}.
$$

This completes the crossover step.

**Mutation**

Next, we can apply mutation. In this step, we randomly select one or more bits and flip them from \(0\) to \(1\), or from \(1\) to \(0\). For example, suppose we select the individual

$$
00101.
$$

If we flip the first bit, then

$$
00101 \rightarrow 10101.
$$

This changes the individual from

$$
5 \rightarrow 21.
$$

Mutation is useful because it introduces randomness into the population. This helps the algorithm explore new possible solutions and reduces the chance of getting stuck in a local optimum.

After mutation, we repeat the same process again:

1. calculate the fitness values,
2. compute the selection probabilities,
3. select individuals,
4. apply crossover,
5. apply mutation.

By repeating these steps over many generations, stronger individuals are more likely to survive. Eventually, the population is expected to move toward the optimal solution. In this example, the optimal solution is

$$
x = 31.
$$

## Application to the Knapsack Problem

Suppose you wake up and find yourself on an island. You can see another island far away, but the only way to get there is by boat. Since the boat is small, you cannot carry too many items. However, you still want to carry the most useful items for your journey.

You remember that you learned about the genetic algorithm at university, so you decide to apply it to this real-life problem.

The list of items, their weights, and their values is shown below. Here, the value represents how important each item is for surviving the journey across the sea.

| Item | Weight | Value |
|---|---:|---:|
| Fresh water | 6 | 15 |
| Canned food | 8 | 20 |
| First aid kit | 3 | 10 |
| Flashlight | 2 | 6 |
| Knife | 1 | 8 |
| Rope | 4 | 9 |
| Blanket | 5 | 7 |
| Map | 1 | 5 |
| Fishing rod | 7 | 13 |

Now think about the case where you cannot bring everything because the boat is small. Suppose the weight limit is

$$
20.
$$

However, you still want to maximize the total value of the items you bring.

Since we are using a genetic algorithm, we need to represent each possible solution using a binary vector. Because there are 9 items, each solution is represented by a 9-dimensional vector:

$$
x = (x_1, x_2, x_3, \cdots, x_9),
$$

where

$$
x_i =
\begin{cases}
1, & \text{if item } i \text{ is selected},\\
0, & \text{if item } i \text{ is not selected}.
\end{cases}
$$

For example, one possible solution is

$$
x = (1,0,1,0,1,0,0,1,0).
$$

This means we select item 1, item 3, item 5, and item 8, while the other items are not selected.

By representing the solution in this way, we can express the weight condition as

$$
x \cdot \text{weight} \leq 20.
$$

Here, \(x\) is the binary selection vector, and \(\text{weight}\) is the vector containing the weight of each item.

Similarly, the total value can be written as

$$
x \cdot \text{value}.
$$

Therefore, the goal of the knapsack problem is to maximize

$$
x \cdot \text{value}
$$

subject to the constraint

$$
x \cdot \text{weight} \leq 20.
$$

Lets see the code in R programming. We will use library(GA) in R. You can call the function that you want to maximize is fitness function. Here the trick is that if the condition is not met then you wan simply call this function value is zero. 


```r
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
```
This is the result of the genetic algorithm.

The best solution found by the algorithm is

$$
x = (1,1,1,1,1,0,0,0,0).
$$

This means that we select the first five items:

| Item | Weight | Value |
|---|---:|---:|
| Fresh water | 6 | 15 |
| Canned food | 8 | 20 |
| First aid kit | 3 | 10 |
| Flashlight | 2 | 6 |
| Knife | 1 | 8 |

The total weight is

$$
6 + 8 + 3 + 2 + 1 = 20.
$$

This satisfies the weight constraint because

$$
x \cdot \text{weight} = 20 \leq 20.
$$

The total value is

$$
15 + 20 + 10 + 6 + 8 = 59.
$$

Therefore, the genetic algorithm found the solution

$$
x = (1,1,1,1,1,0,0,0,0)
$$

with total weight \(20\) and total value \(59\).

Here, we considered the discrete case, but the genetic algorithm can also be applied to continuous functions. In that case, we still need to define a way to represent the variables, sometimes by mapping them into a binary representation or another encoding method.

In this document, we saw how the genetic algorithm can be applied to the knapsack problem. Zeroth-order optimization methods are especially useful when gradient-based methods are difficult or impossible to use. For example, they can be useful when the objective function is not differentiable, noisy, discrete, or very complicated.

In another document, I will also discuss **simulated annealing**, which is another important zeroth-order optimization method.







