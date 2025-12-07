//
//  TaskTableViewCell.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import UIKit

class TaskTableViewCell: UITableViewCell {
    
    static let identifier = "TaskTableViewCell"

    @IBOutlet weak var viewCategory: UIView!
    
    @IBOutlet weak var viewMain: UIView!
        
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var categoryLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        viewCategory.layer.cornerRadius = viewCategory.frame.height / 2
        viewMain.layer.cornerRadius = 8
        viewMain.clipsToBounds = true
    }
    
    func configure(with task: ModalData) {
        titleLabel.text = task.text
        categoryLabel.text = task.text
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
