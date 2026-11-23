// ============================================
// CLOSURE UNDERSTANDING TEST
// ============================================
// Answer these questions to test your understanding of closures

import Foundation

// ============================================
// TEST 1: Shorthand Arguments
// ============================================
print("=== TEST 1: Shorthand Arguments ===")
let numbers = [3, 1, 4, 1, 5]
let sorted = numbers.sorted { $0 < $1 }
print("Sorted: \(sorted)")
// Question: What is the value of $0 and $1 in the closure?
// Answer: $0 is the first element, $1 is the second element being compared

// ============================================
// TEST 2: Capturing Values - Counter
// ============================================
print("\n=== TEST 2: Capturing Values ===")
func createCounter() -> () -> Int {
  var count = 0
  return {
    count += 1
    return count
  }
}

let counter = createCounter()
print("First call: \(counter())")  // Should print 1
print("Second call: \(counter())") // Should print 2
print("Third call: \(counter())")  // Should print 3
// Question: Why does the counter remember the value between calls?
// Answer: The closure captures the variable 'count' by reference

// ============================================
// TEST 3: Trailing Closures
// ============================================
print("\n=== TEST 3: Trailing Closures ===")
func repeatAction(_ times: Int, _ action: () -> Void) {
  for _ in 0..<times {
    action()
  }
}

repeatAction(3) {
  print("  Action executed")
}
// Question: What is the difference between this and passing the closure as a parameter?
// Answer: Trailing closure syntax is more readable when the closure is the last parameter

// ============================================
// TEST 4: Multiple Captures
// ============================================
print("\n=== TEST 4: Multiple Captures ===")
func createCalculator() -> (Int) -> Int {
  var base = 100
  var multiplier = 2
  return { value in
    base += value
    multiplier += 1
    return base * multiplier
  }
}

let calculator = createCalculator()
print("First: \(calculator(10))")  // (100+10) * 2 = 220
print("Second: \(calculator(20))") // (110+20) * 3 = 390
print("Third: \(calculator(30))")  // (130+30) * 4 = 640
// Question: What variables are being captured and how do they change?

// ============================================
// TEST 5: Closure as Return Type
// ============================================
print("\n=== TEST 5: Closure as Return Type ===")
func createAdder(_ add: Int) -> (Int) -> Int {
  return { number in
    return number + add
  }
}

let add5 = createAdder(5)
let add10 = createAdder(10)
print("Add 5 to 7: \(add5(7))")    // Should be 12
print("Add 10 to 7: \(add10(7))")  // Should be 17
// Question: How does each closure remember its own 'add' value?

// ============================================
// TEST 6: Array Operations with Closures
// ============================================
print("\n=== TEST 6: Array Operations ===")
let fruits = ["apple", "banana", "cherry", "date"]
let filtered = fruits.filter { $0.count > 5 }
let uppercased = filtered.map { $0.uppercased() }
print("Fruits longer than 5 chars: \(uppercased)")
// Question: What closures are being used and what do they do?

// ============================================
// TEST 7: Nested Closures
// ============================================
print("\n=== TEST 7: Nested Closures ===")
func createOuter() -> () -> () -> String {
  var outerValue = "outer"
  return {
    var innerValue = "inner"
    return {
      outerValue += " "
      innerValue += " "
      return outerValue + innerValue
    }
  }
}

let outer = createOuter()
let inner = outer()
print("First: \(inner())")  // "outer inner"
print("Second: \(inner())") // "outer  inner "
// Question: What variables are captured at each level?

// ============================================
// SUMMARY QUESTIONS
// ============================================
print("\n=== SUMMARY QUESTIONS ===")
print("1. What is a closure?")
print("   Answer: A self-contained block of functionality that can be passed and stored")
print("")
print("2. What are shorthand arguments ($0, $1, etc.)?")
print("   Answer: Automatic parameter names in closures")
print("")
print("3. What does it mean to 'capture' a variable?")
print("   Answer: The closure keeps a reference to a variable from its surrounding context")
print("")
print("4. When can you use trailing closure syntax?")
print("   Answer: When the closure is the last parameter of a function")
print("")
print("5. What is the syntax for a closure?")
print("   Answer: { (parameters) -> ReturnType in statements }")

// Run this file with: swift closure_understanding_test.swift