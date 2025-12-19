//
//  JournalView.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/18/25.
//

import SwiftUI

extension Date {
    var formatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM dd, yyyy"
        return formatter.string(from: self)
    }
}

enum Mood: String, CaseIterable {
    case terrible, bad, okay, good, excellent
    
    func getEmoji() -> String {
        switch self {
        case .terrible: return "😩"
        case .bad: return "☹️"
        case .okay: return "😐"
        case .good: return "🙂"
        case .excellent: return "😁"
        }
    }
    
    func getColor() -> Color {
        switch self {
        case .terrible: return .red
        case .bad: return Color(red: 1.0, green: 0.5, blue: 0.0)
        case .okay: return Color.yellow
        case .good: return Color(red: 0.5, green: 1.0, blue: 0.0)
        case .excellent: return .green
        }
    }
}

protocol DisplayAble {
    var date: Date { get }
    func getTitleText() -> String
    func getMainText() -> String
    func getColor() -> Color
    func getEmoji() -> String
}


struct JournalEntry: Identifiable, DisplayAble {
    var id: UUID = UUID()
    var title: String
    var text: String
    var mood: Mood
    var date: Date
    
    func getColor() -> Color {
        return mood.getColor()
    }
        
    func getMainText() -> String {
        let input = self.text
        if input.count == 0 {
            return "No Text Entered"
        }
        if input.count > 100 {
            return input.prefix(100) + "..."
        }
        return input
    }
    
    func getTitleText() -> String {
        let input = self.title
        if input.count == 0 {
            return "No Text Entered"
        }
        if input.count > 20 {
            return input.prefix(20) + "..."
        }
        return input
    }
        
    func getEmoji() -> String {
        return mood.getEmoji()
    }
    
    
}

@Observable
class DataClass {
    var entries: [JournalEntry] = [
        JournalEntry(
            title: "Rant",
            text: "Had a frustrating day at work, lots of small annoyances piled up. Need to vent somewhere.",
            mood: .bad,
            date: Calendar.current.date(
                from: DateComponents(year: 2025, month: 12, day: 15)
            )!
        ),
        JournalEntry(
            title: "New Year Goals",
            text: "Plan to exercise more, read at least one book per month, and be more mindful of my time. I really want to be able to get all A's this semester, no matter the cost. I would be willing to lose all of my friends to achieve this",
            mood: .excellent,
            date: Calendar.current.date(
                from: DateComponents(year: 2025, month: 1, day: 1)
            )!
        ),
        JournalEntry(
            title: "Reflection About All of 2025",
            text: "Today I felt grateful for small wins and noticed progress in personal habits. Feeling content.",
            mood: .okay,
            date: Calendar.current.date(
                from: DateComponents(year: 2025, month: 12, day: 18)
            )!
        )
    ]

}


struct JournalView: View {
    @State var data: DataClass = DataClass()
    @State var isAdding: Bool = false
    var body: some View {
        VStack {
            if isAdding {
                AddingView(isAdding: $isAdding)
            } else {
                mainView
            }
        }.environment(data)
    }
    
    var mainView: some View {
        VStack {
            Text("My Journal")
                .font(.system(size: 36, weight: .semibold, design: .serif))
                .frame(maxWidth: .infinity, alignment: .leading)
            ForEach(data.entries, id: \.id) { entry in
                CardView(display: entry)
            }
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    isAdding.toggle()
                }) {
                    Image(systemName: "plus")
                        .font(.title)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                }
            }
        }.padding().background(Color(red: 0.98, green: 0.97, blue: 0.95))
    }
}

struct CardView: View {
    var display: DisplayAble
    var body: some View {
        VStack(spacing: 5) {
            HStack {
                Text(display.getTitleText())
                    .font(.system(size: 22, weight: .medium, design: .rounded))
                Spacer()
                Text(display.getEmoji())
            }
            VStack {
                Text(display.getMainText())
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.system(size: 16, weight: .regular, design: .monospaced))
            }
            Text(display.date.formatted).font(.caption)
                .font(.system(size: 13, weight: .light, design: .rounded))
                .italic()
        }.padding()
            .background {
                RoundedRectangle(cornerRadius: 10)
                    .fill(display.getColor())
                    .opacity(0.4)
                    .shadow(color: Color.black.opacity(0.4), radius: 0, x: 1, y: 3)
                    
            }
    }
}

struct AddingView: View {
    @Environment(DataClass.self) var data
    @Binding var isAdding: Bool
    @State var title: String = ""
    @State var text: String = ""
    @State var date: Date = Date()
    @State var mood: Mood = .okay
    var body: some View {
        VStack {
            Button { isAdding.toggle()} label: {
                Image(systemName: "chevron.left")
                    .foregroundStyle(.black)
            }.frame(maxWidth: .infinity, alignment: .leading)
            Text("Log an Entry")
                .font(.system(size: 36, weight: .semibold, design: .serif))
            VStack(spacing: 16) {
                TextField("Title", text: $title).padding(.leading, 5)
                TextEditor(text: $text)
                MoodPicker(selectedMood: $mood)
            }
            .padding()
            .background(.white)
            .cornerRadius(16)
            .shadow(radius: 2)
            Button("Submit") {
                let entry = JournalEntry(title: title, text: text, mood: mood, date: date)
                data.entries.append(entry)
                title = ""
                text = ""
                isAdding.toggle()
            }.buttonStyle(.glass).padding(.top, 20)
        }.padding().background(Color(red: 0.98, green: 0.97, blue: 0.95))
    }
}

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
    JournalView()
}
