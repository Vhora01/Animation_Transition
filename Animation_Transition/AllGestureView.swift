//
//  AllGestureView.swift
//  Animation_Transition
//
//  Created by Prakash on 28/12/25.
//

import SwiftUI

struct AllGestureView: View {
    @State private var offSet : CGSize = .zero
    @State private var scale : Double = 1
    var body: some View {
        VStack{
            GestureSample(image: "globe", title: "All Gesture")
                .offset(offSet)
                .scaleEffect(scale)
                .gesture(
                    SimultaneousGesture(
                        DragGesture()
                            .onChanged({ value in
                                offSet = value.translation
                                print(value)
                            })
                            .onEnded({ value in
                                withAnimation {
                                    offSet = .zero
                                }
                            })
                        ,
                        MagnificationGesture()
                            .onChanged({ value in
                                scale = value.magnitude
                            })
                            .onEnded({ value in
                                withAnimation {
                                    scale = 1
                                }
                            })
                    )
                )
                .navigationTitle("All Gesture")
                .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    NavigationStack{
        AllGestureView()
    }
}
