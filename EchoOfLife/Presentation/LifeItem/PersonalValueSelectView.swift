//
//  PersonalValueSelectView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 08/10/2026.
//

import SwiftUI

struct PersonalValueSelectView: View {
    let personalValues: [PersonalValue]
    @Binding var selectedPersonalValues: [PersonalValue]

    var body: some View {
        List(personalValues, id: \.id) { personalValue in
            Button {
                toggle(personalValue)
            } label: {
                HStack {
                    Text(personalValue.name)

                    Spacer()

                    if selectedPersonalValues.contains(where: { $0.id == personalValue.id }) {
                        Image(systemName: "checkmark")
                            .foregroundStyle(.tint)
                    }
                }
            }
            .foregroundStyle(.primary)
        }
        .navigationTitle("Values")
    }

    private func toggle(_ personalValue: PersonalValue) {
        if let index = selectedPersonalValues.firstIndex(where: { $0.id == personalValue.id }) {
            selectedPersonalValues.remove(at: index)
        } else {
            selectedPersonalValues.append(personalValue)
        }
    }
}

#Preview {
    @Previewable @State var selectedPersonalValues: [PersonalValue] = [PreviewData.personalValue]

    NavigationStack {
        PersonalValueSelectView(
            personalValues: PreviewData.personalValues,
            selectedPersonalValues: $selectedPersonalValues
        )
    }
}
