//
//  InvoiceListView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 09/05/2026.
//

import SwiftUI
import SwiftData

struct InvoiceListView: View {
    @Environment(\.modelContext) var modelContext
    @Query private var invoices: [Invoice]
    
    var body: some View {
        NavigationStack{
            List{
                ForEach(invoices) {invoice in
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Invoice #\(invoice.invoiceNumber)").font(.headline)
                        
                        Text(invoice.customer?.name ?? "No customer")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        
                        Text("Total: £\(invoice.total, specifier: "%.2f")")
                            .font(.subheadline)
                        
                        Text(invoice.status.rawValue)
                            .font(.caption)
                            .foregroundStyle(.blue)
                    }
                    .padding(.vertical, 4)
                }
                .onDelete(perform: deleteInvoices)
            }
            .navigationTitle("Invoices")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        addSampleInvoice()
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
    
    private func addSampleInvoice(){
        let item = InvoiceItem(
            itemDescription: "webDesign",
            quantity: 1,
            unitPrice: 500
        )
        
        let invoice = Invoice(
            invoiceNumber: "\(invoices.count + 1)", dateCreated: Date(), dueDate: Date()+7, discount: 0, notes: "thank you", statusRawValue: InvoiceStatus.unpaid.rawValue, items: [item]
        )
        modelContext.insert(invoice)
    }
    
    private func deleteInvoices(at offsets: IndexSet){
        for index in offsets{
            modelContext.delete(invoices[index])
        }
    }
}

