# Swift Closures - Complete Guide

## What is a Closure?

A **closure** is a self-contained block of functionality that can be:
- Passed around like a variable
- Stored in constants or variables
- Executed later
- Captures values from its surrounding context

## Syntax

```swift
{ (parameters) -> ReturnType in statements }
```

### Shorthand Arguments
- `$0`, `$1`, `$2`... automatically represent parameters
- Type inference handles types automatically

## Key Concepts

### 1. Closure Expressions

Inline functions that can be passed to methods:

```swift
let numbers = [3, 1, 2]
let sorted = numbers.sorted { $0 < $1 }
let doubled = sorted.map { $0 * 2 }
```

### 2. Capturing Values

Closures can capture and remember variables from their surrounding context:

```swift
func createCounter() -> () -> Int {
  var count = 0
  return {
    count += 1
    return count
  }
}

let counter = createCounter()
print(counter()) // 1
print(counter()) // 2 (remembers the value!)
```

### 3. Trailing Closures

When the last parameter is a closure, you can write it after the parentheses:

```swift
func repeatAction(_ times: Int, _ action: () -> Void) {
  for _ in 0..<times { action() }
}

repeatAction(3) {
  print("Hello")
}
```

## Common Patterns

### Array Operations with Closures

```swift
let numbers = [1, 2, 3, 4, 5]
let filtered = numbers.filter { $0 > 2 }        // [3, 4, 5]
let doubled = numbers.map { $0 * 2 }            // [2, 4, 6, 8, 10]
let sum = numbers.reduce(0, +)                  // 15
```

### Function Factories

```swift
func createAdder(_ add: Int) -> (Int) -> Int {
  return { number in
    return number + add
  }
}

let add5 = createAdder(5)
print(add5(10)) // 15
```

### Multiple Captures

```swift
func createCalculator() -> (Int) -> Int {
  var base = 100
  var multiplier = 2
  return { value in
    base += value
    multiplier += 1
    return base * multiplier
  }
}
```

## Quiz Results

| Question | Answer | Concept Tested |
|----------|--------|----------------|
| Q1 | [18, 14, 8, 4, 2] | Shorthand args, sorting, mapping |
| Q2 | Hello World!, Hi Swift! | Capturing parameters |
| Q3 | 5, 15, 18 | Accumulating state |
| Q4 | SWIFT, PROGRAMMING | Filter, map, join |
| Q5 | 20, 40, 60 | Multiple captures |
| Q6 | 1, 2, 1, 3 | Separate closures |
| Q7 | 55 | Prefix, map, reduce |

## Key Takeaways

1. **Closures are first-class citizens** - They can be passed around like any other value
2. **Shorthand args** - Use `$0`, `$1` for cleaner code
3. **Capturing** - Closures remember variables from their context
4. **Trailing closures** - More readable when closure is the last parameter
5. **Type inference** - Swift figures out types automatically

## Files Created

- `closure.swift` - Original documentation
- `closure_test.swift` - Basic closure examples
- `closure_understanding_test.swift` - Comprehensive closure tests
- `closure_quiz.swift` - Quiz to test your understanding
- `CLOSURE_SUMMARY.md` - This summary document

## Run the Code

```bash
swift closure_test.swift
swift closure_understanding_test.swift
swift closure_quiz.swift
```