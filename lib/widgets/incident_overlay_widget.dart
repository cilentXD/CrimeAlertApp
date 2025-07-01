import 'package:desh_crime/models/incident_model.dart';
import 'package:flutter/material.dart';

class IncidentOverlayWidget extends StatelessWidget {
  final Incident incident;
  final VoidCallback onClose;

  const IncidentOverlayWidget({
    super.key,
    required this.incident,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Close button
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: Icon(Icons.close),
              onPressed: onClose,
            ),
          ),
          
          // Incident details
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Incident Details',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  
                  // আপনি ইনসিডেন্টের ডাটা এখানে প্রদর্শন করতে পারেন
                  Text('Location: ${incident.location}'),
                  const SizedBox(height: 8),
                  Text('Type: ${incident.type}'),
                  const SizedBox(height: 8),
                  Text('Time: ${incident.time.toDate().toLocal()}'),
                  const SizedBox(height: 8),
                  Text('Description: ${incident.description}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
