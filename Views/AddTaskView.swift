//
//  AddTaskView.swift
//  ToDoDemo
//
//  Created by Emirhan Gökçe on 27.07.2025.
//

import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var realmManager: RealmManager

    @State private var title: String = ""
    //MARK: dismiss ne işe yarıyor
    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack(alignment: .leading, spacing: 20){
            Text("Create new task")
                .font(.title3)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
            
            TextField("Enter your task here", text: $title)
                .textFieldStyle(.roundedBorder)
            
            Button {
                if title != "" {
                    realmManager.addTask(taskTitle: title)
                }
                dismiss()
            } label: {
                Text("Add Task")
                    .padding()
                    .padding(.horizontal)
                    .foregroundStyle(.white)
                    .background(Color(hue: 0.328, saturation: 0.796, brightness: 0.408))
                    .cornerRadius(20)
            }
            
            Spacer()

        }
        
        
        .padding(.top, 40)
        .padding(.horizontal)
        .background(Color(hue: 0.086, saturation: 0.141, brightness: 0.972))
        
    }
}

#Preview {
    AddTaskView()
        .environmentObject(RealmManager())
}
