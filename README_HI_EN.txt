# ZeroH starter kit — extracted from the supplied APKs

Founder: DEEPAK UPADHYAY

## What is included
- Original Flutter image assets and fonts extracted from `base.apk`.
- `API_ENDPOINTS_REVIEW.txt`: ZeroB-related URLs found in the compiled Flutter native library.

## Important limitation
The supplied APK is a compiled Flutter release. It does not contain the original Dart/Flutter source files (`lib/*.dart`, project configuration, source widgets, or editable theme code). The app's compiled code is in `libapp.so` in `split_config.arm64_v8a.apk`. Therefore this package is **not a complete Android Studio/Flutter project and is not a buildable APK**. Reconstructing the exact screens and all business logic from these binaries cannot be guaranteed.

## Keep the existing theme
Use the extracted assets as-is. Do not alter image sizes, fonts, colors, spacing, or layouts unless explicitly requested.

## Branding and backend work needed for a real ZeroH app
1. In the original Flutter source, replace user-facing `ZeroB` labels with `ZeroH` and update the app name/launcher icon/splash branding.
2. Remove ZeroB-owned social links, website links, and platform/about text only after confirming which items should disappear.
3. Replace every ZeroB API endpoint in `API_ENDPOINTS_REVIEW.txt` with an API hosted/authorized by you. Do not simply delete API URLs: login, product, customer, service, attendance, and other features may stop working.
4. Confirm the new API authentication, request/response formats, database, and access permissions.
5. Build and sign the app using your own Android signing key and package ID.

## Required next input
Please provide the original Flutter source project as a ZIP (normally contains `pubspec.yaml`, `lib/`, `android/`, and asset folders), plus the ZeroH API base URL or confirmation that you need a new backend built. Without source code and an authorized backend, an exact functional ZeroH clone cannot be produced from these APKs alone.
