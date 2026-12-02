//
//  InvoiceDetailView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import SwiftData

struct InvoiceDetailView: View {

    @Bindable var invoice: Invoice

    var body: some View {

        List {

            Section("Invoice Information") {

                detailRow("Invoice Number", value: invoice.invoiceNumber)

                detailRow("Date Created", value: invoice.dateCreated.formatted(date: .abbreviated, time: .omitted))

                detailRow("Due Date", value: invoice.dueDate.formatted(date: .abbreviated, time: .omitted))

                HStack {
                    Text("Status")
                    Spacer()
                    Text(invoice.status.rawValue.capitalized)
                        .foregroundStyle(.blue)
                }
            }

            Section("Customer") {

                if let customer = invoice.customer {

                    detailRow("Name", value: customer.name)
                    detailRow("Address", value: customer.address)
                    detailRow("Email", value: customer.email)
                    detailRow("Phone", value: customer.phone)

                } else {
                    Text("No customer assigned")
                }
            }

            Section("Items / Services") {

                ForEach(invoice.items) { item in

                    VStack(alignment: .leading, spacing: 5) {

                        Text(item.itemDescription)
                            .font(.headline)

                        HStack {
                            Text("\(item.quantity, specifier: "%.2f") × £\(item.unitPrice, specifier: "%.2f")")

                            Spacer()

                            Text("£\(item.lineTotal, specifier: "%.2f")")
                                .fontWeight(.medium)
                        }
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }

            Section("Summary") {

                detailRow("Subtotal", value: invoice.subtotal.formatted(.currency(code: "GBP")))
                
                if invoice.discount > 0 {
                    detailRow("Subtotal", value: invoice.subtotal.formatted(.currency(code: "GBP")))
                }

                HStack {
                    Text("Total")
                        .fontWeight(.bold)

                    Spacer()

                    Text("£\(invoice.total, specifier: "%.2f")")
                        .font(.title3)
                        .fontWeight(.bold)
                }
            }

            if !invoice.notes.isEmpty {

                Section("Notes") {
                    Text(invoice.notes)
                }
            }

            Section {

                if invoice.status != .paid {

                    Button {
                        invoice.status = .paid
                    } label: {
                        Label("Mark as Paid", systemImage: "checkmark.circle")
                            .frame(maxWidth: .infinity)
                    }
                    .foregroundStyle(.green)

                } else {

                    Label("Invoice Paid", systemImage: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .frame(maxWidth: .infinity)
                }
            }
        }
        .navigationTitle("Invoice Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func detailRow(_ title: String, value: String) -> some View {

        HStack {
            Text(title)

            Spacer()

            Text(value)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}
