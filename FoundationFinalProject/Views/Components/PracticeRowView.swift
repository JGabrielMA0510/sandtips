import SwiftUI

struct PracticeRowView: View {
    let practice: NotionPractice

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: practice.image) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Image(systemName: "photo")
                        .foregroundStyle(.secondary)
                case .empty:
                    ProgressView()
                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 56, height: 56)
            .background(Color.secondary.opacity(0.1))
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(practice.name)
                    .font(.headline)
                    .lineLimit(1)

                Text(practice.descricao)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer(minLength: 0)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    // Pré-visualização sem rede: usa um NotionPractice decodificado de um JSON mínimo.
    let json = """
    {
      "id": "00000000-0000-0000-0000-000000000001",
      "properties": {
        "Título": { "title": [{ "plain_text": "Exemplo de practice" }] },
        "Descrição": { "rich_text": [{ "plain_text": "Descrição vinda do database." }] }
      }
    }
    """
    let practice = try! JSONDecoder().decode(NotionPractice.self, from: Data(json.utf8))
    return List { PracticeRowView(practice: practice) }
}
