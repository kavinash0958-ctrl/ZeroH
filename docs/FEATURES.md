# ZeroH v2 feature map

## Functional in this prototype
- Dashboard with live counts from local demo records.
- Role selector for Admin, Dealer, Technician, Service Leader, Cluster Leader, RSM and NSM.
- Module search.
- Create records with required-field validation.
- Search records by title, subtitle, ID and status.
- Record detail view with submitted fields.
- Change status using module-specific status choices.
- Seed records for customer, service request, complaint and installation demonstrations.

## Module coverage based on APK inspection
- Customer profiles and product lookup.
- Service requests and complaint registration, assignment, hold, resolution and history.
- Installation requests, technician allocation, site-ready and completion workflows.
- Attendance and field check-in.
- Dealer visits, feedback and follow-up.
- Leads, bulk-lead workflow and sales declaration.
- Contracts, due tracking and renewals.
- Payment collection, modes, QR references and receipts.
- Stock position, spare requests, spare kits and defective-spare tracking.
- SLA, complaint, installation, collection and management reports.
- Document metadata, bill/site photo references and notifications.
- GPS/maps and background location were referenced by the inspected APK, but are not implemented in this prototype.

## Not included yet
- Server login / user provisioning / password reset.
- API/database persistence and multi-device sync.
- Actual camera/gallery picker and upload.
- GPS map display, background tracking and attendance geofencing.
- Live QR payment provider integration and reconciliation.
- Push notifications and WhatsApp/SMS/email sending.
- PDF/Excel export and production analytics.
- Fine-grained role-based authorization.

The APK files do not provide the original source code or guarantee access to the original backend. Implement these integrations against services you own or are authorized to use.
