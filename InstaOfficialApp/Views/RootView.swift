import SwiftUI

struct RootView: View {
    @ObservedObject var viewModel: InstagramDashboardViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isAuthenticated {
                    DashboardView(viewModel: viewModel)
                } else {
                    AuthView(viewModel: viewModel)
                }
            }
            .navigationTitle("Instagram Snapshot")
        }
        .task {
            await viewModel.restoreSessionIfPossible()
        }
        .alert("Error", isPresented: Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }
}
