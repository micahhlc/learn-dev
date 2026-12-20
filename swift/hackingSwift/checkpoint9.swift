
func processArrayInt(arr: [Int]?) -> Int {
  // arr?.randomElement() ?? Int.random(in: 1...100)

  //  Alternative:

  // guard let arr = arr, let random = arr.randomElement() else {
  //   return Int.random(in: 1...100)
  // }

  if let arr = arr, let random = arr.randomElement() {
    return random
  } else {
    return Int.random(in: 1...100)
  }

  

}

print(processArrayInt(arr: []))

print(processArrayInt(arr: [1,2,3,4,5,6,7,8,9,10]))