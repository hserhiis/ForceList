//
//  TaskManager.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 17/11/2025.
//

import UIKit
import RealmSwift

struct Task {
    
    let id: String
    
    let text: String
    
    let category: Category
    
    let date: Date
    
    var isComplete: Bool
    
}

class LocalTask: Object {
    @Persisted(primaryKey: true) var _id: String
    @Persisted var text = ""
    @Persisted var category = Category.study
    @Persisted var createdDate = Date()
    @Persisted var isComplete = false
}
