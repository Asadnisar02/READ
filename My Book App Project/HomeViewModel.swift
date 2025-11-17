import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published private(set) var sections: [HomeSection] = []
    @Published private(set) var completedBooksThisWeek: Int = 0
    @Published private(set) var weeklyGoal: Int = 5

    init() {
        loadInitialContent()
    }

    private func loadInitialContent() {
        sections = HomeSection.previewData
    }
}

