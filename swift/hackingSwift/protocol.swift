protocol Vehicle {
    var name: String { get }    
    func estimateTime(for distance: Int) -> Double
    func travel(distance: Int)    
}

struct Car: Vehicle {
    let name: String
    func estimateTime(for distance: Int) -> Double {
        Double(distance / 50)
    }
    func travel(distance: Int) {
        print("My \(name) is driving \(distance)km.")
    }
    func openSunroof() {
        print("It's a nice day!")
    }
}

struct Bicycle: Vehicle {
    let name: String
    func estimateTime(for distance: Int) -> Double {
        Double(distance / 15)
    }
    func travel(distance: Int) {
        print("My \(name) bike is cycling \(distance)km.")
    }
}

let myCar = Car(name: "Tesla")
myCar.travel(distance: 100)
print(myCar.estimateTime(for: 100))
myCar.openSunroof()



let myBicycle = Bicycle(name: "Panasonic")
myBicycle.travel(distance: 40)
print(myBicycle.estimateTime(for: 40))


func commute(distance: Int, using vehicle: Vehicle) {
    let estimateTime = vehicle.estimateTime(for: distance)
    if estimateTime > 4 {
        print("That's too slow! I'll try a different vehicle.")
    } else {
        print("I'm heading off! arrive in \(estimateTime) hours.")
        vehicle.travel(distance: distance)
    }
}

commute(distance: 100, using: myCar)
commute(distance: 100, using: myBicycle)