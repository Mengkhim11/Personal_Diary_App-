enum AppTheme {
  light,
  dark,
}

class AppSettings {
  final String? pinHash;
  final bool isPinEnabled;
  final AppTheme theme;

  const AppSettings({
    this.pinHash,
    this.isPinEnabled = false,
    this.theme = AppTheme.light,
  });

}
