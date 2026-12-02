import 'package:cloud_firestore/cloud_firestore.dart';

final class InterventionFirebaseDataSource {
  InterventionFirebaseDataSource(FirebaseFirestore firestore)
    : _interventions = firestore.collection('workspaces/demo/interventions');

  final CollectionReference<Map<String, dynamic>> _interventions;

  Stream<QuerySnapshot<Map<String, dynamic>>> watchInterventions() =>
      _interventions
          .orderBy('scheduledAt')
          .snapshots(includeMetadataChanges: true);

  Future<void> validate(String interventionId, {required String uid}) =>
      _interventions.doc(interventionId).update({
        'status': 'completed',
        'completedBy': uid,
        'completedAt': FieldValue.serverTimestamp(),
        'validationId': _interventions.doc().id,
      });
}
