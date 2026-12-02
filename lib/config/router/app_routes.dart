abstract final class AppRoutes {
  static const home = '/';
  static const interventionPattern = '/interventions/:id';

  static String intervention(String id) =>
      '/interventions/${Uri.encodeComponent(id)}';
}
