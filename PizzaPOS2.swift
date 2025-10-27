// Pizza POS: Enhanced Collections and Functions Example (Swift 4 Compatible)

// Array: List of available toppings
var availableToppings: [String] = ["Pepperoni", "Cheese", "Mushrooms", "Sausage"]

// Dictionary: Crust types and their extra costs
var crustPrices: [String: Double] = [
    "Thin": 0.0,
    "Thick": 1.50,
    "Stuffed": 2.25
]

// Set: Toppings chosen by the user (to prevent duplicates)
var selectedToppings: Set<String> = ["Pepperoni", "Cheese"]

// Optional: Promo code (might be nil if user does not enter one)
var promoCode: String? = "DISCOUNT10" // or nil if no code

// Function: Calculate total price of the pizza
func calculateTotal(crust: String, toppings: Set<String>, base: Double, crustPrices: [String: Double], promoCode: String?) -> Double {
    // Base price + crust extra cost + topping costs
    let crustCost = crustPrices[crust] ?? 0.0
    let toppingsCost = Double(toppings.count) * 1.25
    var total = base + crustCost + toppingsCost

    // If promo code exists and matches "DISCOUNT10", apply $1 off
    if promoCode != nil && promoCode == "DISCOUNT10" {
        total -= 1.0
    }

    return total
}

// Example usage (simulate a user order)
let crustType = "Thin"
let basePrice = 8.99

let totalPrice = calculateTotal(
    crust: crustType,
    toppings: selectedToppings,
    base: basePrice,
    crustPrices: crustPrices,
    promoCode: promoCode
)

// Display order summary
print("Order: \(crustType) crust with \(Array(selectedToppings).joined(separator: ", "))")

if promoCode != nil {
    print("Promo code applied: \(promoCode!)")
} else {
    print("No promo code applied.")
}

// Rounding manually for Swift 4 compatibility
let roundedPrice = Double(Int(totalPrice * 100)) / 100.0
print("Total Price: $\(roundedPrice)")
