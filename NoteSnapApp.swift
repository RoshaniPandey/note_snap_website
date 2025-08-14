import SwiftUI
import SwiftData

@main
struct NoteSnapApp: App {
    var body: some Scene {
        WindowGroup {
            NotesListView()
                .modelContainer(for: Note.self)
        }
    }
}