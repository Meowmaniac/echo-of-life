//
//  ReflectionEditView.swift
//  EchoOfLife
//
//  Created by Kateryna Pavlova on 15/10/2026.
//

import SwiftUI

struct ReflectionEditView: View {
    @Environment(\.dismiss) private var dismiss
    let viewModel: ReflectionViewModel
    
    @Bindable var reflection: Reflection
    
    @State private var text: String
    @State private var isPeriod: Bool
    @State private var periodStart: Date
    @State private var period: ReflectionPeriod
    @State private var error: DataError?
    
    init(viewModel: ReflectionViewModel, reflection: Reflection) {
        self.viewModel = viewModel
        self.reflection = reflection
        
        _text = State(initialValue: reflection.text)
        _isPeriod = State(initialValue: reflection.periodStart != nil)
        _periodStart = State(initialValue: reflection.periodStart ?? Date())
        _period = State(initialValue: reflection.period ?? .day)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Reflection") {
                    TextField("", text: $text)
                }
                Toggle("Select period", isOn: $isPeriod)
                if isPeriod {
                    Section("Date") {
                        DatePicker("Period start", selection: $periodStart, displayedComponents: .date)
                        Picker("Period", selection: $period) {
                            ForEach(
                                [ReflectionPeriod.day,
                                 .month,
                                 .year],
                                id: \.self
                            ) { period in
                                Text(period.rawValue.capitalized)
                                    .tag(period)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Edit Reflection")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        reflection.text = text
                        reflection.periodStart = isPeriod ? periodStart : nil
                        reflection.period = isPeriod ? period : nil
                        
                        do {
                            try viewModel.saveReflection(reflection)
                            dismiss()
                        } catch {
                            self.error = error as? DataError
                        }
                    }
                }
            }
            .errorAlert(error: $error)
        }
    }
}

#Preview {
    ReflectionEditView(
        viewModel: PreviewData.reflectionViewModel,
        reflection: PreviewData.reflection
    )
}
