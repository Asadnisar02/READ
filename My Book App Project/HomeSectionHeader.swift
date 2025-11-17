import SwiftUI

struct HomeSectionHeader: View {
    let title: String
    let subtitle: String
    var action: (() -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .center) {
                Text(title)
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(Color.primary)

                Spacer()

                Button(action: { action?() }) {
                    Image(systemName: "chevron.right")
                        .font(.footnote.weight(.bold))
                        .foregroundStyle(Color(.systemGray3))
                        .padding(8)
                        .background(
                            Circle()
                                .fill(Color.white)
                                .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
                        )
                }
                .buttonStyle(.plain)
                .disabled(action == nil)
            }

            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(Color(.systemGray))
        }
    }
}

#if DEBUG
struct HomeSectionHeader_Previews: PreviewProvider {
    static var previews: some View {
        HomeSectionHeader(title: "Free Books", subtitle: "It costs nothing to bag your next great read.", action: {})
            .padding()
            .previewLayout(.sizeThatFits)
    }
}
#endif

