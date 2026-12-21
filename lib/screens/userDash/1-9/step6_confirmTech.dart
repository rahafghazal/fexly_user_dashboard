import 'package:flutter/material.dart';
import 'step_widgets.dart';
import 'step5_availableTech.dart' show technicianInfo;

class Step7ConfirmTechnician extends StatelessWidget {
   final String service, technician;
    const Step7ConfirmTechnician({super.key,
    required this.service,
    required this.technician});
 @override
  Widget build(BuildContext context)=>
  Column(
    crossAxisAlignment:CrossAxisAlignment.start,
    children:[
      stepHeading('Confirm Technician','Review your selected technician.'),
      SizedBox(height:22),
      ListTile(
        contentPadding:EdgeInsets.zero,
        leading:CircleAvatar(
          child:Icon(Icons.person)),
          title:Text(technician),
          subtitle:Text('Verified Technician · ★ ${technicianInfo[technician]?.rating ?? '-'}')),
            SizedBox(height:16),
          stepCard([
            stepRow('Service',service),
            stepRow('Technician',technician),
            stepRow('Date & time','To be confirmed')]
            )
            ]
            );
}