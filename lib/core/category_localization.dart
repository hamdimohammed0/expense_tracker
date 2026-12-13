import 'package:expense_tracker/l10n/generated/app_localizations.dart';

String getCategoryLabel(String category, AppLocalizations l10n) {
  switch (category) {
    case 'الكل':
      return l10n.all;
    case 'طعام':
      return l10n.food;
    case 'مواصلات':
      return l10n.transportation;
    case 'تسوق':
      return l10n.shopping;
    case 'فواتير':
      return l10n.bills;
    case 'ترفيه':
      return l10n.entertainment;
    case 'عام':
      return l10n.general;
    default:
      return category;
  }
}
