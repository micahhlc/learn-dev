enum UserError: Error {
    case badID, networkFailed
}

func getUser(id: Int) throws -> String {
    // throw UserError.networkFailed
    throw UserError.badID
}


let user = (try? getUser(id: 23)) ?? "Anonymous"
print(user)


do {
  let user = try getUser(id: 23)
  print("User: \(user)")
} catch UserError.networkFailed {
  print("Network Failed")
} catch UserError.badID {
  print("Bad ID")
} catch {
  print("An unknown error occurred")
}