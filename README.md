# ZeroH AutoSoft — Flutter app (v3)

A clean-room Flutter rebuild starter with a fresh ZeroH visual identity and working local demo workflows.

## Branding updates in v3\n- User-supplied ZeroH AutoSoft promotional banner on the dashboard.\n- Customer-care phone and WhatsApp actions: +91 63882 35630.\n- Email action: zerohpurewater@gmail.com.\n- Website action: https://www.zerohpurewater.com/.\n- No video section/player is included.\n\n## Included
- Modern ZeroH dashboard with search, KPI tiles, module cards and role selector.
- Role selector: Admin, Dealer, Technician, Service Leader, Cluster Leader, RSM and NSM.
- Working local demo modules: Customers, Service Requests, Complaints, Installations, Attendance, Dealer Visits, Leads, Sales Declaration, Contracts, Payments, Stock & Spares, Reports & SLA, Documents and Notifications.
- Add-record forms, list/detail views, status updates, search/filter and dashboard counters.
- Seed data to demonstrate the workflows.

## Run
Requires Flutter stable and Android Studio:
```bash
flutter pub get
flutter run
```

## Build Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

## Important limitations
This version is a functional **local prototype**. Data is held in memory and resets when the app restarts. It does not connect to the original APK's backend, production APIs, payment gateway, GPS/background tracking, camera upload, push notifications or authentication server. Those require your own backend and credentials. Do not enter real customer/payment data into this demo.

## GitHub
Create a new repository named `ZeroH`, extract this ZIP, and push the project files. Do not commit secrets, signing keys, production customer data or original APKs.
