//
//  ListModel.swift
//  Grocery-App
//
//  Created by students on 17/12/25.
//

import Foundation
import SwiftData

@Model
class Item{
    var title: String
    var isCompleted: Bool
    
    init(title: String, isCompleted: Bool) {
        self.title = title
        self.isCompleted = isCompleted
    }
}
