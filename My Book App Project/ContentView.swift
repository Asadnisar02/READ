//
//  ContentView.swift
//  My Book App Project
//
//  Created by Asad Nisar on 12/11/25.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            LibraryView()
                .tabItem {
                    Image(systemName: "books.vertical.fill")
                    Text("Library")
                }

            BookStoreView()
                .tabItem {
                    Image(systemName: "book.fill")
                    Text("Book Store")
                }

            AudiobooksView()
                .tabItem {
                    Image(systemName: "headphones")
                    Text("Audiobooks")
                }

            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Search")
                }
        }
    }
}


