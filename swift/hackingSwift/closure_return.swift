func travel() -> (String) -> Void {
  var counter = 1

  return { destination in
    print("I'm going to \(destination) - this is trip number \(counter)")
    counter += 1
  }
}

let tripTo = travel()

tripTo("London")
tripTo("Hong Kong")



/* JavaScript version

function travel() {
  let counter = 1;
  return (destination) => {
    console.log(`I'm going to ${destination} - this is trip number ${counter}`);
    counter += 1;
  };
}

const goTo = travel();
goTo("London");     // trip number 1
goTo("Hong Kong");  // trip number 2

*/