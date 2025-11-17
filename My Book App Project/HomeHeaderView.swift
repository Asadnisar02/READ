import SwiftUI

struct HomeHeaderView: View {
    let title: String
    let completedCount: Int
    let goalCount: Int

    var body: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 36, weight: .bold, design: .serif))
                    .foregroundStyle(Color.primary)
            }

            Spacer(minLength: 20)

            HStack(spacing: 16) {
                ReadingProgressBadge(completed: completedCount, goal: goalCount)
                ProfileButton()
            }
        }
    }
}

private struct ReadingProgressBadge: View {
    let completed: Int
    let goal: Int

    private var progress: Double {
        guard goal > 0 else { return 0 }
        return min(Double(completed) / Double(goal), 1.0)
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(.systemGray5), lineWidth: 3)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color(red: 0.40, green: 0.70, blue: 0.94), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                .rotationEffect(.degrees(-90))

            Text("\(completed)")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
        }
        .frame(width: 48, height: 48)
        .overlay(alignment: .bottom) {
            Text("\(goal)")
                .font(.caption2)
                .fontWeight(.semibold)
                .foregroundStyle(Color.gray)
                .padding(.bottom, -12)
        }
        .padding(.bottom, 6)
    }
}

private struct ProfileButton: View {
    var body: some View {
        Button(action: {}) {
            Image(systemName: "person.fill")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.primary)
                .frame(width: 44, height: 44)
                .background(
                    Circle()
                        .fill(Color.white)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                )
        }
        .buttonStyle(.plain)
    }
}

#if DEBUG
struct HomeHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        HomeHeaderView(title: "Home", completedCount: 0, goalCount: 5)
            .padding()
            .previewLayout(.sizeThatFits)
            .background(Color(.systemGroupedBackground))
    }
}
#endif

