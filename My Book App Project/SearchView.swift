//
//  SearchView.swift
//  My Book App Project
//
//  Created by Asad Nisar on 12/11/25.
//


import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    @FocusState private var isSearchFieldFocused: Bool

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    searchBar
                    suggestionSection
                    resultsSection
                }
                .padding(20)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Search")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var searchBar: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(Color(.systemGray))

                TextField("Find books, authors, or topics", text: $viewModel.query)
                    .focused($isSearchFieldFocused)
                    .textInputAutocapitalization(.words)
                    .disableAutocorrection(true)
                    .submitLabel(.search)
                    .onSubmit { viewModel.submitSearch() }

                if !viewModel.query.isEmpty {
                    Button {
                        viewModel.query = ""
                        viewModel.submitSearch()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(Color(.systemGray3))
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 4)
            )

            Button {
                viewModel.submitSearch()
                isSearchFieldFocused = false
            } label: {
                Text("Search")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .foregroundStyle(Color.white)
                    .background(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .fill(Color.accentColor)
                    )
            }
            .buttonStyle(.plain)
        }
    }

    private var suggestionSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Trending searches")
                .font(.title3.weight(.semibold))
                .foregroundStyle(Color.primary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(viewModel.trendingTopics, id: \.self) { topic in
                        SearchSuggestionChip(title: topic) {
                            viewModel.selectTopic(topic)
                            isSearchFieldFocused = false
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder
    private var resultsSection: some View {
        switch viewModel.state {
        case .idle:
            VStack(alignment: .leading, spacing: 12) {
                Text("Discover new reads")
                    .font(.title2.weight(.bold))
                Text("Try a trending topic or search for your favorite author to get started.")
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))
            }
            .padding(.top, 20)
        case .loading:
            HStack {
                ProgressView()
                Text("Searching the library…")
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))
            }
            .frame(maxWidth: .infinity)
        case .results(let results):
            LazyVStack(alignment: .leading, spacing: 0) {
                ForEach(results) { result in
                    SearchResultRow(result: result)
                    Divider()
                }
            }
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.white)
                    .shadow(color: Color.black.opacity(0.05), radius: 12, x: 0, y: 6)
            )
        case .empty:
            VStack(alignment: .leading, spacing: 10) {
                Text("Nothing found")
                    .font(.title3.weight(.semibold))
                Text("Try a different title, author, or keyword.")
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))
            }
            .padding(.vertical, 40)
        case .error(let message):
            VStack(alignment: .leading, spacing: 10) {
                Text("Oops!")
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Color.red)
                Text(message)
                    .font(.subheadline)
                    .foregroundStyle(Color(.systemGray))
            }
            .padding(.vertical, 40)
        }
    }
}

#Preview {
    SearchView()
}
