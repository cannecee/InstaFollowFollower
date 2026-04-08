# InstaOfficialApp

This repository now contains two different directions:

- `index.html`: the original browser-script prototype that compares followers and following using Instagram web session data.
- `InstaOfficialApp/`: a new iOS starter that moves toward an App Store-friendlier official OAuth/API integration.

## Why the iOS app is different

The original HTML tool depends on browser cookies and undocumented Instagram web endpoints. That approach is fragile and is a poor fit for App Store review.

The iOS app instead uses:

- `ASWebAuthenticationSession` for OAuth login
- `Keychain` storage for the access token
- A configurable API client for supported profile/media endpoints

## Important product constraint

This app does **not** implement the original "non-followers" feature.

That is intentional. Official Instagram APIs do not expose the same personal follower/following comparison flow that the browser script relied on. The app is reframed as an account snapshot app for supported account types and approved scopes.

## Setup

1. Open `InstaOfficialApp.xcodeproj` in Xcode.
2. Edit `InstaOfficialApp/Info.plist`.
3. Replace:
   - `YOUR_INSTAGRAM_CLIENT_ID`
   - `INSTAGRAM_REDIRECT_URI`
   - `INSTAGRAM_SCOPES`
   - Any field lists or endpoints required by your Meta app configuration
4. Make sure your redirect URI scheme matches `CFBundleURLSchemes`.
5. If your Instagram/Meta app requires a client secret for code exchange, move token exchange to a backend instead of keeping it in the iOS app.

## Files to review first

- `InstaOfficialApp/Services/InstagramAuthService.swift`
- `InstaOfficialApp/Services/InstagramAPIClient.swift`
- `InstaOfficialApp/ViewModels/InstagramDashboardViewModel.swift`
- `InstaOfficialApp/Views/AuthView.swift`

## Build

Run from this folder:

```bash
xcodebuild -project InstaOfficialApp.xcodeproj -scheme InstaOfficialApp -sdk iphonesimulator -configuration Debug build
```
