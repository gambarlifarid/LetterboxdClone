//
//  ProfileView.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 22.01.26.
//

import SwiftUI

struct ProfileView: View {
    @State private var selectedTab: ProfileTab = .profile
    
    enum ProfileTab: String, CaseIterable {
        case profile = "Profile"
        case diary = "Diary"
        case watchlist = "Watchlist"
        case lists = "Lists"
    }
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Group {
                    switch selectedTab {
                    case .profile:
                        profileContent
                    case .diary:
                        diaryContent
                    case .watchlist:
                        WatchlistView()
                    case .lists:
                        listsContent
                    }
                }
                .padding(.top, 95)
                
                VStack {
                    VStack(spacing: 16) {
                        HStack {
                            Button(action: {
                                // Settings action
                            }) {
                                Image(systemName: "gearshape")
                                    .foregroundColor(.white)
                            }
                            
                            Spacer()
                            
                            Text("gambarlifarid")  // Your username
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Button(action: {
                                // Menu action
                            }) {
                                Image(systemName: "ellipsis")
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal)
                        .padding(.top, 10)
                        
                        CustomTabBar(selectedTab: $selectedTab, horizontalPadding: 22, verticalPadding: 8)
                            .padding(.bottom, 13)
                    }
                    .background(Color.black)
                    
                    Spacer()
                }
            }
        }
    }
    
    private var profileContent: some View {
        Text("Profile content - coming soon")
    }

    private var diaryContent: some View {
        Text("Diary - coming soon")
    }

    private var listsContent: some View {
        Text("Lists - coming soon")
    }
    
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
