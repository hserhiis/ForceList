//
//  NewTaskModalView.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit





class NewTaskModalView: UIView {
    
    var delegate: NewTaskModalViewDelegate?
    
    @IBOutlet weak var textView: UITextView!
    
    @IBOutlet weak var pickerView: UIPickerView!
    
    @IBOutlet weak var submitButton: UIButton!
    
    @IBOutlet var contentView: UIView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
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
        textView.textColor = UIColor.lightGray
        textView.text = "Add caption..."
        textView.delegate = self
        
        pickerView.delegate = self
        pickerView.dataSource = self
        pickerView.selectRow(1, inComponent: 0, animated: true)
        
        submitButton.layer.cornerRadius = 8
        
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
        let modalData = ModalData(text: textView.text, category: selectedCategory)
        delegate?.didSubmitModal(with: modalData)
    }
    @IBAction func closeTapped(_ sender: Any) {
        delegate?.didCloseModal()
    }
    
}

extension NewTaskModalView: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.textColor == UIColor.lightGray {
            textView.text = ""
            textView.textColor = .black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text == "" {
            textView.text = "Add caption..."
            textView.textColor = .lightGray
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
