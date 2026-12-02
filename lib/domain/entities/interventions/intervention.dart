enum InterventionStatus { scheduled, inProgress, completed }

enum InterventionSync { synced, pending, failed }

final class Intervention {
  const Intervention({
    required this.id,
    required this.title,
    required this.address,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.scheduledAt,
    required this.status,
    required this.sync,
    this.completedBy,
    this.completedAt,
  });

  final String id;
  final String title;
  final String address;
  final String description;
  final double latitude;
  final double longitude;
  final DateTime scheduledAt;
  final InterventionStatus status;
  final InterventionSync sync;
  final String? completedBy;
  final DateTime? completedAt;

  Intervention withSync(InterventionSync sync) => Intervention(
    id: id,
    title: title,
    address: address,
    description: description,
    latitude: latitude,
    longitude: longitude,
    scheduledAt: scheduledAt,
    status: status,
    sync: sync,
    completedBy: completedBy,
    completedAt: completedAt,
  );
}

final class InterventionFeed {
  const InterventionFeed({required this.items, required this.isFromCache});

  final List<Intervention> items;
  final bool isFromCache;
}
