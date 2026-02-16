import UIKit

final class InputViewController: UIViewController, UITextFieldDelegate {

    @IBOutlet weak var usdTextField: UITextField!
    @IBOutlet weak var currency1Switch: UISwitch!
    @IBOutlet weak var currency2Switch: UISwitch!
    @IBOutlet weak var currency3Switch: UISwitch!
    @IBOutlet weak var currency4Switch: UISwitch!
    @IBOutlet weak var errorLabel: UILabel!

    private let model = CurrencyConverterModel()

    override func viewDidLoad() {
        super.viewDidLoad()

        errorLabel.isHidden = true

        usdTextField.keyboardType = .numberPad
        usdTextField.delegate = self
    }

    // Hard-enforce digits only (even if they paste text)
    func textField(_ textField: UITextField,
                   shouldChangeCharactersIn range: NSRange,
                   replacementString string: String) -> Bool {
        if string.isEmpty { return true } // allow backspace
        return string.allSatisfy { $0.isNumber }
    }

    @IBAction func convertTapped(_ sender: UIButton) {
        errorLabel.isHidden = true
        view.endEditing(true)

        // 1) Validate integer USD
        guard let text = usdTextField.text, !text.isEmpty, let usd = Int(text) else {
            showError("Enter a whole number.")
            return
        }

        // 2) Collect selected currencies
        var selected: [CurrencyType] = []
        if currency1Switch.isOn { selected.append(.eur) }
        if currency2Switch.isOn { selected.append(.gbp) }
        if currency3Switch.isOn { selected.append(.jpy) }
        if currency4Switch.isOn { selected.append(.cad) }

        guard !selected.isEmpty else {
            showError("Select at least one currency.")
            return
        }

        // 3) Build conversion results
        var results: [CurrencyType: Double] = [:]
        for c in selected {
            results[c] = model.convert(usd: usd, to: c)
        }

        // 4) Go to results screen
        performSegue(withIdentifier: "showResults", sender: (usd, results))
    }

    private func showError(_ message: String) {
        errorLabel.text = message
        errorLabel.isHidden = false
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "showResults",
              let vc = segue.destination as? ResultsViewController,
              let payload = sender as? (Int, [CurrencyType: Double]) else { return }

        vc.usdAmount = payload.0
        vc.results = payload.1
    }
}
