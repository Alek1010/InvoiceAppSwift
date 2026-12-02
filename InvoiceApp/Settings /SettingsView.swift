//
//  SettingsView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import SwiftData

struct SettingsView: View {

    @Environment(\.modelContext) private var modelContext

    @Query private var profiles: [BusinessProfile]

    @State private var businessName = ""
    @State private var address = ""
    @State private var email = ""
    @State private var phone = ""

    @State private var bankName = ""
    @State private var accountName = ""
    @State private var sortCode = ""
    @State private var accountNumber = ""

    @State private var paymentTerms = 7

    @State private var showingSavedMessage = false

    var body: some View {

        NavigationStack {

            Form {

                Section("Business Details") {

                    TextField("Business Name", text: $businessName)

                    TextField("Business Address", text: $address)

                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)

                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                }

                Section("Bank Details") {

                    TextField("Bank Name", text: $bankName)

                    TextField("Account Name", text: $accountName)

                    TextField("Sort Code", text: $sortCode)

                    TextField("Account Number", text: $accountNumber)
                        .keyboardType(.numberPad)
                }

                Section("Payment Terms") {

                    Picker("Default Due Date", selection: $paymentTerms) {

                        Text("7 Days").tag(7)
                        Text("14 Days").tag(14)
                        Text("30 Days").tag(30)
                    }
                }

                Section {

                    Button("Save Settings") {
                        saveSettings()
                    }
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle("Business Settings")
            .onAppear {
                loadSettings()
            }
            .alert("Settings Saved", isPresented: $showingSavedMessage) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your business details have been saved.")
            }
        }
    }

    private func loadSettings() {

        guard let profile = profiles.first else {
            return
        }

        businessName = profile.businessName
        address = profile.address
        email = profile.email
        phone = profile.phone

        bankName = profile.bankName
        accountName = profile.accountName
        sortCode = profile.sortCode
        accountNumber = profile.accountNumber

        paymentTerms = profile.paymentTerms
    }

    private func saveSettings() {

        let profile: BusinessProfile

        if let existingProfile = profiles.first {

            profile = existingProfile

        } else {

            profile = BusinessProfile()
            modelContext.insert(profile)
        }

        profile.businessName = businessName
        profile.address = address
        profile.email = email
        profile.phone = phone

        profile.bankName = bankName
        profile.accountName = accountName
        profile.sortCode = sortCode
        profile.accountNumber = accountNumber

        profile.paymentTerms = paymentTerms

        do {
            try modelContext.save()
            showingSavedMessage = true
        } catch {
            print("Error saving settings: \(error)")
        }
    }
}
