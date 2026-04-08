import SwiftUI

struct DashboardView: View {
    @ObservedObject var viewModel: InstagramDashboardViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if let profile = viewModel.profile {
                    profileCard(profile)
                }

                if !viewModel.mediaItems.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Recent Media")
                            .font(.title3.bold())

                        ForEach(viewModel.mediaItems) { item in
                            Link(destination: item.permalinkURL) {
                                VStack(alignment: .leading, spacing: 8) {
                                    HStack {
                                        Text(item.mediaType)
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(.secondary)
                                        Spacer()
                                        Text(item.timestamp.formatted(date: .abbreviated, time: .shortened))
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }

                                    Text(item.caption?.isEmpty == false ? item.caption! : "No caption")
                                        .font(.body)
                                        .foregroundStyle(.primary)
                                        .multilineTextAlignment(.leading)
                                }
                                .padding()
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("Why this app is different")
                        .font(.headline)
                    Text("This project now uses an official OAuth/API pattern. It avoids browser cookie scraping and private web calls, which makes it much more suitable for App Store review and long-term maintenance.")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.green.opacity(0.12), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                Button("Refresh Data") {
                    Task {
                        await viewModel.refresh()
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Disconnect") {
                    viewModel.disconnect()
                }
                .buttonStyle(.bordered)
            }
            .padding(24)
        }
        .overlay {
            if viewModel.isLoading {
                ProgressView("Loading...")
                    .padding()
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
        }
    }

    private func profileCard(_ profile: InstagramProfile) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(profile.displayName)
                .font(.largeTitle.bold())

            Text("@\(profile.username)")
                .font(.headline)
                .foregroundStyle(.secondary)

            if let biography = profile.biography, !biography.isEmpty {
                Text(biography)
                    .font(.body)
            }

            HStack(spacing: 16) {
                stat("Followers", value: profile.followersCount)
                stat("Following", value: profile.followsCount)
                stat("Media", value: profile.mediaCount)
            }

            if let website = profile.websiteURL {
                Link(website.absoluteString, destination: website)
                    .font(.footnote)
            }
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private func stat(_ title: String, value: Int?) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value.map(String.init) ?? "—")
                .font(.title2.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
