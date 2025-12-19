//
//  MoodPicker.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import SwiftUI

struct MoodPicker: View {
    @Binding var selectedMood: Mood
    var body: some View {
        HStack {
            Button {
                if let currentIndex = Mood.allCases.firstIndex(of: selectedMood) {
                    let prevIndex = max(currentIndex - 1, 0)
                    selectedMood = Mood.allCases[prevIndex]
                }
            } label: {
                Image(systemName: "chevron.down")
                    .foregroundStyle(Color.black)
            }.padding(5).background {
                RoundedRectangle(cornerRadius: 10)
                    .fill(selectedMood.getColor())
                    .opacity(0.5)
            }
            Spacer()
            Text("\(selectedMood.rawValue)")
                .bold()
                .foregroundStyle(selectedMood.getColor())
                .font(.title)
            Spacer()
            Button {
                if let currentIndex = Mood.allCases.firstIndex(of: selectedMood) {
                    let nextIndex = min(currentIndex + 1, Mood.allCases.count - 1)
                    selectedMood = Mood.allCases[nextIndex]
                }
            } label: {
                Image(systemName: "chevron.up")
                    .foregroundStyle(Color.black)
            }.padding(5).background {
                RoundedRectangle(cornerRadius: 10)
                    .fill(selectedMood.getColor())
                    .opacity(0.5)
            }
        }
        .padding(.horizontal)
        
    }
}

#Preview {
    struct Wrapper: View {
        @State var mood: Mood = .good
        var body: some View {
            MoodPicker(selectedMood: $mood)
        }
    }
    return Wrapper()
}
