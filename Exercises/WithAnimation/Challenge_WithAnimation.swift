//
//  Challenge_WithAnimation.swift
//  Exercises
//
//  Created by Bobur Sobirjanov on 11/16/25.
//

import SwiftUI

struct Challenge_WithAnimation: View{
    @State private var change = false
    @State private var isShowingMenu = false
    @State private var showingModal = false
    
    var body: some View{
        ZStack{
            RadialGradient(gradient: Gradient(colors: [Color("dark"), Color("darkest")]), center: .center, startRadius: 10, endRadius: 400)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Challenge")
                    .foregroundStyle(.gold)
                    .font(.system(size: 50))
                
                Text("Creating this Animation").foregroundStyle(.gray)
                
                Image("wild")
                    .resizable()
                    .frame(height: 400)
                    .clipShape(RoundedRectangle(cornerRadius: 35))
                    .padding(.horizontal, 15)
                
                Spacer()
                
            }
            .font(.title)
            
            ZStack{
                // The sliding panel
                SlideOutMenu(isShowing: $isShowingMenu)
                
                // The toggle button (already a Button inside SideMenu)
                SideMenu(isShowing: $isShowingMenu)
//                    .offset(x: change ? 0 : -230)
//                    .offset(y: 300)
                    
                
                if isShowingMenu {
                    Color.dark.opacity(0.5)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.easeInOut(duration: 0.28)) {
                                isShowingMenu = false
                            }
                        }
                }
            }
//            .onTapGesture {
//                change.toggle()
//            }
        }
    }
}

#Preview {
    Challenge_WithAnimation()
}
