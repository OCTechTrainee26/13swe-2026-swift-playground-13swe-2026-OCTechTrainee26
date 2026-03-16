// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
import GRDB

struct Student {
    var name: String
    var age: Int

    func summary() {
        print("Name: \(name) and age: \(age)")
    }
}

@main
struct SwiftPlayground {
    static func main() {
        let dbPath = "./library.db"
        guard let dbQueue = try DatabaseQueue(path: dbPath) else {
            fatalError("Could not open database.")
        }
    }
}
