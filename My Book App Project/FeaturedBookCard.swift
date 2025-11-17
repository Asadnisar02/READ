import SwiftUI

struct FeaturedBookCard: View {
    let book: FeaturedBook
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            BookCoverView(book: book)
                .frame(width: 160, height: 230)
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                .shadow(color: Color.black.opacity(0.12), radius: 12, x: 0, y: 8)

            VStack(alignment: .leading, spacing: 4) {
                Text(book.title)
                    .font(.headline)
                    .foregroundStyle(Color.primary)
                    .lineLimit(2)

                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))
                    .lineLimit(1)
            }
            .frame(width: 160, alignment: .leading)
        }
    }
}

private struct BookCoverView: View {
    let book: FeaturedBook

    var body: some View {
        Group {
            if let url = book.coverURL {
                AsyncImage(url: url) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .background(book.accentColor.opacity(0.2))
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        PlaceholderView(book: book)
                    @unknown default:
                        PlaceholderView(book: book)
                    }
                }
            } else {
                PlaceholderView(book: book)
            }
        }
        .clipped()
    }
}

private struct PlaceholderView: View {
    let book: FeaturedBook

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            book.accentColor.opacity(0.95),
                            book.accentColor.opacity(0.75)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            VStack(alignment: .leading, spacing: 12) {
                Text(book.title)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Color.white)
                    .multilineTextAlignment(.leading)

                Text(book.author)
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color.white.opacity(0.8))
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}

#if DEBUG
struct FeaturedBookCard_Previews: PreviewProvider {
    static var previews: some View {
        FeaturedBookCard(
            book: FeaturedBook(
                title: "1984",
                author: "George Orwell",
                coverURLString: "https://images-na.ssl-images-amazon.com/images/I/71kxa1-0mfL.jpg"
            )
        )
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
#endif

