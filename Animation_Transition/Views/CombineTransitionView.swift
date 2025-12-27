//
//  CombineTransitionView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct CombineTransitionView: View {
    @State private var show = false
    
    var body: some View {
        ZStack{
            BackgroundView()
            
            VStack{
                Spacer()
                
                if show {
                    Circle()
                        .fill(.indigo.gradient)
                        .frame(width: 200,height: 200)
                        .transition(
                            .move(edge: .bottom)
                            .combined(with: .opacity)
                            .combined(with: .symbolEffect)
                        )
                }
                Spacer()
                
                Button(show ? "Hide" : "Show"){
                    withAnimation {
                        show.toggle()
                    }
                }.buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Combine Transition")
    }
    
}

#Preview {
    NavigationStack {
        CombineTransitionView()
    }
}
