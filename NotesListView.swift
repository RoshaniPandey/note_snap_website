import SwiftUI
import SwiftData

struct NotesListView: View {
    @Query var notes: [Note]
    @State private var searchText = ""
    @State private var showAddNote = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(filteredNotes) { note in
                    NoteRowView(note: note)
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        if let context = try? ModelContext.current {
                            context.delete(filteredNotes[index])
                            try? context.save()
                        }
                    }
                }
            }
            .navigationTitle("NoteSnap")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showAddNote.toggle() }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .searchable(text: $searchText)
            .sheet(isPresented: $showAddNote) {
                AddEditNoteView()
            }
        }
    }
    
    var filteredNotes: [Note] {
        if searchText.isEmpty {
            return notes
        } else {
            return notes.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
        }
    }
}