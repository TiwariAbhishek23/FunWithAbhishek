//
//  ContentView.swift
//  FunWithAbhishek
//
//  Created by Abhishek Tiwari on 25/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var isRecording: Bool = false
    @State private var buttonColor: Color = .white
    @State private var toastMessage: String = ""
    @State private var toastOpacity: Double = 0
    @State private var pressStartTime: Date? = nil
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack {
                // Button
                Circle()
                    .stroke(lineWidth: 1)
                    .frame(width: 100, height: 100)
                    .overlay(
                        Image(systemName: "mic.fill")
                    )
                    .foregroundStyle(buttonColor)
                    .contentShape(Circle())
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { _ in
                                if pressStartTime == nil {
                                    pressStartTime = Date()
                                }
                                guard let startTime = pressStartTime else { return }
                                let duration = -startTime.timeIntervalSinceNow
                                if duration > 0.5 && !isRecording {
                                    isRecording = true
                                    buttonColor = .green
                                    toastMessage = "Recording started (long press)"
                                    toastOpacity = 1
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                        toastOpacity = 0
                                    }
                                }
                            }
                            .onEnded { _ in
                                guard let startTime = pressStartTime else { return }
                                let duration = -startTime.timeIntervalSinceNow
                                pressStartTime = nil
                                print(duration)
                                if duration <= 0.5 {
                                    // Simple tap
                                    isRecording.toggle()
                                    buttonColor = isRecording ? .blue : .white
                                    toastMessage = isRecording ? "Recording started (tap)" : "Recording stopped (tap)"
                                } else {
                                    // Long press ended
                                    isRecording = false
                                    buttonColor = .white
                                    toastMessage = "Recording stopped (long press)"
                                }
                                toastOpacity = 1
                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                    toastOpacity = 0
                                }
                            }
                    )
                
                Text(toastMessage)
                    .padding()
                    .background(Color.gray.opacity(0.8))
                    .foregroundColor(.white)
                    .cornerRadius(10)
                    .opacity(toastOpacity)
                    .padding(.top, 20)
            }
        }
    }
}

#Preview {
    ContentView()
}
