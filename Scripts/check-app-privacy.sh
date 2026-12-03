#!/usr/bin/env bash
set -euo pipefail

app_bundle=${1:?Pass the path to the built Pacerr.app bundle}
manifest="$app_bundle/PrivacyInfo.xcprivacy"
info="$app_bundle/Info.plist"
plutil -lint -- "$manifest" "$info"

expect() {
  local file=$1 key=$2 type=$3 expected=$4 actual
  actual=$(plutil -extract "$key" raw -expect "$type" -- "$file")
  if [[ "$actual" != "$expected" ]]; then
    printf '%s: expected %s to be %s, got %s\n' "$file" "$key" "$expected" "$actual" >&2
    return 1
  fi
}

expect "$manifest" NSPrivacyTracking bool false
expect "$manifest" NSPrivacyTrackingDomains array 0
expect "$manifest" NSPrivacyCollectedDataTypes array 0
expect "$manifest" NSPrivacyAccessedAPITypes array 1
expect "$manifest" NSPrivacyAccessedAPITypes.0.NSPrivacyAccessedAPIType string NSPrivacyAccessedAPICategoryUserDefaults
expect "$manifest" NSPrivacyAccessedAPITypes.0.NSPrivacyAccessedAPITypeReasons array 1
expect "$manifest" NSPrivacyAccessedAPITypes.0.NSPrivacyAccessedAPITypeReasons.0 string CA92.1
expect "$info" UIBackgroundModes array 1
expect "$info" UIBackgroundModes.0 string location
description=$(plutil -extract NSLocationWhenInUseUsageDescription raw -expect string -- "$info")
if [[ -z "${description//[[:space:]]/}" ]]; then
  echo 'NSLocationWhenInUseUsageDescription must explain why Pacerr needs location.' >&2
  exit 1
fi
for key in NSLocationAlwaysAndWhenInUseUsageDescription NSLocationAlwaysUsageDescription; do
  if plutil -type "$key" -- "$info" >/dev/null 2>&1; then
    printf '%s unexpectedly requests always-on location access.\n' "$key" >&2
    exit 1
  fi
done
printf 'Verified Pacerr privacy manifest and location settings.\n'
