//
//  AsymmetricTransitionView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct AsymmetricTransitionView: View {
    @State private var show = false
    
    var body: some View {
        ZStack{
            BackgroundView()
            
            VStack{
                Spacer()

                if show {
                    Circle()
                        .fill(.orange.gradient)
                        .frame(width: 200,height: 200)
                        .transition(
                            .asymmetric(
                                insertion: .move(edge: .top),
                                removal: .scale
                            )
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
        .navigationTitle("Asymmetric Transition")
    }
}



#Preview {
    NavigationStack {
        AsymmetricTransitionView()
    }
}
