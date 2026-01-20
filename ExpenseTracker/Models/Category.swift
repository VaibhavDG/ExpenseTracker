//
//  Category.swift
//  ExpenseTracker
//
//  Created by Amrit Raj on 09/01/26.
//

import SwiftUI

enum Category: String, CaseIterable, Identifiable {
    case food = "Food"
    case travel = "Travel"
    case shopping = "Shopping"
    case bills = "Bills"
    case entertainment = "Entertainment"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .travel: return "airplane"
        case .shopping: return "bag"
        case .bills: return "doc.text"
        case .entertainment: return "gamecontroller"
        }
    }

    var color: Color {
        switch self {
        case .food: return .orange
        case .travel: return .blue
        case .shopping: return .pink
        case .bills: return .red
        case .entertainment: return .purple
        }
    }
}
