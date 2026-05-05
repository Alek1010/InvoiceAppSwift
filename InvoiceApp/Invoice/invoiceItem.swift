//
//  invoiceItem.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//
import Foundation
import SwiftData

@Model
class InvoiceItem{
    
    var itemDescription: String
    var quantity: Double
    var unitPrice: Double
    
    var lineTotal: Double {
        quantity * unitPrice
    }
    
    init(itemDescription: String, quantity: Double, unitPrice: Double) {
        self.itemDescription = itemDescription
        self.quantity = quantity
        self.unitPrice = unitPrice
    }
    
}
