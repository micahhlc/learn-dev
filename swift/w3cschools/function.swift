// https://www.w3schools.com/swift/swift_functions.asp

// What is `inout` in Swift?
// In Swift, function parameters are constants (`let`) by default, meaning you cannot modify them inside the function body.
// To modify a variable's value inside a function and have those changes persist outside, use the `inout` keyword.
// When passing a variable to an `inout` parameter, prefix it with `&`.

// Example 1: Standard function (Parameters are immutable)
func greet(name: String) {
    // name = "New Name" // ❌ Compile error: 'name' is a 'let' constant
    print("Hello, \(name)!")
}

greet(name: "Alice")

print("---")

// Example 2: Using `inout` to modify a parameter directly
func doubleInPlace(number: inout Int) {
    number *= 2
}

var myNumber = 10
print("Before doubleInPlace: \(myNumber)")
doubleInPlace(number: &myNumber)
print("After doubleInPlace: \(myNumber)")

print("---")

// Example 3: Swapping two values using `inout`
func swapValues(a: inout Int, b: inout Int) {
    let temp = a
    a = b
    b = temp
}

var x = 5
var y = 99
print("Before swap: x = \(x), y = \(y)")
swapValues(a: &x, b: &y)
print("After swap:  x = \(x), y = \(y)")
