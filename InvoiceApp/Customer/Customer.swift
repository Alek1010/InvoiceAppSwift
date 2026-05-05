//
//  Customer.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//

import Foundation
import SwiftData

@Model
class Customer {
    var name: String
    var address: String
    var email: String
    var phone: String

    init(name: String, address: String, email: String, phone: String) {
        self.name = name
        self.address = address
        self.email = email
        self.phone = phone
    }
}
