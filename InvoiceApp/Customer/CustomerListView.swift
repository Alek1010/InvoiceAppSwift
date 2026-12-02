//
//  CustomerListView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import SwiftData

struct CustomerListView: View {

    @Environment(\.modelContext) private var modelContext

    @Query(sort: \Customer.name)
    private var customers: [Customer]

    @State private var showingAddCustomer = false

    var body: some View {

        NavigationStack {

            List {

                ForEach(customers) { customer in

                    VStack(alignment: .leading, spacing: 5) {

                        Text(customer.name)
                            .font(.headline)

                        Text(customer.email)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        Text(customer.phone)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteCustomers)
            }
            .navigationTitle("Customers")
            .toolbar {

                ToolbarItem(placement: .topBarTrailing) {

                    Button {
                        showingAddCustomer = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddCustomer) {
                AddCustomerView()
            }
        }
    }

    private func deleteCustomers(at offsets: IndexSet) {

        for index in offsets {
            modelContext.delete(customers[index])
        }
    }
}

struct AddCustomerView: View {

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name = ""
    @State private var address = ""
    @State private var email = ""
    @State private var phone = ""

    var body: some View {

        NavigationStack {

            Form {

                Section("Customer Details") {

                    TextField("Full Name", text: $name)

                    TextField("Address", text: $address)

                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle("New Customer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveCustomer()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }

    private func saveCustomer() {

        let customer = Customer(
            name: name,
            address: address,
            email: email,
            phone: phone
        )

        modelContext.insert(customer)

        dismiss()
    }
}
