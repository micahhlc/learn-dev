// ============================================
// CLOSURE QUIZ - Test Your Understanding
// ============================================
// Try to answer each question before running the code

import Foundation

// ============================================
// QUIZ QUESTION 1
// ============================================
print("=== QUESTION 1 ===")
print("What will this code output?")
let numbers = [4, 2, 7, 1, 9]
let result1 = numbers.sorted { $0 > $1 }.map { $0 * 2 }
print("Code: let result = numbers.sorted { $0 > $1 }.map { $0 * 2 }")
print("Your answer: __________")
print("Actual: \(result1)")
print("")

// ============================================
// QUIZ QUESTION 2
// ============================================
print("=== QUESTION 2 ===")
print("What will this code output?")
func createGreeting(_ prefix: String) -> (String) -> String {
  return { name in
    return "\(prefix) \(name)!"
  }
}
let greet1 = createGreeting("Hello")
let greet2 = createGreeting("Hi")
print("Code: greet1('World'), greet2('Swift')")
print("Your answer: __________")
print("Actual: \(greet1("World")), \(greet2("Swift"))")
print("")

// ============================================
// QUIZ QUESTION 3
// ============================================
print("=== QUESTION 3 ===")
print("What will this code output?")
func createAccumulator() -> (Int) -> Int {
  var total = 0
  return { value in
    total += value
    return total
  }
}
let accumulator = createAccumulator()
print("Code: accumulator(5), accumulator(10), accumulator(3)")
print("Your answer: __________")
print("Actual: \(accumulator(5)), \(accumulator(10)), \(accumulator(3))")
print("")

// ============================================
// QUIZ QUESTION 4
// ============================================
print("=== QUESTION 4 ===")
print("What will this code output?")
let words = ["swift", "programming", "is", "fun"]
let result4 = words.filter { $0.count > 4 }.map { $0.uppercased() }.joined(separator: ", ")
print("Code: words.filter { $0.count > 4 }.map { $0.uppercased() }.joined(separator: ', ')")
print("Your answer: __________")
print("Actual: \(result4)")
print("")

// ============================================
// QUIZ QUESTION 5
// ============================================
print("=== QUESTION 5 ===")
print("What will this code output?")
func createMultiplier(_ factor: Int) -> (Int) -> Int {
  var timesUsed = 0
  return { number in
    timesUsed += 1
    return number * factor * timesUsed
  }
}
let multiplier = createMultiplier(2)
print("Code: multiplier(10), multiplier(10), multiplier(10)")
print("Your answer: __________")
print("Actual: \(multiplier(10)), \(multiplier(10)), \(multiplier(10))")
print("")

// ============================================
// QUIZ QUESTION 6
// ============================================
print("=== QUESTION 6 ===")
print("What will this code output?")
func createCounter() -> () -> Int {
  var count = 0
  return {
    count += 1
    return count
  }
}
let counter1 = createCounter()
let counter2 = createCounter()
print("Code: counter1(), counter1(), counter2(), counter1()")
print("Your answer: __________")
print("Actual: \(counter1()), \(counter1()), \(counter2()), \(counter1())")
print("")

// ============================================
// QUIZ QUESTION 7
// ============================================
print("=== QUESTION 7 ===")
print("What will this code output?")
let values = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
let result7 = values.prefix(5).map { $0 * $0 }.reduce(0, +)
print("Code: values.prefix(5).map { $0 * $0 }.reduce(0, +)")
print("Your answer: __________")
print("Actual: \(result7)")
print("")

// ============================================
// ANSWER KEY
// ============================================
print("=== ANSWER KEY ===")
print("Q1: [18, 14, 8, 4, 2] (descending order, then doubled)")
print("Q2: Hello World, Hi Swift")
print("Q3: 5, 15, 18 (total accumulates: 5, 15, 18)")
print("Q4: PROGRAMMING, FUN (words > 4 chars, uppercased)")
print("Q5: 20, 60, 120 (factor*number*timesUsed: 2*10*1, 2*10*2, 2*10*3)")
print("Q6: 1, 2, 1, 3 (counter1 and counter2 are separate closures)")
print("Q7: 55 (1+4+9+16+25 = 55)")