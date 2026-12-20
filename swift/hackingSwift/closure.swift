let driving = { (place: String) -> String in 
    return "I'm going to \(place)"
}

// let driving = {
//   print("I'm driving")
// }

func travel(place: String, action: (String) -> String) {
  print("Let's start")
  print(action(place))
  print("Let's end")  
}

// travel(place: "hk", action: driving)


// Full form
travel(place: "tokyo", action: { (place: String) -> String in
    return "im flying to \(place)"
})

// Trailing closure + inferred types + implicit return (what you wrote)
travel(place: "tokyo") { place in
    "im flying to \(place)"
}

// Shorthand argument name (no `place in` needed)
travel(place: "tokyo") {
    "im flying to \($0)"
}

func describe(_ place: String, _ time: Int, action: (String, Int) -> String) {
  print(action(place, time))
}

describe("tokyo", 10) { place, time in
  "im flying to \(place) in \(time) hours"
}

describe("New York", 14) { 
  "see you in \($0) in \($1) hours" 
}
