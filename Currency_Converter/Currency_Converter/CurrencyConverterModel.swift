import Foundation

enum CurrencyType: Int, CaseIterable {
    case eur, gbp, jpy, cad

    var name: String {
        switch self {
        case .eur: return "EUR"
        case .gbp: return "GBP"
        case .jpy: return "JPY"
        case .cad: return "CAD"
        }
    }

    var displayName: String {
        switch self {
        case .eur: return "Euro (EUR)"
        case .gbp: return "British Pound (GBP)"
        case .jpy: return "Japanese Yen (JPY)"
        case .cad: return "Canadian Dollar (CAD)"
        }
    }
}

struct CurrencyConverterModel {

    // 1 USD -> X currency (example rates; update if your instructor provided specific ones)
    private let rates: [CurrencyType: Double] = [
        .eur: 0.92,
        .gbp: 0.79,
        .jpy: 150.0,
        .cad: 1.35
    ]

    func convert(usd: Int, to currency: CurrencyType) -> Double {
        (rates[currency] ?? 0) * Double(usd)
    }
}
