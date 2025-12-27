//
//  ScaleAndBlurView.swift
//  Animation_Transition
//
//  Created by Prakash on 27/12/25.
//

import SwiftUI

struct ScaleAndBlurView: View {
    @State private var show = false
    var body: some View {
        ZStack{
            BackgroundView()
            
            VStack{
                Spacer()

                if show {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.indigo.gradient)
                        .frame(width: 200,height: 200)
                        .transition(.scaleAndBlur)
                }
                Spacer()
                
                Button(show ? "Hide" : "Show"){
                    withAnimation {
                        show.toggle()
                    }
                }.buttonStyle(.borderedProminent)
            }
        }
        .navigationTitle("Scale And Blur")
    }

}

#Preview {
    NavigationStack {
        ScaleAndBlurView()
    }
}
