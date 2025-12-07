//
//  CategoryModel.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 13/11/2025.
//

import Foundation
import UIKit
import RealmSwift

enum Category: String, CaseIterable, PersistableEnum {
    
    case work = "Work",
         
         study = "Study",
         
         exercise = "Exercise"
    
    var color: UIColor {
        
        switch self {
        case .work:
            return UIColor._work
        case .study:
            return UIColor._study
        case .exercise:
            return UIColor._exercise
        }
        
    }
    
}
