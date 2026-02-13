//
//  TaskManager.swift
//  TaskSort
//
//  Created by Ritesh Prajapati on 13/02/26.
//

import Foundation
import Combine

class TaskManager: ObservableObject {
    @Published var tasks: [Task] = []
    
    private let tasksKey = "SavedTasks"
    
    static let shared = TaskManager()
    
    init() {
        loadTasks()
    }
    
    func addTask(title: String, quadrant: TaskQuadrant) {
        let newTask = Task(title: title, quadrant: quadrant)
        tasks.append(newTask)
        saveTasks()
    }
    
    func toggleTaskCompletion(_ task: Task) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].isCompleted.toggle()
            tasks[index].completedAt = tasks[index].isCompleted ? Date() : nil
            saveTasks()
        }
    }
    
    func editTask(_ task: Task, newTitle: String) {
        if let index = tasks.firstIndex(where: { $0.id == task.id }) {
            tasks[index].title = newTitle
            saveTasks()
        }
    }
    
    func deleteTask(_ task: Task) {
        tasks.removeAll { $0.id == task.id }
        saveTasks()
    }
    
    func deleteTasks(at offsets: IndexSet, from quadrant: TaskQuadrant) {
        let quadrantTasks = getActiveTasks(for: quadrant)
        let tasksToDelete = offsets.map { quadrantTasks[$0] }
        tasks.removeAll { task in
            tasksToDelete.contains(where: { $0.id == task.id })
        }
        saveTasks()
    }
    
    func getActiveTasks(for quadrant: TaskQuadrant) -> [Task] {
        return tasks.filter { $0.quadrant == quadrant && !$0.isCompleted }
            .sorted { $0.createdAt > $1.createdAt }
    }
    
    func getCompletedTasks() -> [Task] {
        return tasks.filter { $0.isCompleted }
            .sorted { ($0.completedAt ?? Date()) > ($1.completedAt ?? Date()) }
    }
    
    func clearCompletedTasks() {
        tasks.removeAll { $0.isCompleted }
        saveTasks()
    }
    
    private func saveTasks() {
        if let encoded = try? JSONEncoder().encode(tasks) {
            UserDefaults.standard.set(encoded, forKey: tasksKey)
        }
    }
    
    private func loadTasks() {
        if let data = UserDefaults.standard.data(forKey: tasksKey),
           let decoded = try? JSONDecoder().decode([Task].self, from: data) {
            tasks = decoded
        }
    }
}
