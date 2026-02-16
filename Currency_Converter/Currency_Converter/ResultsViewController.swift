import UIKit

final class ResultsViewController: UIViewController {

    @IBOutlet weak var usdLabel: UILabel!
    @IBOutlet weak var c1Label: UILabel!
    @IBOutlet weak var c2Label: UILabel!
    @IBOutlet weak var c3Label: UILabel!
    @IBOutlet weak var c4Label: UILabel!

    var usdAmount: Int = 0
    var results: [CurrencyType: Double] = [:]

    override func viewDidLoad() {
        super.viewDidLoad()

        usdLabel.text = "Amount in USD: \(usdAmount)"

        // Map each currency to its label
        let map: [CurrencyType: UILabel] = [
            .eur: c1Label,
            .gbp: c2Label,
            .jpy: c3Label,
            .cad: c4Label
        ]


        // Hide all by default, then show selected
        for (currency, label) in map {
            if let value = results[currency] {
                label.isHidden = false
                label.text = "\(currency.name): \(String(format: "%.2f", value))"
            } else {
                label.isHidden = true
            }
        }
    }
}
