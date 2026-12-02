//
//  CreateInvoiceView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import SwiftData

struct CreateInvoiceView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @Query(sort: \Customer.name)
    private var customers: [Customer]

    @State private var selectedCustomer: Customer?

    @State private var invoiceDate = Date()

    @State private var dueDate = Calendar.current.date(
        byAdding: .day,
        value: 7,
        to: Date()
    ) ?? Date()

    @State private var notes = ""

    @State private var itemDescription = ""
    @State private var quantity = "1"
    @State private var unitPrice = ""

    @State private var items: [InvoiceItem] = []

    private var subtotal: Double {
        items.reduce(0) { $0 + $1.lineTotal }
    }

    var body: some View {

        NavigationStack {

            Form {

                Section("Customer") {

                    Picker("Select Customer", selection: $selectedCustomer) {

                        Text("Select a customer")
                            .tag(nil as Customer?)

                        ForEach(customers) { customer in

                            Text(customer.name)
                                .tag(customer as Customer?)
                        }
                    }
                }

                Section("Invoice Details") {

                    DatePicker(
                        "Invoice Date",
                        selection: $invoiceDate,
                        displayedComponents: .date
                    )

                    DatePicker(
                        "Due Date",
                        selection: $dueDate,
                        in: invoiceDate...,
                        displayedComponents: .date
                    )
                }

                Section("Add Items / Services") {

                    TextField("Description", text: $itemDescription)

                    TextField("Quantity", text: $quantity)
                        .keyboardType(.decimalPad)

                    TextField("Unit Price (£)", text: $unitPrice)
                        .keyboardType(.decimalPad)

                    Button("Add Item") {
                        addItem()
                    }
                    .disabled(
                        itemDescription.isEmpty ||
                        (Double(quantity) ?? 0) <= 0 ||
                        (Double(unitPrice) ?? -1) < 0
                    )
                }

                Section("Invoice Items") {

                    if items.isEmpty {

                        Text("No items added yet")
                            .foregroundStyle(.secondary)

                    } else {

                        ForEach(items) { item in

                            HStack {

                                VStack(alignment: .leading) {

                                    Text(item.itemDescription)

                                    Text("\(item.quantity, specifier: "%.2f") × £\(item.unitPrice, specifier: "%.2f")")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Text("£\(item.lineTotal, specifier: "%.2f")")
                            }
                        }
                        .onDelete { offsets in
                            items.remove(atOffsets: offsets)
                        }
                    }
                }

                Section("Notes") {

                    TextField("Additional notes", text: $notes)
                }

                Section("Total") {

                    HStack {

                        Text("Subtotal")

                        Spacer()

                        Text("£\(subtotal, specifier: "%.2f")")
                            .fontWeight(.semibold)
                    }

                    HStack {

                        Text("Total")

                        Spacer()

                        Text("£\(subtotal, specifier: "%.2f")")
                            .font(.title3)
                            .fontWeight(.bold)
                    }
                }
            }
            .navigationTitle("New Invoice")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItem(placement: .cancellationAction) {

                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {

                    Button("Save") {
                        saveInvoice()
                    }
                    .disabled(selectedCustomer == nil || items.isEmpty)
                }
            }
        }
    }

    private func addItem() {

        guard let itemQuantity = Double(quantity),
              let price = Double(unitPrice),
              itemQuantity > 0,
              price >= 0 else {
            return
        }

        let item = InvoiceItem(
            itemDescription: itemDescription,
            quantity: itemQuantity,
            unitPrice: price
        )

        items.append(item)

        itemDescription = ""
        quantity = "1"
        unitPrice = ""
    }

    private func saveInvoice() {

        guard let customer = selectedCustomer else {
            return
        }

        let invoice = Invoice(
            invoiceNumber: UUID().uuidString,
            dateCreated: invoiceDate,
            dueDate: dueDate,
            discount: 0,
            notes: notes,
            statusRawValue: InvoiceStatus.unpaid.rawValue,
            customer: customer,
            items: items
        )

        modelContext.insert(invoice)

        dismiss()
    }
}
