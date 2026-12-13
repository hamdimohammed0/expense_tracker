import 'package:expense_tracker/l10n/generated/app_localizations.dart';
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

  String _getDateFilterLabel(AppLocalizations l10n) {
    if (customDateRange == null) {
      return l10n.customRange;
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
    final l10n = AppLocalizations.of(context)!;
    return SizedBox(
      height: 42,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _buildDateChip(label: l10n.allTime, option: DateFilterOption.allTime),
          _buildDateChip(label: l10n.today, option: DateFilterOption.today),
          _buildDateChip(
            label: l10n.yesterday,
            option: DateFilterOption.yesterday,
          ),
          _buildDateChip(
            label: l10n.thisWeek,
            option: DateFilterOption.thisWeek,
          ),
          _buildDateChip(
            label: l10n.thisMonth,
            option: DateFilterOption.thisMonth,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: FilterChip(
              selected: selectedOption == DateFilterOption.customRange,
              label: Text(_getDateFilterLabel(l10n)),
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
