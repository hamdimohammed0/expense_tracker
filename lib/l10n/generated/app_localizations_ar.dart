// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'متتبع المصروفات';

  @override
  String get home => 'الرئيسية';

  @override
  String get statistics => 'الإحصائيات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get arabic => 'العربية';

  @override
  String get addExpense => 'إضافة مصروف';

  @override
  String get editExpense => 'تعديل مصروف';

  @override
  String get deleteExpense => 'حذف مصروف';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get search => 'بحث';

  @override
  String get totalExpenses => 'إجمالي المصروفات';

  @override
  String get averageExpense => 'المتوسط';

  @override
  String get highestExpense => 'الأعلى';

  @override
  String get lowestExpense => 'الأقل';

  @override
  String get confirmDelete => 'تأكيد الحذف';

  @override
  String get deleteExpenseConfirmation => 'هل تريد حذف هذا المصروف؟';

  @override
  String get delete => 'حذف';

  @override
  String get confirm => 'تأكيد';

  @override
  String get selectDateRange => 'اختر النطاق الزمني';

  @override
  String get unexpectedError => 'حدث خطأ غير متوقع';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get all => 'الكل';

  @override
  String get food => 'طعام';

  @override
  String get transportation => 'مواصلات';

  @override
  String get shopping => 'تسوق';

  @override
  String get bills => 'فواتير';

  @override
  String get entertainment => 'ترفيه';

  @override
  String get general => 'عام';

  @override
  String get allTime => 'كل الفترات';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'الأمس';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get customRange => 'فترة مخصصة';

  @override
  String get filteredResults => 'النتائج المفلترة';

  @override
  String get recentExpenses => 'المصروفات الأخيرة';

  @override
  String get sortExpenses => 'ترتيب المصروفات';

  @override
  String get newestFirst => 'الأحدث أولاً';

  @override
  String get oldestFirst => 'الأقدم أولاً';

  @override
  String get highestAmount => 'الأعلى مبلغاً';

  @override
  String get lowestAmount => 'الأقل مبلغاً';

  @override
  String get reset => 'إعادة ضبط';

  @override
  String get resetFilters => 'إعادة ضبط الفلاتر';

  @override
  String get noMatchingExpenses => 'لا توجد مصروفات مطابقة للفلاتر';

  @override
  String get noExpensesYet => 'لا توجد مصروفات بعد';

  @override
  String get searchExpenseHint => 'البحث عن مصروف...';

  @override
  String get displayedTotalExpenses => 'إجمالي المصروفات ';

  @override
  String displayedExpenseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# مصروف معروض',
      many: '# مصروفًا معروضًا',
      few: '# مصروفات معروضة',
      two: 'مصروفان معروضان',
      one: 'مصروف واحد معروض',
      zero: 'لا توجد مصروفات معروضة',
    );
    return '$_temp0';
  }

  @override
  String get title => 'العنوان';

  @override
  String get enterTitle => 'الرجاء إدخال العنوان';

  @override
  String get amount => 'المبلغ';

  @override
  String get enterAmount => 'الرجاء إدخال المبلغ';

  @override
  String get invalidAmount => 'الرجاء إدخال مبلغ صحيح أكبر من 0';

  @override
  String get category => 'التصنيف';

  @override
  String get date => 'التاريخ';

  @override
  String get optionalNote => 'ملاحظة (اختياري)';

  @override
  String get saving => 'جاري الحفظ...';

  @override
  String get saveExpense => 'حفظ المصروف';

  @override
  String get selectDate => 'اختر التاريخ';

  @override
  String get loadExpensesFailed => 'تعذر تحميل المصروفات';

  @override
  String get addExpenseFailed => 'تعذر إضافة المصروف';

  @override
  String get updateExpenseFailed => 'تعذر تعديل المصروف';

  @override
  String get deleteExpenseFailed => 'تعذر حذف المصروف';

  @override
  String get count => 'العدد';

  @override
  String get byCategory => 'حسب التصنيف';

  @override
  String get noStatisticsData => 'لا توجد بيانات لحساب الإحصائيات';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get darkMode => 'الوضع الداكن';
}
