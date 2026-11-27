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
        VStack(alignment: .leading, spacing: 20) {
            HStack() {
                Spacer()
                Image(systemName: symbolName)
                    .font(.system(size: 30))
                    .foregroundStyle(.black)
                    .frame(width: 60, height: 60)
                    .background(Color(red: 251/255, green: 178/255, blue: 69/255))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            
            Text(category.name)
                .font(.headline)
                .padding(0)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.leading)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, minHeight: 140)
        .padding(12)
        .background(Color(red: 251/255, green: 178/255, blue: 69/255))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

