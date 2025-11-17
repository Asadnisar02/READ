//
//  Home.swift
//  My Book App Project
//
//  Created by Asad Nisar on 12/11/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 32) {
                    HomeHeaderView(
                        title: "Home",
                        completedCount: viewModel.completedBooksThisWeek,
                        goalCount: viewModel.weeklyGoal
                    )
                    .padding(.top, 16)

                    ForEach(viewModel.sections) { section in
                        HomeSectionView(section: section)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}

#if DEBUG
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
#endif

