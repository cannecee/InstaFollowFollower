import SwiftUI

struct AuthView: View {
    @ObservedObject var viewModel: InstagramDashboardViewModel

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Official Instagram API")
                        .font(.largeTitle.bold())

                    Text("This iOS version is designed around an App Store-friendlier official API flow instead of browser cookies or private web endpoints.")
                        .font(.body)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Label("Uses OAuth login with `ASWebAuthenticationSession`", systemImage: "lock.shield")
                    Label("Stores the access token securely in the Keychain", systemImage: "key.horizontal")
                    Label("Focuses on supported profile and media data", systemImage: "person.crop.rectangle.stack")
                }
                .font(.subheadline)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Important Limits")
                        .font(.headline)

                    Text("The original “who doesn’t follow me back” feature is intentionally not carried over here. Official Instagram APIs do not provide the same personal follower/following comparison flow as the old browser script.")
                        .foregroundStyle(.secondary)

                    Text("This starter is aimed at supported professional account flows. You may need to adjust the scopes, fields, and token exchange setup to match your exact Meta app configuration.")
                        .foregroundStyle(.secondary)
                }
                .padding()
                .background(.orange.opacity(0.12), in: RoundedRectangle(cornerRadius: 16, style: .continuous))

                Button {
                    Task {
                        await viewModel.connect()
                    }
                } label: {
                    HStack {
                        if viewModel.isLoading {
                            ProgressView()
                                .tint(.white)
                        }
                        Text(viewModel.isLoading ? "Connecting..." : "Connect Instagram")
                            .fontWeight(.semibold)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .foregroundStyle(.white)
                }
                .disabled(viewModel.isLoading)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Setup Checklist")
                        .font(.headline)

                    Text("1. Create a Meta app and enable the current official Instagram login/API flow.")
                    Text("2. Put your client ID and redirect URI into `Info.plist`.")
                    Text("3. Keep token exchange on-device only if your Meta configuration supports PKCE-only public clients.")
                    Text("4. If your app requires a client secret, move token exchange to your backend.")
                }
                .font(.footnote)
                .foregroundStyle(.secondary)
            }
            .padding(24)
        }
    }
}
