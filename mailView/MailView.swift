//
//  MailView.swift
//  InvoiceApp
//
//  Created by Aleksandar Mihaylov on 29/12/2026.
//

import SwiftUI
import MessageUI

struct MailView: UIViewControllerRepresentable {

    let pdfURL: URL
    let recipient: String
    let bcc: String
    let subject: String
    let message: String

    @Environment(\.dismiss) private var dismiss

    func makeUIViewController(context: Context) -> MFMailComposeViewController {

        let mail = MFMailComposeViewController()

        mail.setToRecipients([recipient])

        if !bcc.isEmpty {
            mail.setBccRecipients([bcc])
        }

        mail.setSubject(subject)
        mail.setMessageBody(message, isHTML: false)

        if let pdfData = try? Data(contentsOf: pdfURL) {
            mail.addAttachmentData(
                pdfData,
                mimeType: "application/pdf",
                fileName: pdfURL.lastPathComponent
            )
        }

        mail.mailComposeDelegate = context.coordinator

        return mail
    }

    func updateUIViewController(
        _ controller: MFMailComposeViewController,
        context: Context
    ) { }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, MFMailComposeViewControllerDelegate {

        let parent: MailView

        init(_ parent: MailView) {
            self.parent = parent
        }

        func mailComposeController(
            _ controller: MFMailComposeViewController,
            didFinishWith result: MFMailComposeResult,
            error: Error?
        ) {
            parent.dismiss()
        }
    }
}
