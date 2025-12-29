//
//  RotationGestureView.swift
//  Animation_Transition
//
//  Created by Prakash on 28/12/25.
//

import SwiftUI

struct RotationGestureView : View {
    @State private var rotation : Double = 0.0

    var body: some View {
        GestureSample(image: "globe", title: "Hello World")
        .rotationEffect(Angle(degrees: rotation))
        .gesture(
            RotationGesture()
                .onChanged { value in
                    rotation = value.degrees
                }
                .onEnded({ value in
                    withAnimation {
                        rotation = 0
                    }
                })
        )
        .navigationTitle("Rotation Gesture")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack{
        RotationGestureView()
    }
}
