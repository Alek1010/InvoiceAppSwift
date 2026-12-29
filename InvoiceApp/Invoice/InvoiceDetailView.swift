//
//  InvoiceDetailView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import SwiftUI
import SwiftData
import QuickLook
import UIKit
import MessageUI

struct InvoiceDetailView: View {

    @Bindable var invoice: Invoice

    @Query private var profiles: [BusinessProfile]

    @State private var pdfURL: URL?
    @State private var showingMailComposer = false
    @State private var mailError = ""
    @State private var showingMailError = false
    @State private var mailPDFURL: URL?
    
    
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
        
        .toolbar {
            ToolbarItemGroup(placement: .topBarTrailing) {
                
                Button {
                    generatePDF()
                } label: {
                    Image(systemName: "doc.richtext")
                }
                
                Button {
                    emailInvoice()
                } label: {
                    Image(systemName: "envelope")
                }
            }
        }
        .quickLookPreview($pdfURL)
        .sheet(isPresented: $showingMailComposer) {
            if let mailPDFURL = mailPDFURL {
                MailView(
                    pdfURL: mailPDFURL,
                    recipient: invoice.customer?.email ?? "",
                    bcc: profiles.first?.email ?? "",
                    subject: "Invoice \(invoice.invoiceNumber)",
                    message: """
                    Hello \(invoice.customer?.name ?? ""),
                    
                    Please find attached your invoice \(invoice.invoiceNumber).
                    
                    Thank you for your business.
                    
                    Kind regards,
                    \(profiles.first?.businessName ?? "")
                    """
                )
            }
        }
        .alert("Unable to Email Invoice", isPresented: $showingMailError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(mailError)
        }
        
    }
    
    
    private func generatePDF() {
        let profile = profiles.first

        let pdfView = InvoicePDFView(
            invoice: invoice,
            profile: profile
        )

        let renderer = ImageRenderer(content: pdfView)
        renderer.scale = 1

        let pageSize = CGSize(width: 595, height: 842)

        let pdfRenderer = UIGraphicsPDFRenderer(
            bounds: CGRect(origin: .zero, size: pageSize)
        )

        let data = pdfRenderer.pdfData { context in
            context.beginPage()

            renderer.render { size, renderInContext in
                context.cgContext.translateBy(x: 0, y: pageSize.height)
                context.cgContext.scaleBy(x: 1, y: -1)

                renderInContext(context.cgContext)
            }
        }

        let fileName = "Invoice-\(invoice.invoiceNumber).pdf"

        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(fileName)

        do {
            try data.write(to: url)
            pdfURL = url
        } catch {
            print("PDF generation failed: \(error)")
        }
    }
        
        
private func emailInvoice() {

        guard MFMailComposeViewController.canSendMail() else {
            mailError = "Please make sure an email account is configured in Apple Mail."
            showingMailError = true
            return
        }

            guard let customerEmail = invoice.customer?.email,
                  !customerEmail.isEmpty else {
                mailError = "This customer does not have an email address saved."
                showingMailError = true
                return
            }

            let profile = profiles.first

            let pdfView = InvoicePDFView(
                invoice: invoice,
                profile: profile
            )

            let renderer = ImageRenderer(content: pdfView)
            renderer.scale = 1

            let pageSize = CGSize(width: 595, height: 842)

            let pdfRenderer = UIGraphicsPDFRenderer(
                bounds: CGRect(origin: .zero, size: pageSize)
            )

            let data = pdfRenderer.pdfData { context in
                context.beginPage()

                renderer.render { size, renderInContext in
                    context.cgContext.translateBy(x: 0, y: pageSize.height)
                    context.cgContext.scaleBy(x: 1, y: -1)

                    renderInContext(context.cgContext)
                }
            }

            let url = FileManager.default.temporaryDirectory
                .appendingPathComponent("Invoice-\(invoice.invoiceNumber).pdf")

            do {
                try data.write(to: url)
                mailPDFURL = url
                showingMailComposer = true
            } catch {
                mailError = "There was a problem generating the invoice PDF."
                showingMailError = true
            }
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
