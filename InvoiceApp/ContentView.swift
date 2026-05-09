//
//  ContentView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 05/05/2026.
//

import SwiftUI


struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                NavigationLink {
                    InvoiceListView()
                } label: {
                    Label("Invoices", systemImage: "doc.text")
                        .font(.title2)
                }

                NavigationLink {
                    Text("Customers View")
                } label: {
                    Label("Customers", systemImage: "person.2")
                        .font(.title2)
                }

                NavigationLink {
                    Text("Settings View")
                } label: {
                    Label("Settings", systemImage: "gear")
                        .font(.title2)
                }
            }
            .navigationTitle("Invoice App")
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
