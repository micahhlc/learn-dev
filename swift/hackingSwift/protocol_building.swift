import Foundation

protocol Building {
  var name: String { get }
  var cost: Int { get }
  var estateAgent: String { get }
  var rooms: Int { get }
  func saleSummary() -> String
}

struct House: Building {
  var name: String
  var cost: Int
  var estateAgent: String
  var rooms: Int
  func saleSummary() -> String {
    return "This house has \(rooms) rooms and cost \(cost.formatted(.currency(code: "JPY"))) through Estate Agent \(estateAgent)"
  }
}

struct Office: Building {
  var name: String
  var cost: Int
  var estateAgent: String
  var rooms: Int

  func saleSummary() -> String {
    return "This office has \(rooms) rooms and cost \(cost.formatted(.currency(code: "JPY"))) through Estate Agent \(estateAgent)"
  }
}

let myHouse = House(name: "My House", cost: 200_000_000, estateAgent: "John", rooms: 4)
let myOffice = Office(name: "My Office", cost: 100_000_000, estateAgent: "Doe", rooms: 10)
let miyazakiHouse = House(name: "Miyazaki House", cost: 75_000_000, estateAgent: "Hayao", rooms: 10)
let futakoOffice = Office(name: "Futako Office", cost: 1_000_000_000, estateAgent: "Micah", rooms: 100)

let buildings: [Building] = [myHouse, myOffice, miyazakiHouse, futakoOffice]
for building in buildings {
  print(building.saleSummary())
}