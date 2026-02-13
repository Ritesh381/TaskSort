//
//  MenuBarView.swift
//  TaskSort
//
//  Created by Ritesh Prajapati on 13/02/26.
//

import SwiftUI

struct MenuBarView: View {
    @StateObject private var taskManager = TaskManager.shared
    @State private var showingAddTask = false
    @State private var selectedQuadrant: TaskQuadrant = .highPriorityUrgent
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Image(systemName: "checklist")
                    .font(.title2)
                    .foregroundColor(.white)
                Text("TaskSort")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Spacer()
                Button(action: {
                    if let appDelegate = NSApp.delegate as? AppDelegate {
                        appDelegate.openMainWindow()
                    }
                }) {
                    Image(systemName: "rectangle.expand.vertical")
                        .foregroundColor(.gray)
                }
                .buttonStyle(.plain)
                .help("Open Main App")
                
                Button(action: {
                    NSApplication.shared.terminate(nil)
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
                .buttonStyle(.plain)
                .help("Quit")
            }
            .padding()
            .background(Color(NSColor.windowBackgroundColor))
            
            Divider()
            
            // Quadrants
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(TaskQuadrant.allCases, id: \.self) { quadrant in
                        QuadrantSection(
                            quadrant: quadrant,
                            tasks: taskManager.getActiveTasks(for: quadrant),
                            onAddTask: {
                                selectedQuadrant = quadrant
                                showingAddTask = true
                            },
                            onToggleTask: { task in
                                taskManager.toggleTaskCompletion(task)
                            }
                        )
                    }
                }
                .padding()
            }
        }
        .frame(width: 400, height: 500)
        .sheet(isPresented: $showingAddTask) {
            AddTaskSheet(quadrant: selectedQuadrant)
        }
    }
}

struct QuadrantSection: View {
    let quadrant: TaskQuadrant
    let tasks: [Task]
    let onAddTask: () -> Void
    let onToggleTask: (Task) -> Void
    
    var backgroundColor: Color {
        switch quadrant {
        case .highPriorityUrgent:
            return Color(red: 1.0, green: 0.95, blue: 0.6) // Yellow
        case .lowPriorityUrgent:
            return Color(red: 0.85, green: 0.8, blue: 1.0) // Purple
        case .highPriorityNotUrgent:
            return Color(red: 0.7, green: 0.95, blue: 0.95) // Cyan
        case .lowPriorityNotUrgent:
            return Color(red: 1.0, green: 0.85, blue: 0.9) // Pink
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(quadrant.shortName)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.black)
                    Text(quadrant.rawValue)
                        .font(.caption)
                        .foregroundColor(.black)
                        .opacity(0.7)
                }
                Spacer()
                Text("\(tasks.count)")
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.black)
                    .opacity(0.6)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.black.opacity(0.1))
                    .cornerRadius(12)
                
                Button(action: onAddTask) {
                    Image(systemName: "plus.circle.fill")
                        .foregroundColor(.black)
                        .opacity(0.7)
                }
                .buttonStyle(.plain)
                .help("Add Task")
            }
            
            // Tasks
            if tasks.isEmpty {
                Text("No tasks yet")
                    .font(.caption)
                    .foregroundColor(.black)
                    .opacity(0.5)
                    .italic()
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 8)
            } else {
                VStack(spacing: 6) {
                    ForEach(tasks) { task in
                        TaskRow(task: task, onToggle: {
                            onToggleTask(task)
                        })
                    }
                }
            }
        }
        .padding()
        .background(backgroundColor)
        .cornerRadius(12)
    }
}

struct TaskRow: View {
    @State private var showingEditTask = false
    let task: Task
    let onToggle: () -> Void
    
    var body: some View {
        HStack(spacing: 10) {
            Button(action: onToggle) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundColor(task.isCompleted ? .green : .gray)
            }
            .buttonStyle(.plain)
            
            Text(task.title)
                .font(.body)
                .strikethrough(task.isCompleted)
                .foregroundColor(.black)
                .opacity(task.isCompleted ? 0.5 : 1.0)
            
            Spacer()
            
            Button(action: {
                showingEditTask = true
            }) {
                Image(systemName: "pencil.circle.fill")
                    .foregroundColor(.blue)
                    .opacity(0.7)
            }
            .buttonStyle(.plain)
            .help("Edit Task")
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 8)
        .background(Color.white.opacity(0.7))
        .cornerRadius(8)
        .sheet(isPresented: $showingEditTask) {
            EditTaskSheet(task: task)
        }
    }
}

struct AddTaskSheet: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var taskManager = TaskManager.shared
    let quadrant: TaskQuadrant
    
    @State private var taskTitle = ""
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Add Task")
                .font(.title2)
                .fontWeight(.bold)
            
            Text(quadrant.rawValue)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            TextField("Task title", text: $taskTitle)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    addTask()
                }
            
            HStack {
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.escape)
                
                Spacer()
                
                Button("Add") {
                    addTask()
                }
                .keyboardShortcut(.return)
                .disabled(taskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding()
        .frame(width: 300)
    }
    
    private func addTask() {
        let title = taskTitle.trimmingCharacters(in: .whitespaces)
        guard !title.isEmpty else { return }
        
        taskManager.addTask(title: title, quadrant: quadrant)
        dismiss()
    }
}

struct EditTaskSheet: View {
    @Environment(\.dismiss) var dismiss
    @StateObject private var taskManager = TaskManager.shared
    let task: Task
    
    @State private var taskTitle: String
    
    init(task: Task) {
        self.task = task
        _taskTitle = State(initialValue: task.title)
    }
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Edit Task")
                .font(.title2)
                .fontWeight(.bold)
            
            Text(task.quadrant.rawValue)
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            TextField("Task title", text: $taskTitle)
                .textFieldStyle(.roundedBorder)
                .onSubmit {
                    saveTask()
                }
            
            HStack {
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.escape)
                
                Spacer()
                
                Button("Save") {
                    saveTask()
                }
                .keyboardShortcut(.return)
                .disabled(taskTitle.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding()
        .frame(width: 300)
    }
    
    private func saveTask() {
        let title = taskTitle.trimmingCharacters(in: .whitespaces)
        guard !title.isEmpty else { return }
        
        taskManager.editTask(task, newTitle: title)
        dismiss()
    }
}
