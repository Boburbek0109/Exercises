//
//  SideMenu.swift
//  Exercises
//
//  Created by Bobur Sobirjanov on 11/16/25.
//

import SwiftUI

struct SideMenu: View {
    @Binding var isShowing: Bool
    
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: .zero)
                .fill(.gold)
                .frame(width: 200, height: 70)
                .cornerRadius(600)
                .offset(x: -20, y: 10)
            
            Image(systemName: "line.3.horizontal.decrease")
                .font(.system(size: 35))
                .foregroundColor(.accent)
                .rotationEffect(.degrees(270))
                .offset(x: 55, y: 10)
        }
        .offset(x: isShowing ? 50 : -230, y: 300)
        .animation(.easeInOut(duration: 0.28), value: isShowing)
        .onTapGesture {
            isShowing.toggle()
        }
    }
}


#Preview {
    SideMenu(isShowing: .constant(false))
}
