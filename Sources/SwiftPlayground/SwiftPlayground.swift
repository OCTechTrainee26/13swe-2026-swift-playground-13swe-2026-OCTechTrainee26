// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {
        let lunches: [Double] = [6.50, 8.00, 5.75, 9.20, 7.10]

        printEachDaysSpending(lunches: lunches)
        let totalCost: Double = totalCost(prices: lunches)
        
        // After calculating the total lunch cost:

        // If the student is under budget, print:You stayed within budget.
        // If the student is over budget, print:Warning: You overspent this week.

        let budget: Double = 35.00

        // Part 5 — High Spending Day Check (if inside loop)
        // Inside your for loop, add this check:
        // If any lunch costs more than $9.00, print:High spending day detected.

        lunches.enumerated().forEach { index, lunchCost in
            if (lunchCost > 9.0) {
                print("High spending day detected.")
            }
        }

        print (
            "Expensive lunches = ", lunches.filter { number in
                    return number > 5
                }
        )



        // Part 6 — Snack Spending Simulation (while loop)
        // The student also buys snacks.
        // Write a while loop that keeps adding snacks until snack spending reaches at least $10.

        // Rules:

        // Start with snackTotal = 0
        // Each snack costs $2.50
        // After each snack purchase, print the running total
        // Example:
        // Snack total: $2.50
        // Snack total: $5.00
        // Snack total: $7.50
        // Snack total: $10.00

        var snackTotal: Double = 0
        let snackCost: Double = 2.50
        let maxSnackage: Double = 10.00

        while (snackTotal < maxSnackage) {
            snackTotal += snackCost
            print("Snack total: $\(snackTotal)")
        }

        // Part 7 — Final Summary Output

        // At the end, print:

        // Weekly lunch total
        // Weekly snack total
        // Combined total
        // Average daily lunch cost
        // Whether they stayed within budget
        // Example format:

        // Lunch total: $36.55
        // Snack total: $10.00
        // Combined total: $46.55
        // Average lunch cost: $7.31
        // Warning: You overspent this week.

        print("\nTotals:")
        print("Lunch total: $\(totalCost)")
        print("Snack total: $\(snackTotal)")
        print("Combined total: $\(totalCost+snackTotal)")
        print("Average lunch cost: $\(averageCost(prices: lunches))")
        if (totalCost > budget) {
            print("Warning: You overspent this week.")
        } else {
            print("You stayed within budget.")
        }

        // Extension (Optional Challenge)
        // Write this function:
        // func mostExpensiveDay(prices: [Double]) -> Double
        // It should find the most expensive lunch cost.
        // Print:
        // Most expensive lunch: $9.20
        print("Most expensive lunch: $\(mostExpensiveDay(prices: lunches))\n")

        compactMapStuff()
        midnightFilter()
        let sample = "moonlight"
        let testEight = accepts(sample, isValid: { longerThanEight(string: $0 )})
        print("Is more than eight: \(testEight)")
        let testLowercase = accepts(sample, isValid: { isLowercase(string: $0 )})
        print("Is all lowercase: \(testLowercase)")
    }
}

func longerThanEight(string: String) -> Bool {
    return string.count > 8
}

func isLowercase(string: String) -> Bool {
    return string == string.lowercased()
}

// Part 2 — Print Each Day’s Spending (for loop)
// Use a for loop to print the lunch cost for each day.

func printEachDaysSpending(lunches: [Double]) {
    lunches.enumerated().forEach{ index, lunchCost in
        print("Day \(index+1): $\(lunchCost)")
    }
}

// Part 3 — Functions
// Write these functions:

// Total Cost Function

func totalCost(prices: [Double]) -> Double {
    // Reduce starts at 0 and uses the given operator on all elements
    return prices.reduce(0, +)
}

// Budget Check Function

func isOverBudget(total: Double, budget: Double) -> Bool {
    return total > budget
}

// Average Cost Function

func averageCost(prices: [Double]) -> Double {
    // Using reduce again, but also needing to cast to Double
    return Double(prices.reduce(0, +)) / Double(prices.count)
}

func mostExpensiveDay(prices: [Double]) -> Double {
    // Could use return prices.max()! but it's unsafe
    if let maxValue = prices.max() {
        return maxValue
    } else {
        return 0.00
    }
}

func compactMapStuff() {
    let mixed = ["cat", "7", "owl", "15", "dog", "3"]

    let mixedOutput = mixed.compactMap { Int($0) }

    print("Compact Map Output: \(mixedOutput)")
}

func midnightFilter() {
    let sightings = [
        (name: "moth", score: 3),
        (name: "wolf", score: 9),
        (name: "raven", score: 4),
        (name: "mist", score: 7),
        (name: "wisp", score: 2)
    ]

    // Can use hasPrefix instead -> Specific and more performant for strings
    let sightingsStartingWithMOrW = sightings.filter { $0.name.starts(with: "m") || $0.name.starts(with: "w")}
    print("Sightings starting with M or W: \(sightingsStartingWithMOrW)")
    let scores = sightings.map { $0.score }
    let scoreTotals = scores.reduce(0, +)
    print("Score totals: \(scoreTotals)")
    let minScore = scores.min { $0 < $1 } ?? 0
    let maxScore = scores.max { $0 < $1 } ?? 0
    print("Min score: \(minScore)")
    print("Max score: \(maxScore)")
}

func accepts(_ input: String, isValid: (String) -> Bool) -> Bool {
    return isValid(input)
}