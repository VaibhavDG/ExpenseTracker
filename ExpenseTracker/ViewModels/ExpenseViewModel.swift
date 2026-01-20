//
//  ExpenseViewModel.swift
//  ExpenseTracker
//
//  Created by Amrit Raj on 09/01/26.
//
import SwiftUI
import Combine

class ExpenseViewModel: ObservableObject {
    @Published var expenses: [Expense] = []

    var totalAmount: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }

    func addExpense(title: String, amount: Double, category: Category) {
        let newExpense = Expense(
            title: title,
            amount: amount,
            category: category,
            date: Date()
        )

        withAnimation(.spring()) {
            expenses.insert(newExpense, at: 0)
        }
    }

    func deleteExpense(at offsets: IndexSet) {
        withAnimation(.easeInOut) {
            expenses.remove(atOffsets: offsets)
        }
    }
}

