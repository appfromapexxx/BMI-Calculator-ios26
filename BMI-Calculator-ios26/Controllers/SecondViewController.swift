//
//  SecondViewController.swift
//  BMI-Calculator-ios26
//
//  Created by 程式猿 on 2021/2/25.
//

import UIKit

class SecondViewController: UIViewController {
    
    @IBOutlet private weak var resultBMI: UILabel!
    @IBOutlet private weak var adviceLabel: UILabel!

    var bmi: BMI?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let displayBMI = bmi ?? BMI(value: 0.0, advice: "沒有建議", color: .systemBackground)
        resultBMI.text = displayBMI.valueText
        adviceLabel.text = displayBMI.advice
        view.backgroundColor = displayBMI.color
    }
    
    @IBAction func recalculateButton(_ sender: UIButton) {
        dismiss(animated: true, completion: nil)
    }
    
}
