# Pacerr

Pacerr is an iPhone running app that shows how many feet ahead of or behind your target pace you are. Set a pace in minutes per mile and start a run. A positive number means you’re ahead, a negative number means you’re behind, and zero means you’re on target.

When you end the run, Pacerr shows distance, elapsed time, average pace, and target pace. It uses precise location during the run, including while the screen is locked, and processes it on your iPhone.

## Run in Simulator

Open `Pacerr.xcodeproj` in Xcode, select an iPhone simulator running iOS 17 or later, and press **⌘R**. To try live feedback, feed the booted simulator a moving route from Terminal:

```sh
xcrun simctl location booted run 'City Run'
```

In Pacerr, tap **Start Run** and allow location access while using the app.

## Run on an iPhone

Connect an iPhone running iOS 17 or later with Developer Mode enabled. Create `Config/Signing.local.xcconfig` with your team ID and a development bundle ID your team can register:

```xcconfig
DEVELOPMENT_TEAM[sdk=iphoneos*] = YOUR_TEAM_ID
PACERR_DEBUG_DEVICE_BUNDLE_ID = com.yourname.pacerr.dev
```

The local signing file is ignored by Git. Sign in to your Apple Account in Xcode, select your iPhone as the run destination, and press **⌘R**.

## Development

Run the pace calculation and GPS filtering unit tests with `swift test`. See the [OpenSpec behavior spec](openspec/specs/run-pace-feedback/spec.md) for the app’s requirements.

## License

[MIT](LICENSE)
