//
//  InvoicePDFView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import UIKit

struct InvoicePDFView: View {

    let invoice: Invoice
    let profile: BusinessProfile?

    var body: some View {

        VStack(alignment: .leading, spacing: 22) {

            // Business details
            VStack(alignment: .leading, spacing: 5) {

                Text(profile?.businessName ?? "Business Name")
                    .font(.system(size: 26, weight: .bold))

                Text(profile?.address ?? "")
                Text(profile?.email ?? "")
                Text(profile?.phone ?? "")
            }

            Divider()

            // Invoice heading
            HStack {

                VStack(alignment: .leading) {
                    Text("INVOICE")
                        .font(.system(size: 30, weight: .bold))

                    Text("Invoice #\(invoice.invoiceNumber)")
                        .foregroundStyle(.secondary)
                }

                Spacer()

                VStack(alignment: .trailing) {
                    Text("Date Issued")
                        .foregroundStyle(.secondary)

                    Text(invoice.dateCreated.formatted(date: .abbreviated, time: .omitted))

                    Text("Due Date")
                        .foregroundStyle(.secondary)

                    Text(invoice.dueDate.formatted(date: .abbreviated, time: .omitted))
                }
                .font(.system(size: 12))
            }

            // Customer details
            VStack(alignment: .leading, spacing: 5) {

                Text("BILL TO")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundStyle(.secondary)

                Text(invoice.customer?.name ?? "No customer")
                    .fontWeight(.bold)

                Text(invoice.customer?.address ?? "")
                Text(invoice.customer?.email ?? "")
                Text(invoice.customer?.phone ?? "")
            }

            Divider()

            // Invoice items
            VStack(spacing: 12) {

                HStack {
                    Text("Description")
                    Spacer()
                    Text("Qty")
                    Spacer()
                    Text("Unit Price")
                    Spacer()
                    Text("Total")
                }
                .font(.system(size: 11, weight: .bold))

                ForEach(invoice.items) { item in

                    HStack {

                        Text(item.itemDescription)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Text(item.quantity.formatted())
                            .frame(width: 35, alignment: .trailing)

                        Text(item.unitPrice.formatted(.currency(code: "GBP")))
                            .frame(width: 85, alignment: .trailing)

                        Text(item.lineTotal.formatted(.currency(code: "GBP")))
                            .frame(width: 85, alignment: .trailing)
                    }
                    .font(.system(size: 11))
                }
            }

            Divider()

            // Totals
            VStack(alignment: .trailing, spacing: 8) {

                HStack {
                    Text("Subtotal")
                    Spacer()
                    Text(invoice.subtotal.formatted(.currency(code: "GBP")))
                }

                if invoice.discount > 0 {

                    HStack {
                        Text("Discount")
                        Spacer()
                        Text(invoice.discount.formatted(.currency(code: "GBP")))
                    }
                }

                HStack {
                    Text("TOTAL DUE")
                        .fontWeight(.bold)

                    Spacer()

                    Text(invoice.total.formatted(.currency(code: "GBP")))
                        .font(.system(size: 20, weight: .bold))
                }
            }

            if !invoice.notes.isEmpty {

                VStack(alignment: .leading, spacing: 5) {
                    Text("Notes")
                        .fontWeight(.bold)

                    Text(invoice.notes)
                }
            }

            Spacer(minLength: 10)

            Divider()

            // Bank details
            VStack(alignment: .leading, spacing: 5) {

                Text("PAYMENT DETAILS")
                    .font(.system(size: 12, weight: .bold))

                Text("Bank: \(profile?.bankName ?? "")")
                Text("Account Name: \(profile?.accountName ?? "")")
                Text("Sort Code: \(profile?.sortCode ?? "")")
                Text("Account Number: \(profile?.accountNumber ?? "")")
            }
            .font(.system(size: 11))

            Text("Thank you for your business!")
                .font(.system(size: 12, weight: .medium))
                .frame(maxWidth: .infinity)
                .padding(.top, 10)
        }
        .padding(40)
        .frame(width: 595, height: 842)
        .background(.white)
        .foregroundStyle(.black)
    }
}

// Allows the generated PDF to be shared
struct ActivityView: UIViewControllerRepresentable {

    let activityItems: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {

        UIActivityViewController(
            activityItems: activityItems,
            applicationActivities: nil
        )
    }

    func updateUIViewController(
        _ controller: UIActivityViewController,
        context: Context
    ) { }
}
