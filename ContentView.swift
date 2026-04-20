//
//  ContentView.swift
//  Mood Logger
//
//  Created by BMCC Lab Guest on 4/16/26.
//

import SwiftUI

struct ContentView: View {
    
    @State var inputName: String = ""
    @State var hadAGoodDay: Bool = false
    @State var inputNotes: String = ""
    @State var myLogs: [MoodLog] = []
    
    var goodDayCount: Int {
            myLogs.filter { $0.logGoodDay }.count
        }
    
    struct MoodLog: Identifiable {
        let id = UUID()
        var logName: String
        var logGoodDay: Bool
        var logNotes: String
        
        
        func printMood() -> String {
            logGoodDay
            ? "\(logName) had a good day because of \(logNotes)"
            : "\(logName) had a bad day because of \(logNotes)"
        }
        
    }
    
    func resetValues() {
        inputName = ""
        hadAGoodDay = false
        inputNotes = ""
    }
    
    func deleteLog(at offsets: IndexSet) {
        myLogs.remove(atOffsets: offsets)
    }
    
    
    var body: some View {
        
        ZStack {
            // 1. The Background Layer
                        LinearGradient(
                            colors: hadAGoodDay
                                ? [Color.orange.opacity(0.3), Color.yellow.opacity(0.2)]
                                : [Color.blue.opacity(0.2), Color.purple.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .ignoresSafeArea() // Makes the color fill the whole screen
                        .animation(.default, value: hadAGoodDay)
            
                VStack(alignment: .leading, spacing: 5) {
                    // Title goes here
                    Text("Welcome to Mood Tracker 😁")
                        .font(.title2)
                        .bold()
                        .padding()
                    // Name text field goes here
                    
                    // Notes text field goes here
                    TextField("Enter a name", text: $inputName)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                        //.id(inputName)
                    
                    // Toggle goes here
                    Toggle("Had a good day?", isOn: $hadAGoodDay)
                        .padding()
                        //id(hadAGoodDay)
                    
                    TextField("Notes", text: $inputNotes)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                        //.id(inputName)
                    
                    Text("Good Days Logged: \(goodDayCount)")
                        .padding(.horizontal)
                        .font(.headline)
                    
                    
                    // Buttons go here
                    HStack {
                        Button {
                            resetValues()
                        } label: {
                            Text("Reset Fields")
                        }
                        .buttonStyle(.bordered)
                        .padding()
                        Button {
                            myLogs.append(MoodLog(
                                logName: inputName,
                                logGoodDay: hadAGoodDay,
                                logNotes: inputNotes
                            ))
                            print(myLogs)
                            resetValues()
                        } label: {
                            Text("Submit Record")
                        }
                        .buttonStyle(.borderedProminent)
                        .padding()
                        
                    }
                 
                    List {
                        ForEach(myLogs) { oneLog in
                            VStack(alignment: .leading, spacing: 5) {

                                Text(oneLog.logName)
                                    .font(.headline)

                                Text(oneLog.logGoodDay ? "Good Day 😊" : "Bad Day 😞")
                                    .foregroundColor(oneLog.logGoodDay ? .green : .red)

                                Text(oneLog.logNotes)
                                    .font(.subheadline)
                            }
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: deleteLog)
                    }
                    .listStyle(.plain)
                           
                    }
                    
                }     
                
            }
              
        }
    
#Preview {
    ContentView()
}

