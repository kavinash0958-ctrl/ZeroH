import 'package:flutter/material.dart';
import '../models/app_record.dart';

class AppState extends ChangeNotifier {
  String role = 'Admin';
  final List<AppRecord> records = [];
  int _next = 1006;
  AppState() { _seed(); }
  void setRole(String value) { role = value; notifyListeners(); }
  void add(String module, String title, String subtitle, {String status = 'Open', Map<String,String> details = const {}}) {
    records.insert(0, AppRecord(id: 'ZH-${_next++}', module: module, title: title, subtitle: subtitle, status: status, createdAt: DateTime.now(), details: details));
    notifyListeners();
  }
  void updateStatus(AppRecord record, String value) { record.status = value; notifyListeners(); }
  List<AppRecord> byModule(String module) => records.where((r) => r.module == module).toList();
  int count(String module) => byModule(module).length;
  int get openCases => records.where((r) => ['Open','Pending','Assigned','On Hold'].contains(r.status)).length;
  void _seed() {
    final now = DateTime.now();
    void seed(String id, String module, String title, String subtitle, String status) =>
      records.add(AppRecord(id:id,module:module,title:title,subtitle:subtitle,status:status,createdAt:now));
    seed('ZH-1001','Customers','Amit Sharma','Customer · Mahoba','Active');
    seed('ZH-1002','Customers','Neha Verma','Customer · Banda','Active');
    seed('ZH-1003','Service Requests','Water purifier not working','SR · Mahoba','Assigned');
    seed('ZH-1004','Complaints','Low water flow','CMP · Banda','Pending');
    seed('ZH-1005','Installations','New purifier installation','INST · Mahoba','Open');
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required AppState state, required super.child}) : super(notifier: state);
  static AppState of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
}
