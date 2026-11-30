import 'package:flutter/material.dart';
import '../data/modules.dart';
import '../models/app_record.dart';
import '../state/app_state.dart';

class ModuleScreen extends StatefulWidget {
 const ModuleScreen({super.key,required this.module});
 final ModuleDef module;
 @override State<ModuleScreen> createState()=>_ModuleScreenState();
}
class _ModuleScreenState extends State<ModuleScreen> {
 String query='';
 @override Widget build(BuildContext context) {
  final app=AppStateScope.of(context);
  final rows=app.byModule(widget.module.name).where((r)=>('${r.title} ${r.subtitle} ${r.id} ${r.status}').toLowerCase().contains(query.toLowerCase())).toList();
  return Scaffold(
   appBar:AppBar(title:Text(widget.module.name),actions:[IconButton(onPressed:()=>_showAdd(context),icon:const Icon(Icons.add_circle_outline),tooltip:'Add new')]),
   floatingActionButton:FloatingActionButton.extended(onPressed:()=>_showAdd(context),icon:const Icon(Icons.add),label:const Text('Add new')),
   body:ListView(padding:const EdgeInsets.all(16),children:[
    Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Row(children:[Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:Theme.of(context).colorScheme.primaryContainer,borderRadius:BorderRadius.circular(14)),child:Icon(widget.module.icon,color:Theme.of(context).colorScheme.primary,size:26)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(widget.module.name,style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold)),Text(widget.module.description,style:const TextStyle(fontSize:12,color:Colors.black54))])),Text('${rows.length}',style:const TextStyle(fontWeight:FontWeight.bold,fontSize:20))])),
    const SizedBox(height:14),
    TextField(onChanged:(v)=>setState(()=>query=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search records...')),
    const SizedBox(height:12),
    if(rows.isEmpty) Container(padding:const EdgeInsets.all(28),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:const Column(children:[Icon(Icons.inbox_outlined,size:38,color:Colors.black38),SizedBox(height:8),Text('No records found'),Text('Use Add new to create your first record.',style:TextStyle(color:Colors.black54,fontSize:12))]))
    else ...rows.map((r)=>_recordCard(context,r)),
    const SizedBox(height:80)
   ]),
  );
 }
 Widget _recordCard(BuildContext context,AppRecord r) {
  final app=AppStateScope.of(context);
  return Card(margin:const EdgeInsets.only(bottom:9),child:InkWell(borderRadius:BorderRadius.circular(18),onTap:()=>_showDetail(context,r),child:Padding(padding:const EdgeInsets.all(14),child:Row(children:[
   CircleAvatar(backgroundColor:Theme.of(context).colorScheme.primaryContainer,child:Icon(widget.module.icon,color:Theme.of(context).colorScheme.primary,size:20)),
   const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(r.title,style:const TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:3),Text('${r.id}  •  ${r.subtitle}',style:const TextStyle(fontSize:11,color:Colors.black54),maxLines:1,overflow:TextOverflow.ellipsis),const SizedBox(height:6),_statusChip(r.status)])),
   const Icon(Icons.chevron_right,color:Colors.black38)
  ]))));
 }
 Widget _statusChip(String status) {
  final color=switch(status){'Resolved'||'Completed'||'Received'||'Verified'||'Active'||'Converted'=>Colors.green,'On Hold'||'Pending'||'Renewal Pending'=>Colors.orange,'Rejected'||'Failed'||'Lost'=>Colors.red,_=>Colors.blueGrey};
  return Container(padding:const EdgeInsets.symmetric(horizontal:9,vertical:4),decoration:BoxDecoration(color:color.withOpacity(.10),borderRadius:BorderRadius.circular(30)),child:Text(status,style:TextStyle(fontSize:10,color:color,fontWeight:FontWeight.w600)));
 }
 Future<void> _showAdd(BuildContext context) async {
  final ctrls=widget.module.fields.map((_)=>TextEditingController()).toList();
  String status=widget.module.statuses.first;
  final key=GlobalKey<FormState>();
  final saved=await showModalBottomSheet<bool>(context:context,isScrollControlled:true,backgroundColor:Colors.transparent,builder:(ctx)=>StatefulBuilder(builder:(ctx,setSheet)=>Container(
   height:MediaQuery.of(ctx).size.height*.88,padding:EdgeInsets.fromLTRB(20,18,20,MediaQuery.of(ctx).viewInsets.bottom+18),decoration:const BoxDecoration(color:Colors.white,borderRadius:BorderRadius.vertical(top:Radius.circular(24))),
   child:Column(children:[
    Container(width:42,height:4,decoration:BoxDecoration(color:Colors.black12,borderRadius:BorderRadius.circular(5))),const SizedBox(height:14),
    Row(children:[Expanded(child:Text('New ${widget.module.name.replaceAll('s','')}',style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold))),IconButton(onPressed:()=>Navigator.pop(ctx,false),icon:const Icon(Icons.close))]),
    Expanded(child:Form(key:key,child:ListView(children:[
     ...List.generate(widget.module.fields.length,(i)=>Padding(padding:const EdgeInsets.only(bottom:12),child:TextFormField(controller:ctrls[i],validator:(v)=>(v==null||v.trim().isEmpty)?'Required field':null,decoration:InputDecoration(labelText:widget.module.fields[i],hintText:'Enter ${widget.module.fields[i].toLowerCase()}')))),
     const SizedBox(height:4),DropdownButtonFormField<String>(value:status,decoration:const InputDecoration(labelText:'Status'),items:widget.module.statuses.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(v)=>setSheet(()=>status=v??status)),
    ]))),
    SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:(){
     if(key.currentState!.validate()){
      final title=ctrls.first.text.trim();
      final subtitle=ctrls.length>1?ctrls[1].text.trim():widget.module.name;
      final details=<String,String>{for(var i=0;i<ctrls.length;i++)widget.module.fields[i]:ctrls[i].text.trim()};
      AppStateScope.of(context).add(widget.module.name,title,subtitle,status:status,details:details);
      Navigator.pop(ctx,true);
     }
    },icon:const Icon(Icons.save_outlined),label:const Text('Save record')))
   ])
  )));
  for(final c in ctrls){c.dispose();}
  if(saved==true && mounted) setState((){});
 }
 Future<void> _showDetail(BuildContext context,AppRecord r) async {
  await showModalBottomSheet<void>(context:context,backgroundColor:Colors.transparent,builder:(ctx)=>StatefulBuilder(builder:(ctx,setSheet)=>Container(padding:const EdgeInsets.all(20),decoration:const BoxDecoration(color:Colors.white,borderRadius:BorderRadius.vertical(top:Radius.circular(24))),child:SafeArea(child:Column(mainAxisSize:MainAxisSize.min,crossAxisAlignment:CrossAxisAlignment.start,children:[
   Text(r.title,style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:4),Text('${r.id} · ${r.subtitle}',style:const TextStyle(color:Colors.black54,fontSize:12)),const Divider(height:24),
   ...r.details.entries.map((e)=>Padding(padding:const EdgeInsets.only(bottom:9),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[SizedBox(width:125,child:Text(e.key,style:const TextStyle(color:Colors.black54,fontSize:12))),Expanded(child:Text(e.value,style:const TextStyle(fontWeight:FontWeight.w500,fontSize:12)))]))),
   const SizedBox(height:8),DropdownButtonFormField<String>(value:r.status,decoration:const InputDecoration(labelText:'Update status'),items:widget.module.statuses.map((s)=>DropdownMenuItem(value:s,child:Text(s))).toList(),onChanged:(v){if(v!=null){AppStateScope.of(context).updateStatus(r,v);setSheet((){});}}),
   const SizedBox(height:12),SizedBox(width:double.infinity,child:OutlinedButton(onPressed:()=>Navigator.pop(ctx),child:const Text('Close')))
  ]))));
  if(mounted)setState((){});
 }
}
