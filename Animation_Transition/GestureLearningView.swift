//
//  ContentView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct GestureLearningView: View {
    var body: some View {
        NavigationStack {
            VStack{
                Form{
                    Section("Rotation") {
                        NavigationLink("Rotation Gesture") {
                            RotationGestureView()
                        }
                        NavigationLink("Rotation Gesture 1") {
                            RotateGestureView()
                        }
                    }
                }
            }
            .navigationTitle("Gesture Learning")
        }
    }
}

#Preview {
    GestureLearningView()
}
