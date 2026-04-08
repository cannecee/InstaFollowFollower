import Foundation

@MainActor
final class InstagramDashboardViewModel: ObservableObject {
    @Published var profile: InstagramProfile?
    @Published var mediaItems: [InstagramMediaItem] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let configuration = InstagramAPIConfiguration.current
    private let tokenStore = KeychainTokenStore()
    private lazy var authService = InstagramAuthService(configuration: configuration)

    var isAuthenticated: Bool {
        tokenStore.accessToken != nil
    }

    func restoreSessionIfPossible() async {
        guard isAuthenticated else { return }
        await refresh()
    }

    func connect() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let token = try await authService.authorize()
            tokenStore.accessToken = token
            await refresh()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func refresh() async {
        guard let token = tokenStore.accessToken else { return }

        isLoading = true
        defer { isLoading = false }

        do {
            let client = InstagramAPIClient(configuration: configuration, accessToken: token)
            async let profileTask = client.fetchProfile()
            async let mediaTask = client.fetchRecentMedia()

            profile = try await profileTask
            mediaItems = try await mediaTask
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func disconnect() {
        tokenStore.accessToken = nil
        profile = nil
        mediaItems = []
    }
}
