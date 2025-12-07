//
//  File.swift
//  ForceList
//
//  Created by Yevheniia Kolkova on 23/11/2025.
//

import Foundation

protocol TaskTableViewCellDelegate: AnyObject {
    
    func willUpdateTask(with task: Task)
    
    func willCheckTask(with id: String, isComplete: Bool)
    
}
