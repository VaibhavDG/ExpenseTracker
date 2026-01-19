//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by Amrit Raj on 09/01/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ExpenseViewModel()
    @State private var showAddExpense = false

    var body: some View {
        NavigationView {
            VStack {
                // Total Card
                VStack {
                    Text("Total Spent")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))

                    Text("₹\(viewModel.totalAmount, specifier: "%.2f")")
                        .font(.largeTitle.bold())
                        .foregroundColor(.white)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .cornerRadius(16)
                .padding()
                .animation(.easeInOut, value: viewModel.totalAmount)

                // Expense List
                List {
                    ForEach(viewModel.expenses) { expense in
                        ExpenseRowView(expense: expense)
                    }
                    .onDelete(perform: viewModel.deleteExpense)
                }
                .listStyle(.plain)
            }
            .navigationTitle("Expense Tracker")
            .toolbar {
                Button {
                    showAddExpense.toggle()
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.title2)
                }
            }
            .sheet(isPresented: $showAddExpense) {
                AddExpenseView(viewModel: viewModel)
            }
        }
    }
}


#Preview {
    ContentView()
}
