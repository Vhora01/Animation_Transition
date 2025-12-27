//
//  FlipTransitionView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct FlipTransitionView: View {
    @State private var show = false
    var body: some View {
        ZStack{
            BackgroundView()
            
            VStack{
                Spacer()
                
                if show {
                    RoundedRectangle(cornerRadius: 10)                        .fill(.indigo.gradient)
                        .frame(width: 200,height: 200)
                        .transition(.flipFromTop)
                }
                Spacer()
                
                Button(show ? "Hide" : "Show"){
                    withAnimation {
                        show.toggle()
                    }
                }.buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Flip From Top Transition")
    }
    
}

#Preview {
    NavigationStack {
        FlipTransitionView()
    }
}
