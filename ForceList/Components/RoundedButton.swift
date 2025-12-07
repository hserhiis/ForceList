//
//  RoundedButton.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 07/12/2025.
//

import UIKit

@IBDesignable
class RoundedButton: UIButton {
    
    @IBInspectable
    var shadowColor: UIColor = .link {
        didSet {
            layer.shadowColor = shadowColor.cgColor
        }
    }
    
    @IBInspectable
    var background: UIColor = .orange {
        didSet {
            layer.backgroundColor = background.cgColor
        }
    }
    
    @IBInspectable
    var cornerRadius: CGFloat = 5 {
        didSet {
            layer.cornerRadius = cornerRadius
        }
    }
    
    override func prepareForInterfaceBuilder() {
        titleLabel?.font = .style(.buttonTitle)
        backgroundColor = background
        layer.shadowColor = shadowColor.cgColor
        layer.shadowRadius = 2
        layer.masksToBounds = false
        layer.shadowOpacity = 0.7
    }
    
    override func didMoveToSuperview() {
        super.didMoveToSuperview()
        layer.shadowOffset = CGSize(width: 2, height: 2)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = cornerRadius
    }

}
