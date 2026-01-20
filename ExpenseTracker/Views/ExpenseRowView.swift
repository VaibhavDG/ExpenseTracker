//
//  ExpenseRowView.swift
//  ExpenseTracker
//
//  Created by Amrit Raj on 09/01/26.
//

import SwiftUI

struct ExpenseRowView: View {
    let expense: Expense

    var body: some View {
        HStack {
            Image(systemName: expense.category.icon)
                .foregroundColor(.white)
                .padding(8)
                .background(expense.category.color)
                .cornerRadius(8)

            VStack(alignment: .leading) {
                Text(expense.title)
                    .font(.headline)
                Text(expense.category.rawValue)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Text("₹\(expense.amount, specifier: "%.2f")")
                .fontWeight(.bold)
        }
        .padding(.vertical, 4)
    }
}
