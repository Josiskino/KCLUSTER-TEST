import 'package:flutter_test/flutter_test.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';
import 'package:kcluster/domain/entities/interventions/intervention_metrics.dart';

Intervention item(
  String id,
  InterventionStatus status,
  InterventionSync sync,
) => Intervention(
  id: id,
  title: 'Network cabinet',
  address: 'North site',
  description: 'Check cabinet power.',
  latitude: 6.13,
  longitude: 1.22,
  scheduledAt: DateTime.utc(2026, 12, 3, 9),
  status: status,
  sync: sync,
);

void main() {
  test('tracks pending and failed writes apart from confirmed completion', () {
    final metrics = InterventionMetrics.from([
      item('one', InterventionStatus.completed, InterventionSync.synced),
      item('two', InterventionStatus.completed, InterventionSync.pending),
      item('three', InterventionStatus.scheduled, InterventionSync.failed),
      item('four', InterventionStatus.inProgress, InterventionSync.synced),
    ]);

    expect(metrics.total, 4);
    expect(metrics.completionRatio, .25);
    expect(metrics.pendingCount, 1);
    expect(metrics.failedCount, 1);
    expect(metrics.count(InterventionStatus.completed), 2);
  });

  test('reports zero completion for an empty collection', () {
    final metrics = InterventionMetrics.from([]);
    expect(metrics.completionRatio, 0);
    expect(metrics.pendingCount, 0);
  });
}
