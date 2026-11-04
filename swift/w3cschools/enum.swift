// https://www.w3schools.com/swift/swift_enums.asp

// 1. Basic Enum
enum CompassDirection {
    case north, south, east, west
}

func navigate(_ direction: CompassDirection) {
    switch direction {
    case .north: print("Heading North")
    case .east:  print("Heading East")
    default:     print("Heading elsewhere")
    }
}

navigate(.east)


// 2. Enum with Raw Values (Assigning underlying scalar values)
enum HTTPStatus: Int {
    case ok = 200
    case notFound = 404
}

print("Raw value for notFound:", HTTPStatus.notFound.rawValue)

// 3. Enum with Associated Values (Attaching custom data to each case)
enum Result {
    case success(data: String)
    case failure(error: String)
}

let response: Result = .success(data: "User Profile Loaded")

switch response {
case .success(let data):
    print("Success:", data)
case .failure(let error):
    print("Error:", error)
}
