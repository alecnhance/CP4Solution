//
//  JournalEntry.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import Foundation
import SwiftUI


struct JournalEntry: Identifiable, Displayable {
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
