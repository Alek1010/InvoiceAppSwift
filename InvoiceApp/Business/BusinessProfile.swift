//
//  BusinessProfile.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 02/12/2026.
//


import Foundation
import SwiftData

@Model
class BusinessProfile {

    var businessName: String
    var address: String
    var email: String
    var phone: String
    var logoData: Data?
    var bankName: String
    var accountName: String
    var sortCode: String
    var accountNumber: String

    var paymentTerms: Int

    init(
        businessName: String = "",
        address: String = "",
        email: String = "",
        phone: String = "",
        bankName: String = "",
        accountName: String = "",
        sortCode: String = "",
        accountNumber: String = "",
        paymentTerms: Int = 7
        
    ) {
        self.businessName = businessName
        self.address = address
        self.email = email
        self.phone = phone
        self.bankName = bankName
        self.accountName = accountName
        self.sortCode = sortCode
        self.accountNumber = accountNumber
        self.paymentTerms = paymentTerms
        self.logoData = logoData
    }
}
