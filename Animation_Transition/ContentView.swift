//
//  ContentView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("Built-In Transition") {
                    NavigationLink("Move Transition") {
                        MoveTransitionView()
                    }
                    NavigationLink("Slide Transition") {
                        SlideTransitionView()
                    }
                    NavigationLink("Asymmetric Transition") {
                        AsymmetricTransitionView()
                    }
                    NavigationLink("Combine Transition") {
                        CombineTransitionView()
                    }
                }
                
                Section("Custom Transition"){
                    NavigationLink("Rotating and Scale"){
                        CustomTransitionView()
                    }
                    NavigationLink("Scale and Blur"){
                        ScaleAndBlurView()
                    }
                    NavigationLink("Flip Transition"){
                        FlipTransitionView()
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
