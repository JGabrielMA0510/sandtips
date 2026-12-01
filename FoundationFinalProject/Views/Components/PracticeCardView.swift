import SwiftUI

struct PracticeCardView: View {
    let practice: NotionPractice

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Group {
                if let url = practice.image {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .success(let image):
                            image.resizable().scaledToFill()
                        default:
                            Color.white.opacity(100)
                        }
                    }
                } else {
                    Image(systemName: "book.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.white.opacity(100))
                }
            }
            .frame(height: 140)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            Text(practice.name)
                .font(.headline)
                .foregroundStyle(.primary)
                .lineLimit(2)
                .multilineTextAlignment(.leading)

            Text(practice.descricao)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(Color.yellow.opacity(100))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
