//
//  ViewController.swift
//  Counter
//
//  Created by bot on 26.08.2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var changeButtonMinus: UIButton!
    
    @IBOutlet weak var changeButtonPlus: UIButton!
    @IBOutlet weak var scoreLabel: UILabel!
    
    @IBOutlet weak var changeHistoryTextView: UITextView!
    
    
    @IBOutlet weak var resetScore: UIButton!
    private var counter = 0
    private let dateFormatter: DateFormatter = {
           let formatter = DateFormatter()
           formatter.dateFormat = "dd.MM.yyyy HH:mm:ss"
           return formatter
       }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        updateScoreLabel()
        setupHistoryTextView()
        
    }
    
    private func setupHistoryTextView() {
        changeHistoryTextView.isEditable = false
        changeHistoryTextView.isScrollEnabled = true
        changeHistoryTextView.layer.borderColor = UIColor.lightGray.cgColor
        changeHistoryTextView.layer.borderWidth = 1
        changeHistoryTextView.layer.cornerRadius = 8
      }
    @IBAction func buttonDidTapMinus(_ sender: UIButton) {
        if counter > 0 {
            counter -= 1
            updateScoreLabel()
            addEntryToChangeHistory("значение изменено на -1")
            
        } else {
            addEntryToChangeHistory("попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction func buttonDidTapPlus(_ sender: UIButton) {
        counter += 1
        updateScoreLabel()
        addEntryToChangeHistory("значение изменено на +1")
        
    }
    
    
    @IBAction func buttonResetScore(_ sender: UIButton) {
        counter = 0
        updateScoreLabel()
        addEntryToChangeHistory("значение сброшено")
    }
    private func updateScoreLabel() {
        scoreLabel.text = "Значение счётчика: \(counter)"
        }

    private func addEntryToChangeHistory(_ message: String) {
       let timestamp = dateFormatter.string(from: Date())
       let entry = "[\(timestamp)]: \(message)\n"
        changeHistoryTextView.text += entry
       scrollToBottom()
   }
   
    private func scrollToBottom() {
       let range = NSRange(location: changeHistoryTextView.text.count - 1, length: 1)
        changeHistoryTextView.scrollRangeToVisible(range)
   }
}

