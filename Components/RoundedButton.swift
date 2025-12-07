//
//  RoundedButton.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 07/12/2025.
//

import UIKit

class RoundedButton: UIButton {

    override func awakeFromNib() {
        super.awakeFromNib()
        backgroundColor = .link
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = 8
    }

}
