import SwiftUI

struct NoteRowView: View {
    var note: Note
    
    var body: some View {
        HStack {
            if let data = note.imageData, let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 50, height: 50)
                    .clipped()
            }
            VStack(alignment: .leading) {
                Text(note.title).font(.headline)
                Text(note.category).font(.subheadline).foregroundColor(.secondary)
            }
            Spacer()
            Text(note.date, style: .date).font(.caption)
        }
    }
}