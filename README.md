# Pacerr

Pacerr is an iPhone running app that shows how many feet ahead of or behind your target pace you are. Set a pace in minutes per mile and start a run. A positive number means you’re ahead, a negative number means you’re behind, and zero means you’re on target.

When you end the run, Pacerr shows distance, elapsed time, average pace, and target pace. It prepares GPS while the app is open and uses precise location during the run, including while the screen is locked. Location is processed on your iPhone.

## Run in Simulator

Open `Pacerr.xcodeproj` in Xcode, select an iPhone simulator running iOS 17 or later, and press **⌘R**. To try live feedback, feed the booted simulator a moving route from Terminal:

```sh
xcrun simctl location booted run 'City Run'
```

When Pacerr opens, allow location access while using the app and leave **Precise Location** on. Tap **Start Run** once access is granted.

## Run on an iPhone

Connect an iPhone running iOS 17 or later with Developer Mode enabled. Create `Config/Signing.local.xcconfig` with your team ID and a development bundle ID your team can register:

```xcconfig
DEVELOPMENT_TEAM[sdk=iphoneos*] = YOUR_TEAM_ID
PACERR_DEBUG_DEVICE_BUNDLE_ID = com.yourname.pacerr.dev
```

The local signing file is ignored by Git. Sign in to your Apple Account in Xcode, select your iPhone as the run destination, and press **⌘R**.

## Development

App contributions follow the OpenSpec workflow. Before editing app code, create or reuse a change in `openspec/changes/` and define the scope, expected behavior, and tasks. See [AGENTS.md](AGENTS.md) for the contribution workflow.

Run all unit tests with `swift test`. GitHub Actions runs the same suite on every push to `main` and every pull request. CI also builds the iOS app for Simulator and enables complete Swift concurrency checking with compiler warnings treated as errors.

Run `Scripts/test-simulator.sh` with the iOS 26.5 Simulator runtime to verify first-run location permission, pace feedback on a simulated route, and the run summary. CI also validates the privacy manifest and location settings in the built app bundle.

Run `swiftformat . --lint --strict`, `swiftlint lint --strict`, and `actionlint` locally to check formatting, Swift lint, and GitHub Actions workflows. CI pins the tool versions in [the workflow](.github/workflows/ci.yml) and runs SwiftLint’s compiler-backed analysis against clean builds. [The SwiftLint configuration](.swiftlint.yml) lists rule exceptions for SwiftFormat, SwiftUI, and XCTest.

CI validates live specs and active changes with `openspec validate --all --strict --no-interactive` and checks archived tasks with `openspec validate --archived --no-interactive`. See the [OpenSpec behavior spec](openspec/specs/run-pace-feedback/spec.md) for the app’s requirements.

The [security workflow](.github/workflows/security.yml) runs Gitleaks, zizmor, and Swift CodeQL, and reviews dependency changes on pull requests. To scan staged changes locally, install Gitleaks and run `git config --local core.hooksPath .githooks`.

## License

[MIT](LICENSE)
