//
//  ViewController.swift
//  BMI-Calculator-ios26
//
//  Created by 程式猿 on 2021/2/25.
//

import UIKit

class ViewController: UIViewController {
    
    private var calculatorBrain = CalculatorBrain()
    private var currentBMI: BMI?
    
    @IBOutlet private weak var heightLabel: UILabel!
    @IBOutlet private weak var weightLabel: UILabel!
    @IBOutlet private weak var heightSlider: UISlider!
    @IBOutlet private weak var weightSlider: UISlider!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        syncUIFromSliders()
    }
    
    @IBAction func heightSliderChanged(_ sender: UISlider) {
        updateHeightLabel(for: sender.value)
    }
    
    @IBAction func weightSliderChanged(_ sender: UISlider) {
        updateWeightLabel(for: sender.value)
    }
    
    @IBAction func calculatePressed(_ sender: UIButton) {
        let height = heightSlider.value
        let weight = weightSlider.value

        guard let bmi = calculatorBrain.calculateBMI(weight: weight, height: height) else {
            presentValidationAlert()
            return
        }

        currentBMI = bmi
        performSegue(withIdentifier: "goToResult", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "goToResult",
              let dtVC = segue.destination as? SecondViewController,
              let bmi = currentBMI else {
            return
        }

        dtVC.bmi = bmi
    }

    private func syncUIFromSliders() {
        updateHeightLabel(for: heightSlider.value)
        updateWeightLabel(for: weightSlider.value)
    }

    private func updateHeightLabel(for value: Float) {
        heightLabel.text = String(format: "%.2f m", value)
    }

    private func updateWeightLabel(for value: Float) {
        weightLabel.text = String(format: "%.0f kg", value)
    }

    private func presentValidationAlert() {
        let alert = UIAlertController(
            title: "無法計算",
            message: "請確認身高與體重都大於 0。",
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "好", style: .default))
        present(alert, animated: true)
    }
}
