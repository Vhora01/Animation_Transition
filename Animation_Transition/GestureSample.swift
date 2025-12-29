
//
//  GestureSample.swift
//  Animation_Transition
//
//  Created by Prakash on 28/12/25.
//
import SwiftUI

struct GestureSample : View {
    let image : String
    let title : String
    let bgColor : Color
    
    init(image: String, title: String ,bgColor : Color = .red.opacity(0.4)) {
        self.image = image
        self.title = title
        self.bgColor = bgColor
    }
    var body: some View {
        VStack {
            Image(systemName: image)
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(title)
        }
        .padding()
        .background(bgColor)
        .clipShape(RoundedRectangle(cornerRadius: 5))
    }
}


#Preview {
    GestureSample(image: "globe", title: "Hello World")
}
