class AppUrl {
  const AppUrl._();

  /// The server is not part of this repository. Set it when you run the app:
  /// `flutter run --dart-define=API_URL=https://your-server/`
  static const String appUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://api.example.com/',
  );
}
