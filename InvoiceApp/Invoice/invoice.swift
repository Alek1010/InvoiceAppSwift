//
//  invoice.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//

import Foundation
import SwiftData

@Model
class Invoice{
    var invoiceNumber: String
    var dateCreated: Date
    var dueDate: Date
    var taxRate: Double?
    var discount: Double
    var notes: String
    var statusRawValue:String
    
    @Relationship
    var customer: Customer?
    
    @Relationship(deleteRule: .cascade)
    var items: [InvoiceItem]
    
    var status: InvoiceStatus {
        get{
            InvoiceStatus(rawValue: statusRawValue) ?? .draft
        }
        set{
            statusRawValue = newValue.rawValue
        }
        
    }
    
    var subtotal: Double{
        items.reduce(0, {$0 + $1.lineTotal})
    }
    
    var taxAmount: Double{
        subtotal * (taxRate ?? 0)
    }
    
    var total: Double{
        subtotal + taxAmount - discount
    }
    
    init(
        invoiceNumber: String,
        dateCreated: Date,
        dueDate: Date,
        taxRate: Double? = nil,
        discount: Double,
        notes: String,
        statusRawValue: String,
        customer: Customer? = nil,
        items: [InvoiceItem])
    {
        self.invoiceNumber = invoiceNumber
        self.dateCreated = dateCreated
        self.dueDate = dueDate
        self.taxRate = taxRate
        self.discount = discount
        self.notes = notes
        self.statusRawValue = statusRawValue
        self.customer = customer
        self.items = items
    }
}
