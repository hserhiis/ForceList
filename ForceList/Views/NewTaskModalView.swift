//
//  NewTaskModalView.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class NewTaskModalView: UIView {
    
    weak var delegate: NewTaskModalViewDelegate?
    
    @IBOutlet weak var textView: UITextView!
    
    @IBOutlet weak var pickerView: UIPickerView!
    
    @IBOutlet weak var submitButton: RoundedButton!
    
    @IBOutlet var contentView: UIView!
    
    private var task: Task?
    
    init(frame: CGRect, task: Task? = nil) {
        super.init(frame: frame)
        self.task = task
        initSubviews()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initSubviews()
    }
    
    func initSubviews() {
        let nib = UINib(nibName: "NewTaskModalView", bundle: nil)
        nib.instantiate(withOwner: self)
        
        textView.layer.borderWidth = 0.5
        textView.layer.borderColor = UIColor.black.cgColor
        textView.layer.cornerRadius = 8
        
        guard let arial = UIFont(name: "Arial", size: 14) else {
            fatalError("Failed to load 'Arial' font size")
        }
        
        textView.font = UIFontMetrics(forTextStyle: .caption1).scaledFont(for: arial)
        textView.adjustsFontForContentSizeCategory = true
        
        
        textView.delegate = self
        
        pickerView.delegate = self
        pickerView.dataSource = self
        
        if let task = self.task
            
        {
                                                 
            textView.text = task.text
            
            textView.textColor = UIColor.label
            
            if let index = Category.allCases.firstIndex(of: task.category) {
                
                pickerView.selectRow(index, inComponent: 0, animated: false)
                
            }
            
        } else {
            
            textView.textColor = UIColor.placeholderText
            
            textView.text = "Add caption..."
            
            pickerView.selectRow(1, inComponent: 0, animated: true)
            
        }
        
        
        contentView.frame = bounds
        contentView.layer.cornerRadius = 16
        
        addSubview(contentView)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }
    
    
    @IBAction func submitTapped(_ sender: Any) {
        
        let selectedRow = pickerView.selectedRow(inComponent: 0)
        
        let selectedCategory = Category.allCases[selectedRow].rawValue
        
        guard let caption = textView.text, caption.count >= 4 else {return}
        
        if let task = self.task {
            
            let taskToUpdate = Task(id: task.id, text: caption, category: Category(rawValue: selectedCategory) ?? .exercise, date: task.date, isComplete: task.isComplete)
            
            let userInfo: [String: Task] = ["UpdateTask": taskToUpdate]
            
            NotificationCenter.default.post(name: NSNotification.Name("com.serhii.updateTask"), object: nil, userInfo: userInfo)
            
            delegate?.didCloseModal()
            
        } else {
            
            let task = Task(
                
                id: UUID().uuidString,
                
                text: caption,
                
                category: Category(rawValue: selectedCategory) ?? .work,
                
                date: Date(),
                
                isComplete: false
                
            )
            
            let userInfo: [String: Task] = ["Task": task]
            
            NotificationCenter.default.post(name: NSNotification.Name("com.serhii.createTask"), object: nil, userInfo: userInfo)
            
            delegate?.didCloseModal()
            
        }
        
    }
    
    @IBAction func closeTapped(_ sender: Any) {
        
        delegate?.didCloseModal()
        
    }
    
}

extension NewTaskModalView: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.placeholderText {
            textView.text = ""
            textView.textColor = .label
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text == "" {
            textView.text = "Add caption..."
            textView.textColor = .placeholderText
        }
    }
}

extension NewTaskModalView: UIPickerViewDataSource {
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        return Category.allCases.count
    }
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    
}

extension NewTaskModalView: UIPickerViewDelegate {
    
    func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
        
        var pickerLabel: UILabel? = view as? UILabel
        
        if pickerLabel == nil {
            
            pickerLabel = UILabel()
            
            pickerLabel?.font = UIFont.systemFont(ofSize: 16, weight: .bold)
            
            pickerLabel?.textAlignment = .center
            
        }
        
        pickerLabel?.text = Category.allCases[row].rawValue
        
        return pickerLabel!
        
    }
}
