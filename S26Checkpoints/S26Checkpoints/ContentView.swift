//
//  ContentView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

struct ContentView: View {
    @State var data: JournalViewModel = JournalViewModel()
    var body: some View {
        TabView {
            Tab("Journal", systemImage: "book") {
                NavigationStack {
                    JournalView()
                }
            }
            Tab("Mood", systemImage: "person") {
                NavigationStack {
                    MoodView()
                }
            }
        }.tabBarMinimizeBehavior(.automatic)
            .environment(data)
    }
}

#Preview {
    ContentView()
}
