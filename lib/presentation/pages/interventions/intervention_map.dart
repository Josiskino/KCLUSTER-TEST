import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../config/router/app_routes.dart';
import '../../../core/l10n/generated/app_localizations.dart';
import '../../../domain/entities/interventions/intervention.dart';
import '../../widgets/interventions/intervention_badges.dart';

final class InterventionMap extends StatelessWidget {
  const InterventionMap({required this.items, super.key});

  final List<Intervention> items;

  @override
  Widget build(BuildContext context) {
    final points = [
      for (final intervention in items)
        LatLng(intervention.latitude, intervention.longitude),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: FlutterMap(
          options: MapOptions(
            initialCenter: points.first,
            initialZoom: 14,
            initialCameraFit: points.length > 1
                ? CameraFit.coordinates(
                    coordinates: points,
                    padding: const EdgeInsets.all(38),
                    maxZoom: 15,
                  )
                : null,
            maxZoom: 19,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.josiskino.kcluster',
              maxNativeZoom: 19,
            ),
            MarkerLayer(
              markers: [
                for (var index = 0; index < items.length; index++)
                  Marker(
                    point: points[index],
                    width: 48,
                    height: 48,
                    child: Semantics(
                      label: items[index].title,
                      button: true,
                      child: IconButton.filled(
                        tooltip: items[index].title,
                        style: IconButton.styleFrom(
                          backgroundColor: interventionStatusColor(
                            context,
                            items[index].status,
                          ),
                          foregroundColor: Theme.of(context)
                              .colorScheme
                              .surface,
                        ),
                        onPressed: () => context.push(
                          AppRoutes.intervention(items[index].id),
                        ),
                        icon: const Icon(Icons.location_on_outlined, size: 22),
                      ),
                    ),
                  ),
              ],
            ),
            SimpleAttributionLayer.singleLink(
              text: AppLocalizations.of(context).mapAttribution,
            ),
          ],
        ),
      ),
    );
  }
}
