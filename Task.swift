//
//  Task.swift
//  ToDoDemo
//
//  Created by Emirhan Gökçe on 27.07.2025.
//

import Foundation
import RealmSwift

class Task: Object, ObjectKeyIdentifiable{
    @Persisted(primaryKey: true) var id: ObjectId
    @Persisted var title = ""
    @Persisted var completed = false
}
