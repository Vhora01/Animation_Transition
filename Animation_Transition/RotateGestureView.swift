//
//  RotateGestureView.swift
//  Animation_Transition
//
//  Created by Prakash on 28/12/25.
//

import SwiftUI

struct RotateGestureView : View {
    @State private var rotation : Double = 0.0
    @State private var currentRotation : Double = 0.0

    var totalRotation : Double{
        currentRotation + rotation
    }
    
    var body: some View {
        VStack{
            GestureSample(image: "globe", title: "Rotate Gesture")
                .rotationEffect(Angle(degrees: totalRotation))
                .gesture(
                    RotationGesture()
                        .onChanged({ value in
                            currentRotation = value.degrees
                        })
                        .onEnded({ _ in
                            withAnimation {
                                rotation += currentRotation
                                currentRotation = 0
                            }
                        })
                )
                .onTapGesture {
                    withAnimation {
                        rotation = 0
                        currentRotation = 0
                    }
                }
                .navigationTitle("Rotate Gesture")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}


#Preview {
    NavigationStack {
        RotateGestureView()
    }
}
