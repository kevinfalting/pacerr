## Goals / Non-Goals

**Goals:** Keep free Pacerr useful long-term. Offer a native one-time upgrade only when it delivers clear value. Keep entitlement independent of run storage and measurements and prevent a billing problem from interrupting a workout.

**Non-Goals:** Subscription, ads, first-party usage analytics, device fingerprints, Pacerr login, merchant payment handling, trial-metering data, feature-by-feature fees, remote purchase telemetry, and a price announcement.

## Decisions

- **Free means a complete run.** Basic pacing on iPhone and Watch, the live finish estimate and required pace when a goal is available, viewing and recovering personal runs, GPX and Pacerr portable history backups, restore, and deletion are not Pro features. This is a packaging boundary, not a claim that every proposed feature is already available.
- **Charge for additional capability, not access to the runner's own data.** Planned split workouts, track rehearsal, deeper ghost or rematch analysis, and optional ghost or social tools are candidates for the paid bundle. Review actual finished value, decide what belongs in Pro, and publish an in-app list of features included before offering a purchase. Do not sell a promise of future live networking or rights-restricted content.
- **Use native StoreKit.** A single non-consumable purchase with App Store localized price and system confirmation. Verify StoreKit entitlements on-device and handle purchase, pending, cancel, restore, and verified revocation. Keep previously verified Pro usable offline when the platform can establish that entitlement locally. A verified revocation changes future Pro access, not data ownership or an already-started run. No Pacerr server is required for purchase verification.
- **Watch and future Android.** Keep Apple purchase UI on iPhone initially, and prove that an entitled Apple Watch can use any supported Pro run tools without a nearby phone once entitlement is verified. If that cannot be validated, do not market gated Watch functionality as phone-free. Keep product verification separate from shared feature policy and file formats so Android can use its native billing later. Do not promise Apple-to-Android purchase transfer; decide that policy explicitly before Android sales. Free backup and restore work regardless of purchase state or platform.
- **Privacy boundary.** Apple handles payment and its transaction records. Pacerr does not send run data, routes, paid-feature usage or purchase identifiers to a developer service, or add ad/analytics SDKs. A restore can require an App Store connection but never a Pacerr account.

## References

- [Apple: In-App Purchase types](https://developer.apple.com/help/app-store-connect/reference/in-app-purchases-and-subscriptions/in-app-purchase-types/)
- [Apple: StoreKit current entitlements](https://developer.apple.com/documentation/storekit/transaction/currententitlements)
- [Apple: App Store sync](https://developer.apple.com/documentation/storekit/appstore/sync())
