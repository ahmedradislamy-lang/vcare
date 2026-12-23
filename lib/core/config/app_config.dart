/// App-wide switches.
class AppConfig {
  /// Runs the app on local sample data instead of the network.
  ///
  /// The VCare training API this app was written against is offline
  /// (vcare.integration25.com now serves a parked page), so the published copy
  /// runs on [DemoApiConsumer] sample data. Set this to false and point
  /// `EndPoints.baseUrl` at a live instance of that API to use the real
  /// backend again.
  static const bool useDemoData = true;
}
