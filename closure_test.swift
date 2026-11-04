// Closure Test - Test Your Understanding
// Answer the questions below and run the code to verify

import Foundation

// ============================================
// QUESTION 1: Closure Expressions
// ============================================
// What does this code output?
let numbers = [5, 2, 8, 1, 9]
let sorted = numbers.sorted { $0 > $1 }
let doubled = sorted.map { $0 * 2 }
print("Q1 Result: \(doubled)")
// Your answer: [18, 16, 10, 4, 2] (descending order, then doubled)

// ============================================
// QUESTION 2: Capturing Values
// ============================================
// What does this code output?
func createMultiplier(_ multiplier: Int) -> (Int) -> Int {
  return { number in
    return number * multiplier
  }
}

let triple = createMultiplier(3)
let quadruple = createMultiplier(4)
print("Q2 Result: \(triple(5)), \(quadruple(5))")
// Your answer: 15, 20 (5*3=15, 5*4=20)

// ============================================
// QUESTION 3: Trailing Closures
// ============================================
// What does this code output?
func executeAction(_ times: Int, _ action: () -> Void) {
  for _ in 0..<times {
    action()
  }
}

executeAction(2) {
  print("Hello")
}
// Your answer: Hello (printed twice)

// ============================================
// QUESTION 4: Multiple Captures
// ============================================
// What does this code output?
func createCounter() -> (Int) -> Int {
  var count = 0
  var offset = 10
  return { value in
    count += value
    return count + offset
  }
}

let counter = createCounter()
print("Q4 Result: \(counter(1)), \(counter(2)), \(counter(3))")
// Your answer: 11, 15, 20 (count accumulates: 1, 3, 6, then +10)

// ============================================
// QUESTION 5: Closure with Multiple Parameters
// ============================================
// What does this code output?
let values = ["a", "b", "c"]
let result = values.enumerated().map { index, value in
  return "\(index):\(value)"
}
print("Q5 Result: \(result)")
// Your answer: ["0:a", "1:b", "2:c"]

// ============================================
// Run the code to verify your answers!
// ============================================