import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()

    var body: some View {
        #if os(macOS)
            NavigationSplitView {
                SettingsView(viewModel: viewModel)
            } detail: {
                list
            }
        #else
            NavigationStack {
                list
                    .toolbar {
                        ToolbarItem {
                            Button("Settings", systemImage: "gear") {
                                viewModel.showsSettings = true
                            }
                        }
                    }
                    .sheet(isPresented: $viewModel.showsSettings) {
                        NavigationStack {
                            SettingsView(viewModel: viewModel)
                                .navigationBarTitleDisplayMode(.inline)
                                .toolbar {
                                    ToolbarItem(placement: .primaryAction) {
                                        Button(role: .close) {
                                            viewModel.showsSettings = false
                                        }
                                    }
                                }
                        }
                    }
            }
        #endif
    }

    private var list: some View {
        List(selection: $viewModel.selection) {
            ForEach(viewModel.sections) { section in
                Section {
                    ForEach(section.items, id: \.self) { item in
                        Text("Item \(item)")
                    }
                } header: {
                    section.title.map { Text($0) }
                }
            }
        }
        .listStyle(.plain)
        .navigationTitle("Items")
        .toolbar {
            ToolbarItem {
                Button("Reverse Order", systemImage: "arrow.up.arrow.down") {
                    viewModel.isReversed.toggle()
                }
            }
        }
    }
}
