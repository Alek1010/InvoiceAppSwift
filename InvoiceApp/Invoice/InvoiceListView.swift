//
//  InvoiceListView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 09/05/2026.
//


import SwiftUI
import SwiftData

struct InvoiceListView: View {

    @Environment(\.modelContext) private var modelContext

    @Query private var invoices: [Invoice]

    @State private var showingCreateInvoice = false

    var body: some View {

        NavigationStack {

            List {

                ForEach(invoices) { invoice in

                    NavigationLink {

                        InvoiceDetailView(invoice: invoice)

                    } label: {

                        VStack(alignment: .leading, spacing: 6) {

                            Text("Invoice #\(invoice.invoiceNumber)")
                                .font(.headline)

                            Text(invoice.customer?.name ?? "No customer")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)

                            Text("Total: £\(invoice.total, specifier: "%.2f")")
                                .font(.subheadline)

                            Text(invoice.status.rawValue.capitalized)
                                .font(.caption)
                                .foregroundStyle(.blue)
                        }
                        .padding(.vertical, 4)
                    }
                }
                .onDelete(perform: deleteInvoices)
            }
            .navigationTitle("Invoices")
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {
                        showingCreateInvoice = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingCreateInvoice) {
                CreateInvoiceView()
            }
        }
    }

    private func deleteInvoices(at offsets: IndexSet) {

        for index in offsets {
            modelContext.delete(invoices[index])
        }
    }
}
