import 'package:cloud_firestore/cloud_firestore.dart';

class Incident {
  final String id;
  final String location;
  final String type;
  final Timestamp time;
  final String description;

  Incident({
    required this.id,
    required this.location,
    required this.type,
    required this.time,
    required this.description,
  });

  factory Incident.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Incident(
      id: doc.id,
      location: data['location'] ?? 'N/A',
      type: data['type'] ?? 'N/A',
      time: data['time'] ?? Timestamp.now(),
      description: data['description'] ?? 'N/A',
    );
  }
}
