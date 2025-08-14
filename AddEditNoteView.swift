import SwiftUI
import SwiftData

struct AddEditNoteView: View {
    @Environment(\..dismiss) var dismiss
    @Environment(\.modelContext) var context
    
    @State private var title = ""
    @State private var content = ""
    @State private var category = ""
    @State private var image: UIImage?
    @State private var showImagePicker = false
    
    var body: some View {
        NavigationView {
            Form {
                TextField("Title", text: $title)
                TextField("Category", text: $category)
                TextEditor(text: $content)
                    .frame(height: 200)
                
                if let img = image {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 150)
                }
                
                Button("Attach Image") {
                    showImagePicker.toggle()
                }
            }
            .navigationTitle("New Note")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let imageData = image?.jpegData(compressionQuality: 0.8)
                        let newNote = Note(title: title, content: content, category: category, imageData: imageData)
                        context.insert(newNote)
                        try? context.save()
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePicker(image: $image)
            }
        }
    }
}