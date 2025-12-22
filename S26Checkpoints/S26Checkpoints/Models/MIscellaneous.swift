//
//  Mood.swift
//  S26Checkpoints
//
//  Created by Alec Hance on 12/19/25.
//

import Foundation
import SwiftUI

protocol Displayable {
    var date: Date { get }
    func getTitleText() -> String
    func getMainText() -> String
    func getColor() -> Color
    func getEmoji() -> String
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

enum Period: String, CaseIterable {
    case daily, weekly, monthly
}

extension Date {
    var formatted: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM dd, yyyy"
        return formatter.string(from: self)
    }
    
    var formattedShort: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yy"
        return formatter.string(from: self)
    }
}

enum ColorScheme {
    static var color: Color = Color(red: 0.98, green: 0.97, blue: 0.95)
}


