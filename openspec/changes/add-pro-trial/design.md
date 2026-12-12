## Decisions

- Configure a separate $0 non-consumable named “14-day Trial” according to App Review §3.1.1, with appropriate localized copy. Paid Pro remains a separate non-consumable. Do not start the trial from an app install or show a trial prompt during a run.
- Verify the StoreKit trial transaction and derive the cutoff from its original purchase date plus 14 elapsed days. The non-consumable transaction persists; Pacerr, not Apple, evaluates the deadline. Never grant another window based on install date, restore date, time zone, or a second device. An unverified, pending, cancelled, or revoked trial cannot grant access; verified permanent Pro takes precedence.
- Reevaluate at launch, foreground, and before starting a new Pro action or run. Previously verified trial access may be used offline until its original deadline; do not extend that deadline for offline use. Avoid adding an account or billing backend just for tamper resistance.
- If access ends mid-run, keep the already-started session and its results intact. Enforce the cutoff on the next Pro action outside that session. No charge, forced upgrade screen, or loss of run history, exports, or backups.
- The iPhone starts a trial through StoreKit. Once watchOS supports a trial-covered feature, verify the same cutoff on a physical Watch without a nearby phone. Never start a separate Watch trial or require a live entitlement check to finish a run. Android billing and cross-store access are out of scope.

## References

- [Apple App Review Guidelines, In-App Purchase](https://developer.apple.com/app-store/review/guidelines/#in-app-purchase)
- [Apple StoreKit Transaction](https://developer.apple.com/documentation/storekit/transaction)
