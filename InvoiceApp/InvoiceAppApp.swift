//
//  InvoiceAppApp.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//

import SwiftUI
import SwiftData

@main
struct InvoiceAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [
            Invoice.self,
            InvoiceItem.self,
            Customer.self,
            BusinessProfile.self
        ])
    }
}
