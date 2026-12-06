//
//  ViewController.swift
//  DatePicker
//
//  Created by Askhat on 05.12.2026.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var firstPicker: UIDatePicker!
    
    
    @IBOutlet weak var secondPicker: UIDatePicker!
    

    override func viewDidLoad() {
        super.viewDidLoad()
        
        firstPicker.locale = Locale(identifier: "en_GB")
        secondPicker.locale = Locale(identifier: "en_GB")

                
        var calendar = Calendar(identifier: .gregorian)
        calendar.firstWeekday = 2
        firstPicker.calendar = calendar
        secondPicker.calendar = calendar

        firstPicker.setDate(Date(), animated: false)
        secondPicker.setDate(Date(), animated: false)
        
        firstPicker.contentHorizontalAlignment = .center
        secondPicker.contentHorizontalAlignment = .center

        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?)
    {
        if segue.identifier == "SecondVC",
           
           let vc = segue.destination as? SecondViewController
        {
            vc.startDate = firstPicker.date
            vc.endDate = secondPicker.date
        }
        
    }
}

