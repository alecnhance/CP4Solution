//
//  AddingView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import SwiftUI

struct AddingView: View {
    @Environment(JournalViewModel.self) var data
    @Environment(\.dismiss) var dismiss
    @State var title: String = ""
    @State var text: String = ""
    @State var date: Date = Date()
    @State var mood: Mood = .okay
    @State var entry: JournalEntry = JournalEntry(title: "", text: "", mood: .okay, date: Date())
    var isUpdate: Bool = false
    var body: some View {
        VStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.left")
                    .foregroundStyle(.black)
            }.frame(maxWidth: .infinity, alignment: .leading)
            Text("Log an Entry")
                .font(.system(size: 36, weight: .semibold, design: .serif))
            VStack(spacing: 16) {
                TextField("Title", text: $entry.title).padding(.leading, 5)
                TextEditor(text: $entry.text)
                MoodPicker(selectedMood: $entry.mood)
            }
            .padding()
            .background(.white)
            .cornerRadius(16)
            .shadow(radius: 2)
            Button(isUpdate ? "Update" : "Submit") {
                data.updateEntry(entry: entry)
                dismiss()
            }.buttonStyle(.glass).padding(.top, 20)
        }
        .padding()
        .background(Color(red: 0.98, green: 0.97, blue: 0.95))
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State var isAdding: Bool = true
        let data = JournalViewModel()
        
        var body: some View {
            AddingView()
                .environment(data)
        }
    }

    return PreviewWrapper()
}

