//
//  ContentView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

struct ContentView: View {
    @State var data: DataClass = DataClass()
    var body: some View {
        TabView {
            Tab("Journal", systemImage: "book") {
                NavigationStack {
                    JournalView()
                }
            }
            Tab("Mood", systemImage: "person") {
                MoodView()
            }
        }.tabBarMinimizeBehavior(.automatic)
            .environment(data)
    }
}

#Preview {
    ContentView()
}
