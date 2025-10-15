import 'package:flutter/widgets.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static const _localizedValues = <String, Map<String, String>>{
    'en': {
      'app_properties': 'Properties',
      'list_empty': 'No properties found',
      'search_by_name_or_city': 'Search by name or city',
      'error_prefix': 'Error:',
      'retry': 'Retry',
      'total': 'Total',
      'page': 'Page',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'english': 'English',
      'spanish': 'Español',
      'description': 'Description',
      'add_to_favorites': 'Add to Favorites',
      'remove_from_favorites': 'Remove from Favorites',
      'per_month': '/month',
      'added_to_favorites': 'Added to favorites',
      'removed_from_favorites': 'Removed from favorites',
      'explore': 'Explore',
    },
    'es': {
      'app_properties': 'Propiedades',
      'list_empty': 'No se encontraron propiedades',
      'search_by_name_or_city': 'Buscar por nombre o ciudad',
      'error_prefix': 'Error:',
      'retry': 'Reintentar',
      'total': 'Total',
      'page': 'Página',
      'settings': 'Configuraciones',
      'dark_mode': 'Modo oscuro',
      'language': 'Idioma',
      'english': 'Inglés',
      'spanish': 'Español',
      'description': 'Descripción',
      'add_to_favorites': 'Agregar a favoritos',
      'remove_from_favorites': 'Quitar de favoritos',
      'per_month': '/mes',
      'added_to_favorites': 'Añadido a favoritos',
      'removed_from_favorites': 'Quitado de favoritos',
      'explore': 'Explorar',
    },
  };

  String _t(String key) {
    final map =
        _localizedValues[locale.languageCode] ?? _localizedValues['en']!;
    return map[key] ?? key;
  }

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  String get properties => _t('app_properties');
  String get listEmpty => _t('list_empty');
  String get searchByNameOrCity => _t('search_by_name_or_city');
  String get errorPrefix => _t('error_prefix');
  String get retry => _t('retry');
  String get total => _t('total');
  String get page => _t('page');
  String get settings => _t('settings');
  String get darkMode => _t('dark_mode');
  String get language => _t('language');
  String get english => _t('english');
  String get spanish => _t('spanish');
  String get description => _t('description');
  String get addToFavorites => _t('add_to_favorites');
  String get removeFromFavorites => _t('remove_from_favorites');
  String get perMonth => _t('per_month');
  String get addedToFavorites => _t('added_to_favorites');
  String get removedFromFavorites => _t('removed_from_favorites');
  String get explore => _t('explore');
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'es'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
