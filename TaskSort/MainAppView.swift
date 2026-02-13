//
//  MainAppView.swift
//  TaskSort
//
//  Created by Ritesh Prajapati on 13/02/26.
//

import SwiftUI

struct MainAppView: View {
    @StateObject private var taskManager = TaskManager.shared
    @State private var selectedTab = 0
    @State private var showingAddTask = false
    @State private var selectedQuadrant: TaskQuadrant = .highPriorityUrgent
    
    var body: some View {
        NavigationSplitView {
            // Sidebar
            List(selection: $selectedTab) {
                Section("Quadrants") {
                    ForEach(Array(TaskQuadrant.allCases.enumerated()), id: \.offset) { index, quadrant in
                        Label {
                            HStack {
                                Text(quadrant.shortName)
                                Spacer()
                                Text("\(taskManager.getActiveTasks(for: quadrant).count)")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        } icon: {
                            Circle()
                                .fill(quadrantColor(quadrant))
                                .frame(width: 12, height: 12)
                        }
                        .tag(index)
                    }
                }
                
                Section {
                    Label {
                        HStack {
                            Text("Completed")
                            Spacer()
                            Text("\(taskManager.getCompletedTasks().count)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    } icon: {
                        Image(systemName: "checkmark.circle")
                    }
                    .tag(4)
                }
            }
            .navigationTitle("TaskSort")
        } detail: {
            // Detail view
            if selectedTab < 4 {
                let quadrant = TaskQuadrant.allCases[selectedTab]
                QuadrantDetailView(quadrant: quadrant)
            } else {
                CompletedTasksView()
            }
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskSheet(quadrant: selectedQuadrant)
        }
    }
    
    func quadrantColor(_ quadrant: TaskQuadrant) -> Color {
        switch quadrant {
        case .highPriorityUrgent:
            return Color(red: 1.0, green: 0.9, blue: 0.4)
        case .lowPriorityUrgent:
            return Color(red: 0.7, green: 0.6, blue: 0.95)
        case .highPriorityNotUrgent:
            return Color(red: 0.5, green: 0.9, blue: 0.9)
        case .lowPriorityNotUrgent:
            return Color(red: 1.0, green: 0.7, blue: 0.8)
        }
    }
}

struct QuadrantDetailView: View {
    @StateObject private var taskManager = TaskManager.shared
    @State private var showingAddTask = false
    let quadrant: TaskQuadrant
    
    var tasks: [Task] {
        taskManager.getActiveTasks(for: quadrant)
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(quadrant.shortName)
                            .font(.title)
                            .fontWeight(.bold)
                        Text(quadrant.rawValue)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                    
                    Button(action: {
                        showingAddTask = true
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.red)
                            .padding(18)
                    }
                    .buttonStyle(.plain)
                    .help("Add Task")
                }
                .padding()
                .background(quadrantColor(quadrant).opacity(0.3))
            }
            
            Divider()
            
            // Task list
            if tasks.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "tray")
                        .font(.system(size: 48))
                        .foregroundColor(.secondary)
                    Text("No tasks in this quadrant")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    Text("Add tasks to get started")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(tasks) { task in
                        DetailedTaskRow(task: task)
                    }
                    .onDelete { indexSet in
                        taskManager.deleteTasks(at: indexSet, from: quadrant)
                    }
                }
            }
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskSheet(quadrant: quadrant)
        }
    }
    
    func quadrantColor(_ quadrant: TaskQuadrant) -> Color {
        switch quadrant {
        case .highPriorityUrgent:
            return Color(red: 1.0, green: 0.9, blue: 0.4)
        case .lowPriorityUrgent:
            return Color(red: 0.7, green: 0.6, blue: 0.95)
        case .highPriorityNotUrgent:
            return Color(red: 0.5, green: 0.9, blue: 0.9)
        case .lowPriorityNotUrgent:
            return Color(red: 1.0, green: 0.7, blue: 0.8)
        }
    }
}

struct DetailedTaskRow: View {
    @StateObject private var taskManager = TaskManager.shared
    @State private var showingEditTask = false
    let task: Task
    
    var body: some View {
        HStack(spacing: 12) {
            Button(action: {
                taskManager.toggleTaskCompletion(task)
            }) {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title3)
                    .foregroundColor(task.isCompleted ? .green : .gray)
            }
            .buttonStyle(.plain)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.body)
                    .strikethrough(task.isCompleted)
                    .foregroundColor(task.isCompleted ? .secondary : .primary)
                
                Text(task.createdAt, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Button(action: {
                showingEditTask = true
            }) {
                Image(systemName: "pencil")
                    .foregroundColor(.blue)
            }
            .buttonStyle(.plain)
            .help("Edit Task")
            
            Button(action: {
                taskManager.deleteTask(task)
            }) {
                Image(systemName: "trash")
                    .foregroundColor(.red)
            }
            .buttonStyle(.plain)
            .help("Delete Task")
        }
        .padding(.vertical, 4)
        .sheet(isPresented: $showingEditTask) {
            EditTaskSheet(task: task)
        }
    }
}

struct CompletedTasksView: View {
    @StateObject private var taskManager = TaskManager.shared
    
    var completedTasks: [Task] {
        taskManager.getCompletedTasks()
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Completed Tasks")
                        .font(.title)
                        .fontWeight(.bold)
                    Text("\(completedTasks.count) task\(completedTasks.count == 1 ? "" : "s") completed")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                Spacer()
                if !completedTasks.isEmpty {
                    Button(action: {
                        taskManager.clearCompletedTasks()
                    }) {
                        Label("Clear All", systemImage: "trash")
                    }
                }
            }
            .padding()
            .background(Color.green.opacity(0.1))
            
            Divider()
            
            if completedTasks.isEmpty {
                VStack(spacing: 16) {
                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 48))
                        .foregroundColor(.secondary)
                    Text("No completed tasks")
                        .font(.title3)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    ForEach(completedTasks) { task in
                        CompletedTaskRow(task: task)
                    }
                }
            }
        }
    }
}

struct CompletedTaskRow: View {
    @StateObject private var taskManager = TaskManager.shared
    let task: Task
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "checkmark.circle.fill")
                .font(.title3)
                .foregroundColor(.green)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.body)
                    .strikethrough()
                    .foregroundColor(.secondary)
                
                HStack {
                    Text(task.quadrant.shortName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Text("•")
                        .foregroundColor(.secondary)
                    
                    if let completedAt = task.completedAt {
                        Text("Completed \(completedAt, style: .date)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            Spacer()
            
            HStack(spacing: 8) {
                Button(action: {
                    taskManager.toggleTaskCompletion(task)
                }) {
                    Image(systemName: "arrow.uturn.backward")
                        .foregroundColor(.blue)
                }
                .buttonStyle(.plain)
                .help("Restore Task")
                
                Button(action: {
                    taskManager.deleteTask(task)
                }) {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
                .buttonStyle(.plain)
                .help("Delete Task")
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    MainAppView()
}
