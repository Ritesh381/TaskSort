//
//  Task.swift
//  TaskSort
//
//  Created by Ritesh Prajapati on 13/02/26.
//

import Foundation

enum TaskQuadrant: String, Codable, CaseIterable {
    case highPriorityUrgent = "High Priority, Urgent"
    case lowPriorityUrgent = "Low Priority, Urgent"
    case highPriorityNotUrgent = "High Priority, Not Urgent"
    case lowPriorityNotUrgent = "Low Priority, Not Urgent"
    
    var color: String {
        switch self {
        case .highPriorityUrgent: return "yellow"
        case .lowPriorityUrgent: return "purple"
        case .highPriorityNotUrgent: return "cyan"
        case .lowPriorityNotUrgent: return "pink"
        }
    }
    
    var shortName: String {
        switch self {
        case .highPriorityUrgent: return "Do First"
        case .lowPriorityUrgent: return "Delegate"
        case .highPriorityNotUrgent: return "Schedule"
        case .lowPriorityNotUrgent: return "Eliminate"
        }
    }
}

struct Task: Identifiable, Codable, Equatable {
    var id: UUID
    var title: String
    var quadrant: TaskQuadrant
    var isCompleted: Bool
    var createdAt: Date
    var completedAt: Date?
    
    init(id: UUID = UUID(), title: String, quadrant: TaskQuadrant, isCompleted: Bool = false, createdAt: Date = Date(), completedAt: Date? = nil) {
        self.id = id
        self.title = title
        self.quadrant = quadrant
        self.isCompleted = isCompleted
        self.createdAt = createdAt
        self.completedAt = completedAt
    }
}
