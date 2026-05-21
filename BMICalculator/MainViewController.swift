//
//  ViewController.swift
//  BMICalculator
//
//  Created by Tardes on 20/5/26.
//

import UIKit

class MainViewController: UIViewController {

    
    @IBOutlet weak var heightLabel: UILabel!
    @IBOutlet weak var weightLabel: UILabel!
    
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var slider: UISlider!
    
    @IBOutlet weak var result: UILabel!
    @IBOutlet weak var resultDescription: UILabel!
    
    //declaramos los valores de inicio
    var height: Float = 170
    var weight: Float = 70
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        slider.value = Float(height)
        stepper.value = Double(weight)
        
        renderLabels( )
    }

    func renderLabels() {
        heightLabel.text = "\(Int(slider.value)) cm"
        weightLabel.text = "\(Int(stepper.value)) kg"
    }
    @IBAction func actionSlider(_ sender: Any) {
        height = Float(Int(slider.value))
        renderLabels( )
        
    }
    
    @IBAction func actionStepper(_ sender: Any) {
        weight = Float(Int(stepper.value))
        renderLabels( )
    }
    @IBAction func calculateBMI(_ sender: Any) {
        
        let height = Float(self.height)
        let weight = Float(self.weight)
        
        let heightInMeters = height / 100
        let bmi = weight / pow(heightInMeters, 2)
        
        result.text = "Resultado: \(String(format: "%.2f", bmi))"
        
        switch(bmi) {
        case ..<18.5:
            resultDescription.text = "Bajo peso"
            resultDescription.textColor = UIColor.bmiBajoPeso
            result.textColor = UIColor.bmiBajoPeso
        case 18.5..<25:
            resultDescription.text = "Peso normal"
            resultDescription.textColor = UIColor.bmiPesoNormal
            result.textColor = UIColor.bmiPesoNormal
        case 25..<30:
            resultDescription.text = "sobrepeso"
            resultDescription.textColor = UIColor.bmiSobrepeso
            result.textColor = UIColor.bmiSobrepeso
        case 30..<35:
            resultDescription.text = "Obesidad"
            resultDescription.textColor = UIColor.bmiObesidad
            result.textColor = UIColor.bmiObesidad
        default :
            resultDescription.text = "Obesidad morbida"
            resultDescription.textColor = UIColor.bmiObesidadMorbida
            result.textColor = UIColor.bmiObesidadMorbida
            
        }
        
        
    
    }
}

