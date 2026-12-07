import SwiftUI

struct SettingsView: View {
    @Bindable var viewModel: ViewModel

    var body: some View {
        Form {
            Picker("Items", selection: $viewModel.itemCount) {
                ForEach([500, 1_000, 2_000, 5_000, 10_000, 20_000], id: \.self) { count in
                    Text(count, format: .number)
                }
            }
            Toggle("Headers", isOn: $viewModel.showsHeaders)
            Picker("Items per header", selection: $viewModel.itemsPerHeader) {
                ForEach(Array(1...10), id: \.self) { count in
                    Text(count, format: .number)
                }
            }
            .disabled(!viewModel.showsHeaders)
        }
        .formStyle(.grouped)
        .navigationTitle("Settings")
    }
}
