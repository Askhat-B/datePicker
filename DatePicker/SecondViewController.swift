//
//  SecondViewController.swift
//  DatePicker
//
//  Created by Askhat on 05.12.2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    
    @IBOutlet weak var startDateLabel: UILabel!
    
    
    @IBOutlet weak var endDateLabel: UILabel!
    
    
    @IBOutlet weak var timerLabel: UILabel!
    
    
    var startDate = Date()
    var endDate = Date()
    
    var time = 0
    var totalTime = 0
    var timer = Timer()
    var savedTime = 0
    var isTimerRunning = false
    
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        totalTime = Int(endDate.timeIntervalSince(startDate))
        
        startDateLabel.text = dateString(date: startDate)
        endDateLabel.text = dateString(date: endDate)
        timerLabel.text = dateString(date: startDate)
        
        savedTime = time

    }
    
    @objc func countTime()
    {
        
        if time > totalTime
        {
            timer.invalidate()
            isTimerRunning = false
            return
        }
        
        let currentDate = startDate.addingTimeInterval(TimeInterval(time))
        timerLabel.text = dateString(date: currentDate)
                

        time += 3600
    }
        
        
        @IBAction func startTimer(_ sender: Any) {
            
        if isTimerRunning
            {
                return
            }
        timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(countTime), userInfo: nil, repeats: true)
                    
        isTimerRunning = true
            
        }
        
        
        @IBAction func stopTimer(_ sender: Any)
        {
            timer.invalidate()
            isTimerRunning = false
        }
        
        @IBAction func restartTimer(_ sender: Any)
        {
            timer.invalidate()
            isTimerRunning = false
            time = savedTime
            timerLabel.text = dateString(date: startDate)
        }
        
    
    
        func dateString(date: Date) -> String
        {
            let formatter = DateFormatter()
            formatter.locale = Locale(identifier: "en_US")
            formatter.dateFormat = "dd MMMM yyyy, EEE HH:mm"
            
            return formatter.string(from: date)
        }
        
    
}
