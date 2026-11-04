// https://www.w3schools.com/swift/swift_optionals.asp

// Syntax:
// var x: String?
// x ?? "default"
// if let v = x { ... }
// guard let v = x else { return }

var nickname: String? = nil
print("Nil coalescing (??):", nickname ?? "(none)")

nickname = "Ace"
print("Nil coalescing when set:", nickname ?? "(none)")

// Optional Binding: if let
if let name = nickname {
    print("If-Let Unwrapped:", name)
}

// Optional Binding: guard let
func greet(_ input: String?) {
    guard let name = input else {
        print("Guard-Let: Missing name")
        return
    }
    print("Guard-Let: Hello, \(name)")
}

greet(nil)
greet("Taylor")