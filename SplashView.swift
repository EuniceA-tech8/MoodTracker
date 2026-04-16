//
//  SplashView.swift
//  Mood Logger
//
//  Created by BMCC Lab Guest on 4/16/26.
//
import SwiftUI
struct SplashView: View {
@State private var isPulsing = false
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "face.smiling")
                .font(.system(size: 80))
                .foregroundColor(.blue)
                .scaleEffect(isPulsing ? 1.2 : 1.0)
                .animation(
                    .easeInOut(duration: 0.8).repeatForever(autoreverses:
                                                                true),
                    value: isPulsing
                )
                .onAppear {
                    isPulsing = true
                }
            Text("Mood Logger")
                .font(.largeTitle)
                .fontWeight(.bold)
            Text("Track how you feel, every day.")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        }
    }
