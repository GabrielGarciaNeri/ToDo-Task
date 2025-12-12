import Foundation

struct TaskItem: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var isCompleted: Bool = false
 
    
}

struct TaskGroup: Identifiable, Hashable {
    let id: UUID
    var title: String
    var symbolName: String
    var tasks: [TaskItem]
}


// MOCK DATA

extension TaskGroup {
    static let sampleData: [TaskGroup] = [
        TaskGroup(id: UUID(), title: "Groceries", symbolName: "storefront.circle.fill", tasks: [
            TaskItem(title: "Buy eggs"),
            TaskItem(title: "Buy milk"),
            TaskItem(title: "Buy cheese")
        ]),
        TaskGroup(id: UUID(), title: "Exercise", symbolName: "dumbbell.fill", tasks: [
            TaskItem(title: "Run 5km", isCompleted: true),
            TaskItem(title: "Do 30 minutes of yoga")
        ])
    ]
}
