#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
derived_data=${1:-DerivedData}
result_bundle=${2:-}
result_args=()
if [[ -n "$result_bundle" ]]; then
  result_args=(-resultBundlePath "$result_bundle")
fi
simulator_id=$(xcrun simctl create 'Pacerr Smoke Test' \
  com.apple.CoreSimulator.SimDeviceType.iPhone-17 com.apple.CoreSimulator.SimRuntime.iOS-26-5)
cleanup() {
  xcrun simctl shutdown "$simulator_id" || true
  xcrun simctl delete "$simulator_id"
}
trap cleanup EXIT

xcrun simctl boot "$simulator_id"
xcrun simctl bootstatus "$simulator_id" -b
# Keep location fixes close together and below Pacerr's GPS speed limit.
xcrun simctl location "$simulator_id" start --speed=3 --interval=1 \
  37.3317,-122.0301 37.3317,-122.0000

xcodebuild -project Pacerr.xcodeproj -scheme Pacerr -configuration Debug \
  -destination "id=$simulator_id" -derivedDataPath "$derived_data" \
  -parallel-testing-enabled NO SWIFT_TREAT_WARNINGS_AS_ERRORS=YES \
  SWIFT_STRICT_CONCURRENCY=complete ${result_args[@]+"${result_args[@]}"} test
