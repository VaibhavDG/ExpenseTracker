//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Amrit Raj on 09/01/26.
//

import Foundation

struct Expense: Identifiable {
    let id = UUID()
    let title: String
    let amount: Double
    let category: Category
    let date: Date
}
