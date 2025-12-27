//
//  SlideTransitionView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

//
//  MoveTransitionView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct SlideTransitionView: View {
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
                        .transition(.slide)
                }
                Spacer()
                
                Button(show ? "Hide" : "Show"){
                    withAnimation {
                        show.toggle()
                    }
                }.buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Slide Transition")
    }
}



#Preview {
    NavigationStack {
        SlideTransitionView()
    }
}
