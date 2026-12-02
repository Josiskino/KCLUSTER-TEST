import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../domain/entities/interventions/intervention.dart';

final class InterventionModel {
  const InterventionModel(this._document);

  final QueryDocumentSnapshot<Map<String, dynamic>> _document;

  Intervention toEntity() {
    final data = _document.data();
    return Intervention(
      id: _document.id,
      title: data['title'] as String,
      address: data['address'] as String,
      description: data['description'] as String,
      latitude: (data['latitude'] as num).toDouble(),
      longitude: (data['longitude'] as num).toDouble(),
      scheduledAt: (data['scheduledAt'] as Timestamp).toDate(),
      status: switch (data['status']) {
        'scheduled' => InterventionStatus.scheduled,
        'in_progress' => InterventionStatus.inProgress,
        'completed' => InterventionStatus.completed,
        final value => throw FormatException(
          'Unknown intervention status: $value',
        ),
      },
      sync: _document.metadata.hasPendingWrites
          ? InterventionSync.pending
          : InterventionSync.synced,
      completedBy: data['completedBy'] as String?,
      completedAt: (data['completedAt'] as Timestamp?)?.toDate(),
    );
  }
}
