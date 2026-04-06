//
//  TaskRow.swift
//  ToDoDemo
//
//  Created by Emirhan Gökçe on 27.07.2025.
//

import SwiftUI

struct TaskRow: View {
    var task: String
    var completed : Bool
    var body: some View {
        HStack{
            Image(systemName: completed ? "checkmark.circle" : "circle")
            Text(task)
        }

    }
}

#Preview {
    TaskRow(task: "Do laundry", completed: false)
}
