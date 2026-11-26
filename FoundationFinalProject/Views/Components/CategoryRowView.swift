import SwiftUI

struct CategoryRowView: View {
    let category: NotionCategory

    private var symbolName: String {
        switch category.name.lowercased() {
        case "conceito": return "lightbulb"
        case "desenvolver": return "hammer"
        case "design": return "paintbrush"
        default: return "book.fill"
        }
    }

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: symbolName)
                .font(.system(size: 30))
                .foregroundStyle(.primary)
                .frame(width: 60, height: 60)
                .background(Color.yellow.opacity(0.45))
                .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(category.name)
                .font(.headline)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, minHeight: 140)
        .padding(12)
        .background(Color.yellow.opacity(0.25))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
