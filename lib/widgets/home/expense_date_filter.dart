import 'package:flutter/material.dart';
import 'package:expense_tracker/cubits/expense_state.dart';

class ExpenseDateFilter extends StatelessWidget {
  final DateFilterOption selectedOption;
  final DateTimeRange? customDateRange;
  final ValueChanged<DateFilterOption> onFilterSelected;
  final VoidCallback onCustomRangeSelected;

  const ExpenseDateFilter({
    super.key,
    required this.selectedOption,
    required this.customDateRange,
    required this.onFilterSelected,
    required this.onCustomRangeSelected,
  });

  String _getDateFilterLabel() {
    if (customDateRange == null) {
      return 'فترة مخصصة';
    }

    return '${customDateRange!.start.year}/${customDateRange!.start.month}/${customDateRange!.start.day} - '
        '${customDateRange!.end.year}/${customDateRange!.end.month}/${customDateRange!.end.day}';
  }

  Widget _buildDateChip({
    required String label,
    required DateFilterOption option,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: FilterChip(
        selected: selectedOption == option,
        label: Text(label),
        onSelected: (selected) {
          onFilterSelected(option);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _buildDateChip(label: 'كل الأوقات', option: DateFilterOption.allTime),
          _buildDateChip(label: 'اليوم', option: DateFilterOption.today),
          _buildDateChip(label: 'الأمس', option: DateFilterOption.yesterday),
          _buildDateChip(
            label: 'هذا الأسبوع',
            option: DateFilterOption.thisWeek,
          ),
          _buildDateChip(
            label: 'هذا الشهر',
            option: DateFilterOption.thisMonth,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: FilterChip(
              selected: selectedOption == DateFilterOption.customRange,
              label: Text(_getDateFilterLabel()),
              onSelected: (selected) {
                onCustomRangeSelected();
              },
            ),
          ),
        ],
      ),
    );
  }
}
