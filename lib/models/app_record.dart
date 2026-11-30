class AppRecord {
  AppRecord({required this.id, required this.module, required this.title, required this.subtitle, required this.status, required this.createdAt, this.details = const {}});
  final String id;
  final String module;
  String title;
  String subtitle;
  String status;
  final DateTime createdAt;
  final Map<String, String> details;
}
