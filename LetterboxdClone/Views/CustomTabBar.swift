//
//  CustomTabBar.swift
//  LetterboxdClone
//
//  Created by Farid Gambarli on 22.01.26.
//

import SwiftUI

struct CustomTabBar<Tab: RawRepresentable & CaseIterable & Hashable>: View where Tab.RawValue == String {
    @Binding var selectedTab: Tab
    let horizontalPadding: CGFloat
    let verticalPadding: CGFloat
    
    var body: some View {
        HStack(spacing: 0) {
            ForEach(Array(Tab.allCases.enumerated()), id: \.element) { index, tab in
                Button(action: {
                    selectedTab = tab
                }) {
                    Text(tab.rawValue)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .padding(.horizontal, horizontalPadding)
                        .padding(.vertical, verticalPadding)
                        .background(selectedTab == tab ? Color(red: 0.45, green: 0.48, blue: 0.52) : Color(white: 0.1))
                        .foregroundColor(selectedTab == tab ? .white : .letterboxdText)
                }
                
                if index < Tab.allCases.count - 1 {
                    Divider()
                        .frame(height: 20)
                        .background(Color(white: 0.3))
                }
            }
        }
        .cornerRadius(8)
        .padding(.horizontal, 16)
    }
}
