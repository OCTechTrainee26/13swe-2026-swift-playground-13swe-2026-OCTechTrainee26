// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
import GRDB

@main
struct SwiftPlayground {
    static func main() {
        do {
            let dbQueue = try DatabaseQueue(path: "./cafe.db")
            try dbQueue.write { db in
                try db.create(table: "Purchaser") { t in
                    t.column("PurchaserID", .integer).notNull().primaryKey()
                    t.column("Name", .text)
                    t.column("Count", .integer)
                    t.column("ReservedTable", .text)
                }
                try db.create(table: "Item") { t in
                    t.column("ItemID", .integer).notNull().primaryKey()
                    t.column("Name", .text)
                    t.column("Price", .double)
                }
                try db.create(table: "Order") { t in
                    t.column("OrderID", .integer).notNull().primaryKey()
                    t.column("PurchaserID", .integer).notNull()
                    t.column("Amount", .double)
                }
                try db.create(table: "OrderLine") { t in
                    t.column("OrderID", .integer)
                    t.column("ItemID", .integer)
                    t.column("Quantity", .integer)
                }                  
            }
        } catch {
            print("Database error: \(error)")
        }
        print("DB created")
    }

    func createPurchaserTable() {

    }

struct Purchaser: Codable, FetchableRecord, PersistableRecord {
    let purchaserID: Int64
    var name: String
    var count: Int
    var reservedTable: String 

    enum CodingKeys: String, CodingKey {
        case purchaserID = "PurchaserID"
        case name = "Name"
        case count = "Count"
        case reservedTable = "ReservedTable"
    }
}

struct Item: Codable, FetchableRecord, PersistableRecord {
    let itemID: Int64
    var name: String
    var price: Double
}

struct Order: Codable, FetchableRecord, PersistableRecord {
    let orderID: Int64
    let purchaserID: Int64
    var amount: Double
}

struct OrderLine: Codable, FetchableRecord, PersistableRecord {
    let orderID: Int64
    var itemID: Int64
    var quantity: Int

        enum CodingKeys: String, CodingKey {
        case orderID = "OrderID"
        case itemID = "ItemID"
        case quantity = "PurchaserID"
    }
}

}
