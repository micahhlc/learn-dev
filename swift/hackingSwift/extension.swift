import Foundation

var quote = "          Hello, world!          "
let trimmed = quote.trimmingCharacters(in: .whitespacesAndNewlines) 
print(quote)
print(trimmed)


extension String {
  func trimmed() -> String {
    self.trimmingCharacters(in: .whitespacesAndNewlines)  
  }
  mutating func trim() {
    self = self.trimmed()
  }
  var lines: [String] {
    self.components(separatedBy: .newlines)
  }
}

print("this is from extension: \(quote.trimmed())")
print("original: \(quote)")
quote.trim()
print("after: \(quote)")

let multiLine = """
Hello\nworld
sdfasdfsadf
safd
sadf
sdfaasdfasdf
asdf
dsaf
asdf
"""
print(multiLine.lines)