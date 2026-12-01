/// Build-time configuration. Override with
/// `--dart-define=API_BASE_URL=https://host/api/v1` (needed for a physical
/// phone: use your PC's LAN address, e.g. http://192.168.1.74:4000/api/v1).
class AppConfig {
  const AppConfig._();

  static const String _override = String.fromEnvironment('API_BASE_URL');

  /// Dev default: the PC's LAN address, used on phone, emulator and Chrome alike
  /// (no localhost). If the PC IP changes, edit this one value (or pass --dart-define).
  static const String _lanApi = 'http://192.168.1.46:4000/api/v1';

  static String get apiBaseUrl {
    if (_override.isNotEmpty) return _override;
    return _lanApi;
  }

  static const String appName = 'Adinn Recce';

  /// Who a vendor calls when they do not know their vendor ID ("Forgot vendor ID?").
  static const String vendorSupportName = 'Karthi';
  static const String vendorSupportPhone = '745389103';

  /// `--dart-define=DEMO_DATA=true` loads sample jobs instead of the real ones (for trying the app without a backend).
  static const bool demo = bool.fromEnvironment('DEMO_DATA');
}
