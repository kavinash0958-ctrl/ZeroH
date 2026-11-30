import 'package:flutter/material.dart';

class ModuleDef {
  const ModuleDef(this.name,this.description,this.icon,this.fields,this.statuses);
  final String name, description;
  final IconData icon;
  final List<String> fields, statuses;
}
const modules = <ModuleDef>[
 ModuleDef('Customers','Customer profiles and product lookup',Icons.people_alt_outlined,['Customer name','Mobile number','City','Product / model','Customer ID'],['Active','Inactive']),
 ModuleDef('Service Requests','Create, assign and track service calls',Icons.support_agent,['Customer name','Mobile number','Product','Issue / request details','Assigned technician','City'],['Open','Assigned','In Progress','On Hold','Resolved','Closed']),
 ModuleDef('Complaints','Complaint registration, resolution and history',Icons.report_problem_outlined,['Customer name','Complaint type','Complaint details','Complaint number','Assigned to','City'],['Pending','Assigned','In Progress','On Hold','Resolved','Closed']),
 ModuleDef('Installations','Installation allocation and completion',Icons.handyman_outlined,['Customer name','Product / model','Mobile number','Installation address','Technician','Site notes'],['Open','Assigned','Site Ready','Completed','On Hold']),
 ModuleDef('Attendance','Field attendance and check-in records',Icons.fact_check_outlined,['Employee name','Employee ID','Check-in location','Remarks'],['Present','Absent','Half Day','Leave']),
 ModuleDef('Dealer Visits','Dealer visit reports and follow-ups',Icons.storefront_outlined,['Dealer name','Dealer mobile','Visit purpose','Actions taken','Follow-up person','Follow-up details'],['Submitted','Follow-up Required','Completed']),
 ModuleDef('Leads','Lead generation and lead follow-up',Icons.trending_up,['Lead name','Mobile number','Lead category','Product interest','City','Notes'],['New','Contacted','Qualified','Converted','Lost']),
 ModuleDef('Sales Declaration','Sales declaration and sales-person requests',Icons.receipt_long,['Dealer name','Product','Quantity','Invoice number','Declaration notes'],['Submitted','Verified','Rejected']),
 ModuleDef('Contracts','Contract details, dues and renewals',Icons.description_outlined,['Customer name','Contract type','Contract number','Due date','Renewal reason'],['Active','Due','Renewal Pending','Renewed','Expired']),
 ModuleDef('Payments','Collection entry and receipt tracking',Icons.payments_outlined,['Customer / dealer','Amount (₹)','Payment mode','Reference / receipt number','Remarks'],['Pending','Received','Verified','Failed']),
 ModuleDef('Stock & Spares','Stock position, spare requests and defects',Icons.inventory_2_outlined,['Spare / item name','Part number','Quantity','Request reason','Dealer / technician'],['Requested','Approved','Dispatched','Received','Rejected']),
 ModuleDef('Reports & SLA','Operational summaries and SLA tracking',Icons.analytics_outlined,['Report title','Report period','Region / cluster','Notes'],['Generated','Reviewed']),
 ModuleDef('Documents','Bills, site photos and supporting documents',Icons.upload_file,['Document title','Document type','Related customer / case','File reference','Notes'],['Uploaded','Verified','Rejected']),
 ModuleDef('Notifications','App alerts and operational updates',Icons.notifications_none,['Notification title','Message','Target role'],['Unread','Read']),
];
