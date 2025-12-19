
import SwiftUI

struct NewGroupView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var groupName = ""
    @State private var selectedIcon = "list.bullet"
    
    let icons = ["house", "book", "pencil", "person", "briefcase", "star", "flag", "trash", "cloud", "heart", "arrow.2.circlepath.circle", "flag.fill", "star.fill", "person.fill", "briefcase.fill", "trash.fill", "cloud.fill", "heart.fill", "list.bullet", "bookmark.fill", "graduationcap.fill", "cart.fill" ]
    
    var onSave: (TaskGroup) -> Void
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Group Name") {
                    TextField("Insert New Group Name", text: $groupName)
                        .textContentType(.name)
                        .autocapitalization(.words)
                }
                
                Section("Select Icon") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 40))]) {
                        ForEach(icons, id: \.self) {icon in
                                Image(systemName: icon)
                                //ADD UI Design
                                .frame(width: 40, height: 40)
                                .background(selectedIcon == icon ? Color.cyan: Color.clear)
                                .onTapGesture {
                                    selectedIcon = icon
                                }
                                
                        }
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("New Group Creator")
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction){
                    Button("Save") {
                        let newGroup = TaskGroup( title: groupName, symbolName:  selectedIcon, tasks:[])
                        onSave(newGroup)
                        dismiss()
                        
                    }
                }
            }
        }
    }
}
