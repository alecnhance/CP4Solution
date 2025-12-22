//
//  JournalViewModel.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import Foundation
import SwiftUI

@Observable
class JournalViewModel {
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
    
    func deleteEntry(entry: JournalEntry) {
        entries = entries.filter { $0.id != entry.id }
    }
    
    func sortEntries(by closure: (JournalEntry, JournalEntry) -> Bool) -> [JournalEntry] {
        return entries.sorted(by: closure)
    }
    
    func getRandomEntry<T: Displayable>(arr: [T]) -> T? {
        return arr.randomElement()
    }
}
