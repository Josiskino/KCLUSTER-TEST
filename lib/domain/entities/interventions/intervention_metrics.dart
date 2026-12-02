import 'intervention.dart';

final class InterventionMetrics {
  const InterventionMetrics._({
    required this.total,
    required this.confirmedCompleted,
    required this.pendingCount,
    required this.failedCount,
    required this._counts,
  });

  factory InterventionMetrics.from(List<Intervention> interventions) {
    final counts = <InterventionStatus, int>{};
    var confirmedCompleted = 0;
    var pendingCount = 0;
    var failedCount = 0;

    for (final intervention in interventions) {
      counts.update(
        intervention.status,
        (count) => count + 1,
        ifAbsent: () => 1,
      );
      switch (intervention.sync) {
        case InterventionSync.synced:
          if (intervention.status == InterventionStatus.completed) {
            confirmedCompleted++;
          }
        case InterventionSync.pending:
          pendingCount++;
        case InterventionSync.failed:
          failedCount++;
      }
    }

    return InterventionMetrics._(
      total: interventions.length,
      confirmedCompleted: confirmedCompleted,
      pendingCount: pendingCount,
      failedCount: failedCount,
      counts: Map.unmodifiable(counts),
    );
  }

  final int total;
  final int confirmedCompleted;
  final int pendingCount;
  final int failedCount;
  final Map<InterventionStatus, int> _counts;

  double get completionRatio => total == 0 ? 0 : confirmedCompleted / total;

  int count(InterventionStatus status) => _counts[status] ?? 0;
}
