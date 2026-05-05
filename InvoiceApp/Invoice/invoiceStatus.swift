//
//  invoiceStatus.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//

import Foundation

enum InvoiceStatus: String, Codable, CaseIterable{
    case draft = "draft"
    case unpaid = "unpaid"
    case paid = "paid"
    case overdue = "overdue"
}
