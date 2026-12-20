import Foundation

/// if let guard let
var myVar: Int? = 3

// if let unwrapped = myVar {
//     print("Run if myVar has a value inside")
// }

// guard let unwrapped = myVar else {
//     print("Run if myVar doesn't have a value inside")
//     exit(0)   // use return if in a function
// }


func greetWithGuard(_ name: String?) {
    guard let unwrapped = name else {
        print("You didn't provide a name!")
        return
    }

    print("Hello, \(unwrapped)!")
}


func greetWithIfLet(_ name: String?) {
  if let unwrapped = name {
    print("Hello, \(unwrapped)!")
  } else {
    print("You didn't provide a name!")
  }
}

greetWithGuard("Tim")
greetWithIfLet("David")



/// Nil coalescing
func username(for id: Int) -> String? {
    // if id == 1 {
    //     return "Taylor Swift"
    // } else {
    //     return nil
    // }
    id == 1 ? "Taylor Swift" : id == 2 ? "David" : id == 3 ? "Tim" : nil

}

let user = username(for: 3) ?? "Anonymous"
print(user)

let captains = [
    "Enterprise": "Picard",
    "Voyager": "Janeway",
    "Defiant": "Sisko"
]

let new = captains["Serenity"] ?? "nil"
print(new)


///Optional chaining
let names = ["John", "Paul", "George", "Ringo"]
let firstname = names.first?.uppercased() ?? "There is no name"
let unexistname = names.indices.contains(4) ? names[4].uppercased() : "there is no name"
print("Optional chaining:  \(firstname)")
print("Optional chaining:  \(unexistname)")

