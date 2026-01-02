//
//  CalculatorBrain.swift
//  BMI-Calculator-ios26
//
//  Created by 程式猿 on 2021/2/25.
//

import UIKit

struct CalculatorBrain {
    func calculateBMI(weight: Float, height: Float) -> BMI? {
        guard weight > 0, height > 0 else {
            return nil
        }

        let bmiValue = weight / (height * height)
        let advice: String
        let color: UIColor

        switch bmiValue {
        case ..<18.5:
            advice = "吃多一點！！"
            color = .systemGreen
        case ..<24.9:
            advice = "你穠纖合度"
            color = .systemTeal
        default:
            advice = "你這個小胖子"
            color = .systemOrange
        }

        return BMI(value: bmiValue, advice: advice, color: color)
    }
}
