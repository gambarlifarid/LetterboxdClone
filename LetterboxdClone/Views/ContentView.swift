//
//  ContentView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 08.12.25.
//

// 1. Fix the deprecated solution
// 2. Make the zoom effect better
// 3. Make the colors (details) more accurate
// 4. Learn more about how CoreData works
// 5. Add firebase login

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            SearchView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
            
            Text("Plus button")
                .tabItem {
                    Image(systemName: "plus.circle.fill")
                }
            
            WatchlistView()
                .tabItem {
                    Image(systemName: "bookmark")
                }
            
            ProfileView()
                .tabItem {
                    Image(systemName: "person.fill")
                }
        }
    }
}

#Preview {
    ContentView()
        .preferredColorScheme(.dark)
}
