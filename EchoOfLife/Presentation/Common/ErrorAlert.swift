//
//  ErrorAlert.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 11/12/2026.
//

import SwiftUI

extension View {
    /// Shows an alert while there is an error, and clears the error when the alert is closed.
    func errorAlert(error: Binding<DataError?>) -> some View {
        alert(isPresented: .constant(error.wrappedValue != nil), error: error.wrappedValue) {
            Button("OK") {
                error.wrappedValue = nil
            }
        }
    }
}
