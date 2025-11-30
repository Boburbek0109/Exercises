//
//  SlideOutMenu.swift
//  Exercises
//
//  Created by Bobur Sobirjanov on 11/19/25.
//

import SwiftUI

struct SlideOutMenu: View {
    @Binding var isShowing: Bool
    
    var body: some View {
        GeometryReader { geo in
            let menuWidth = geo.size.width * 0.7
            HStack(spacing: 0) {
                RoundedRectangle(cornerRadius: 0)
                    .fill(Color.gold)
                    .frame(width: menuWidth)
                    .shadow(radius: 4)
                    .offset(x: isShowing ? 0 : -menuWidth)
                    .animation(.easeInOut(duration: 0.28), value: isShowing)
                    .shadow(radius: 4)
                    .ignoresSafeArea()
                
            }
        }
    }
}


#Preview{
    SlideOutMenu(isShowing: .constant(true))
}
