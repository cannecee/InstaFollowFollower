import SwiftUI

@main
struct InstaOfficialApp: App {
    @StateObject private var viewModel = InstagramDashboardViewModel()

    var body: some Scene {
        WindowGroup {
            RootView(viewModel: viewModel)
        }
    }
}
