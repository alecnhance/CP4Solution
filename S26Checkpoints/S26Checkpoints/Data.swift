//
//  Data.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import Foundation
import SwiftUI

extension Date {
    var formatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM dd, yyyy"
        return formatter.string(from: self)
    }
}

enum ColorScheme {
    static var color: Color = Color(red: 0.98, green: 0.97, blue: 0.95)
}

enum Mood: String, CaseIterable {
    case terrible, bad, okay, good, great
    
    func getEmoji() -> String {
        switch self {
        case .terrible: return "😩"
        case .bad: return "☹️"
        case .okay: return "😐"
        case .good: return "🙂"
        case .great: return "😁"
        }
    }
    
    func getColor() -> Color {
        switch self {
        case .terrible: return .red
        case .bad: return Color(red: 1.0, green: 0.5, blue: 0.0)
        case .okay: return Color.yellow
        case .good: return Color(red: 0.5, green: 1.0, blue: 0.0)
        case .great: return .green
        }
    }
    
    func getValue() -> Int {
        switch self {
        case .terrible: return 1
        case .bad: return 2
        case .okay: return 3
        case .good: return 4
        case .great: return 5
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

enum Period: String, CaseIterable {
    case daily, weekly, monthly
}

@Observable
class DataClass {
    var entries: [JournalEntry] = [
        JournalEntry(
            title: "Rant",
            text: "Had a frustrating day at work, lots of small annoyances piled up. Need to vent somewhere.",
            mood: .bad,
            date: Calendar.current.date(
                from: DateComponents(year: 2025, month: 12, day: 19)
            )!
        ),
        JournalEntry(
            title: "New Year Goals",
            text: "Plan to exercise more, read at least one book per month, and be more mindful of my time. I really want to be able to get all A's this semester, no matter the cost. I would be willing to lose all of my friends to achieve this",
            mood: .great,
            date: Calendar.current.date(
                from: DateComponents(year: 2025, month: 12, day: 1)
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
    
    func updateEntry(entry: JournalEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        } else {
            entries.append(entry)
        }
    }
    
    func averageMood(period: Period) -> Mood? {
        let now = Date()
        var totalValue = 0
        var count = 0
        
        // Loop through all entries
        for entry in entries {
            switch period {
            case .daily:
                if Calendar.current.isDateInToday(entry.date) {
                    totalValue += entry.mood.getValue()
                    count += 1
                }
            case .weekly:
                if Calendar.current.isDate(entry.date, equalTo: now, toGranularity: .weekOfYear) {
                    totalValue += entry.mood.getValue()
                    count += 1
                }
            case .monthly:
                if Calendar.current.isDate(entry.date, equalTo: now, toGranularity: .month) {
                    totalValue += entry.mood.getValue()
                    count += 1
                }
            }
        }
        
        // No entries for this period
        if count == 0 { return nil }
        
        let avgScore = Double(totalValue) / Double(count)
        
        let rounded = avgScore.rounded()
        switch rounded {
        case 1: return .terrible
        case 2: return .bad
        case 3: return .okay
        case 4: return .good
        default: return .great
        }
    }

}
