//
//  Mood_LoggerApp.swift
//  Mood Logger
//
//  Created by BMCC Lab Guest on 4/16/26.
//

import SwiftUI

@main
struct Mood_LoggerApp: App {
        @State private var showingSplash = true
        var body: some Scene {
        WindowGroup {
                ZStack {
                    ContentView()
                        .opacity(showingSplash ? 0 : 1)
                    if showingSplash {
                        SplashView()
                            .transition(.opacity)
                            .onAppear {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                                    withAnimation(.easeInOut(duration: 0.6)) {
                                        showingSplash = false
                                    }
                                }
                            }
                    }
                }
            }
        }
    }
