class ExpenseModel {
  final int? id;
  final String title;
  final double amount;
  final DateTime date;
  final String category;
  final String? note;
  final DateTime createdAt;

  const ExpenseModel({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.note,
    required this.createdAt,
  });

  /// تحويل بيانات الخريطة (Map) القادمة من SQLite إلى كائن Expense
  factory ExpenseModel.fromMap(Map<String, dynamic> map) {
    return ExpenseModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      category: map['category'] as String,
      note: map['note'] as String?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  /// تحويل كائن Expense إلى Map لحفظه أو تحديثه في SQLite
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category,
      'note': note,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static const Object _unset = Object();

  /// إمكانية نسخ كائن Expense مع تعديل بعض الحقول (Immutability pattern)
  ExpenseModel copyWith({
    int? id,
    String? title,
    double? amount,
    DateTime? date,
    String? category,
    Object? note = _unset,
    DateTime? createdAt,
  }) {
    return ExpenseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      category: category ?? this.category,
      note: identical(note, _unset) ? this.note : note as String?,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
