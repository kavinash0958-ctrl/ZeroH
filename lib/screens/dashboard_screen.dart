import 'package:flutter/material.dart';
import '../data/modules.dart';
import '../state/app_state.dart';
import 'module_screen.dart';

class DashboardScreen extends StatefulWidget {
 const DashboardScreen({super.key});
 @override State<DashboardScreen> createState()=>_DashboardScreenState();
}
class _DashboardScreenState extends State<DashboardScreen> {
 String query='';
 @override Widget build(BuildContext context) {
  final app=AppStateScope.of(context);
  final visible=modules.where((m)=>m.name.toLowerCase().contains(query.toLowerCase())||m.description.toLowerCase().contains(query.toLowerCase())).toList();
  return Scaffold(
   appBar: AppBar(
    title: Row(children:[Container(width:36,height:36,decoration:BoxDecoration(color:const Color(0xFF087F8C),borderRadius:BorderRadius.circular(11)),child:const Icon(Icons.water_drop,color:Colors.white)),const SizedBox(width:10),const Text('ZeroH',style:TextStyle(fontWeight:FontWeight.w800,letterSpacing:.3))]),
    actions:[PopupMenuButton<String>(tooltip:'Select role',initialValue:app.role,onSelected:app.setRole,itemBuilder:(_)=>['Admin','Dealer','Technician','Service Leader','Cluster Leader','RSM','NSM'].map((r)=>PopupMenuItem(value:r,child:Text(r))).toList(),child:Padding(padding:const EdgeInsets.symmetric(horizontal:14),child:Row(children:[const Icon(Icons.account_circle_outlined),const SizedBox(width:5),Text(app.role),const Icon(Icons.expand_more)])))],
   ),
   body:ListView(padding:const EdgeInsets.fromLTRB(16,8,16,28),children:[
    ClipRRect(borderRadius:BorderRadius.circular(20),child:Image.asset('assets/images/zeroh_autosoft_banner.png',width:double.infinity,fit:BoxFit.cover)),
    const SizedBox(height:14),
    Container(padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text('ZeroH Customer Care',style:TextStyle(fontSize:16,fontWeight:FontWeight.bold)),
      const SizedBox(height:10),
      Wrap(spacing:8,runSpacing:8,children:[
        _contactAction(context,Icons.call,'Call','tel:+916388235630'),
        _contactAction(context,Icons.chat,'WhatsApp','https://wa.me/916388235630'),
        _contactAction(context,Icons.email_outlined,'Email','mailto:zerohpurewater@gmail.com'),
        _contactAction(context,Icons.language,'Website','https://www.zerohpurewater.com/'),
      ]),
      const SizedBox(height:8),
      const Text('+91 63882 35630  •  zerohpurewater@gmail.com',style:TextStyle(fontSize:11,color:Colors.black54)),
    ])),
    const SizedBox(height:18),
    Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(borderRadius:BorderRadius.circular(22),gradient:const LinearGradient(colors:[Color(0xFF075D68),Color(0xFF0D9AA0)])),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     const Text('SERVICE & FIELD OPERATIONS',style:TextStyle(color:Colors.white70,fontSize:10,fontWeight:FontWeight.bold,letterSpacing:1.2)),
     const SizedBox(height:10),const Text('One workspace.\\nEvery operation.',style:TextStyle(color:Colors.white,fontSize:25,fontWeight:FontWeight.w800,height:1.15)),
     const SizedBox(height:8),Text('Welcome back, ${app.role}',style:const TextStyle(color:Colors.white70)),
     const SizedBox(height:18),Row(children:[_heroMetric('Open work', '${app.openCases}'),const SizedBox(width:22),_heroMetric('Customers','${app.count('Customers')}'),const SizedBox(width:22),_heroMetric('Modules','${modules.length}')])
    ])),
    const SizedBox(height:20),
    const Text('Quick overview',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),
    const SizedBox(height:10),
    Row(children:[
     _metric(context,'Service calls',app.count('Service Requests'),Icons.support_agent),
     const SizedBox(width:9),_metric(context,'Complaints',app.count('Complaints'),Icons.report_problem_outlined),
     const SizedBox(width:9),_metric(context,'Installations',app.count('Installations'),Icons.handyman_outlined),
    ]),
    const SizedBox(height:20),
    TextField(onChanged:(v)=>setState(()=>query=v),decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Search modules...',contentPadding:EdgeInsets.symmetric(vertical:14))),
    const SizedBox(height:15),
    Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[const Text('All modules',style:TextStyle(fontSize:18,fontWeight:FontWeight.bold)),Text('${visible.length} available',style:const TextStyle(color:Colors.black54,fontSize:12))]),
    const SizedBox(height:10),
    GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:visible.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:11,mainAxisSpacing:11,childAspectRatio:1.24),itemBuilder:(context,i){
      final m=visible[i];return Card(child:InkWell(borderRadius:BorderRadius.circular(18),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ModuleScreen(module:m))),child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
       Container(padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:Theme.of(context).colorScheme.primaryContainer,borderRadius:BorderRadius.circular(13)),child:Icon(m.icon,color:Theme.of(context).colorScheme.primary,size:23)),
       const Spacer(),Text(m.name,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:14)),const SizedBox(height:4),Text(m.description,style:const TextStyle(fontSize:10,color:Colors.black54),maxLines:2,overflow:TextOverflow.ellipsis)
      ]))));
    }),
    const SizedBox(height:12),const Text('Demo data is stored locally in memory. Connect your own backend for production.',style:TextStyle(fontSize:11,color:Colors.black54))
   ]),
  );
 }
 Widget _heroMetric(String label,String value)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(value,style:const TextStyle(color:Colors.white,fontSize:22,fontWeight:FontWeight.bold)),Text(label,style:const TextStyle(color:Colors.white70,fontSize:11))]);
 Widget _metric(BuildContext c,String label,int value,IconData icon)=>Expanded(child:Container(padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(15)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,size:18,color:Theme.of(c).colorScheme.primary),const SizedBox(height:7),Text('$value',style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)),Text(label,style:const TextStyle(fontSize:10,color:Colors.black54),maxLines:1,overflow:TextOverflow.ellipsis)])));
}

 Widget _contactAction(BuildContext context,IconData icon,String label,String url) => OutlinedButton.icon(
  onPressed:() async {
   final uri=Uri.parse(url);
   // External apps open only after user taps the corresponding action.
   await launchUrl(uri,mode:LaunchMode.externalApplication);
  },
  icon:Icon(icon,size:16),label:Text(label,style:const TextStyle(fontSize:12)),
 );

