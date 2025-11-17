import SwiftUI

struct SearchResultRow: View {
    let result: SearchResult

    var body: some View {
        HStack(spacing: 16) {
            cover
                .frame(width: 64, height: 96)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 4)

            VStack(alignment: .leading, spacing: 6) {
                Text(result.title)
                    .font(.headline)
                    .foregroundStyle(Color.primary)
                    .lineLimit(2)

                Text(result.author)
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))

                if let year = result.firstPublishYear {
                    Label("First published in \(year)", systemImage: "calendar")
                        .font(.caption)
                        .foregroundStyle(Color(.systemGray2))
                }
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(Color(.systemGray3))
        }
        .padding(.vertical, 8)
    }

    private var cover: some View {
        Group {
            if let url = result.coverURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        placeholder
                    @unknown default:
                        placeholder
                    }
                }
            } else {
                placeholder
            }
        }
        .background(Color(.systemGray6))
    }

    private var placeholder: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(Color(.systemGray5))

            Image(systemName: "book")
                .font(.title2)
                .foregroundStyle(Color.white.opacity(0.7))
        }
    }
}

#Preview {
    SearchResultRow(
        result: SearchResult(
            id: "OL1M",
            title: "The Art of Focus",
            author: "Cal Newport",
            coverID: nil,
            firstPublishYear: 2016
        )
    )
    .padding()
    .previewLayout(.sizeThatFits)
}
