import SwiftUI

struct HomeSectionView: View {
    let section: HomeSection
    var action: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HomeSectionHeader(title: section.title, subtitle: section.subtitle, action: action)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 18) {
                    ForEach(section.books) { book in
                        FeaturedBookCard(book: book)
                    }
                }
                .padding(.horizontal, 2)
            }
        }
    }
}

#if DEBUG
struct HomeSectionView_Previews: PreviewProvider {
    static var previews: some View {
        HomeSectionView(section: HomeSection.previewData.first!)
            .padding()
            .previewLayout(.sizeThatFits)
            .background(Color(.systemGroupedBackground))
    }
}
#endif

