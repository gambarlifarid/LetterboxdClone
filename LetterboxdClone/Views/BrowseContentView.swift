//
//  BrowseContentView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 10.12.25.
//


import SwiftUI


struct BrowseContentView: View {
    
    private let browseOptions = [
            "Release date",
            "Genre, country or language",
            "Service",
            "Most popular",
            "Highest rated",
            "Most anticipated",
            "Top 250 narrative features",
            "Featured lists"
        ]

    private let letterboxdOptions = [
        "New here?",
        "Frequent questions",
        "About subscriptions",
        "Journal / Editorial",
        "Showdown challenges",
        "Year in Review",
        "Gift Guide",
        "Merch",
        "Contact",
        "Social accounts / Follow us",
        "Terms of use / Community policy"
    ]
    
    var body: some View {
        ScrollView {
        
            LazyVStack(pinnedViews: [.sectionHeaders]) {
                
                // Browse by section:
                Section {
                    ForEach(browseOptions, id: \.self) { item in
                        VStack {
                            HStack {
                                Text(item)
                                    .foregroundColor(Color.letterboxdText)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal)
                                Image(systemName: "chevron.right")
                                    .padding(.trailing)
                            }
                            
                            Divider()
                        }
                    }
                } header: {
                    Text("Browse by")
                        .font(.title3)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)      // 16 on left/right
                        .padding(.top, 31)         // 15 on top
                        .padding(.bottom, 8)       // Less space below - try 6-10
                        .background(Color.letterboxdBackground)
                }
                
                Section {
                    ForEach(letterboxdOptions, id: \.self) { item in
                        VStack {
                            HStack {
                                Text(item)
                                    .foregroundColor(Color.letterboxdText)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(.vertical, 12)
                                    .padding(.horizontal)
                                Image(systemName: "chevron.right")
                                    .padding(.trailing)
                            }
                            
                            Divider()
                        }
                        
                    }
                } header: {
                    Text("Letterboxd.com")
                        .font(.title3)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal)      // 16 on left/right
                        .padding(.top, 31)         // 15 on top
                        .padding(.bottom, 8)       // Less space below - try 6-10
                        .background(Color.letterboxdBackground)
                }
                
            }
        }
        .background(Color.letterboxdBackground)
    }
}

#Preview {
    BrowseContentView()
}




