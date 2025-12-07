//
//  TaskTableViewCell.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class TaskTableViewCell: UITableViewCell {
    
    static let identifier = "TaskTableViewCell"
    
    private weak var delegate: TaskTableViewCellDelegate?
    
    @IBOutlet weak var tripView: UIView!
    
    @IBOutlet weak var viewCategory: UIView!
    
    @IBOutlet weak var viewMain: UIView!
        
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var categoryLabel: UILabel!
    
    @IBOutlet weak var dateLabel: UILabel!
    
    @IBOutlet weak var ckeckedImageView: UIImageView!
    
    private var task: Task!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        viewCategory.layer.cornerRadius = viewCategory.frame.height / 2
        viewMain.layer.cornerRadius = 8
        viewMain.clipsToBounds = true
        
    }
    
    func configure(with task: Task, delegate: TaskTableViewCellDelegate) {
        
        self.task = task
        
        self.delegate = delegate
        
        tripView.backgroundColor = task.category.color
        
        viewCategory.backgroundColor = task.category.color.withAlphaComponent(0.2)
        
        categoryLabel.textColor = task.category.color
        
        titleLabel.text = task.text
        
        categoryLabel.text = task.category.rawValue
        
        dateLabel.text = "\(task.date)"
        
        ckeckedImageView.image = task.isComplete ?
            UIImage(systemName: "checkmark.circle.fill") :
            UIImage(systemName: "circle")
        
        selectionStyle = .none
        
        let checkTap = UITapGestureRecognizer(target: self, action: #selector(toggleCheck))
        ckeckedImageView.addGestureRecognizer(checkTap)
        ckeckedImageView.isUserInteractionEnabled = true
        
    }
    
    @objc func toggleCheck() {
        
        task.isComplete.toggle()
        
        delegate?.willCheckTask(with: task.id, isComplete: task.isComplete)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func editTapped(_ sender: UIButton) {
        delegate?.willUpdateTask(with: task!)
    }
}
