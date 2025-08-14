import Foundation
import SwiftData

@Observable
class NotesViewModel {
    var notes: [Note] = []
    
    func addNote(title: String, content: String, category: String, imageData: Data?, context: ModelContext) {
        let newNote = Note(title: title, content: content, category: category, imageData: imageData)
        context.insert(newNote)
        save(context: context)
    }
    
    func delete(note: Note, context: ModelContext) {
        context.delete(note)
        save(context: context)
    }
    
    func save(context: ModelContext) {
        do {
            try context.save()
        } catch {
            print("Error saving: \(error)")
        }
    }
}