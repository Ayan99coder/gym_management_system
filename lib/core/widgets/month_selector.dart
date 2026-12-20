import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../utils/date_utils.dart';

/// Month stepper (`< December 2026 >`) with an interactive month/year picker dialog.
class MonthSelector extends StatelessWidget {
  const MonthSelector({
    super.key,
    required this.monthKey,
    required this.onChanged,
  });

  final String monthKey;
  final ValueChanged<String> onChanged;

  Future<void> _pickMonth(BuildContext context) async {
    final selected = await showDialog<String>(
      context: context,
      builder: (_) => _MonthPickerDialog(initialMonthKey: monthKey),
    );
    if (selected != null) {
      onChanged(selected);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isCurrentMonth = monthKey == AppDateUtils.currentMonthKey();

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          children: [
            IconButton(
              tooltip: 'Previous month',
              onPressed: () => onChanged(AppDateUtils.previousMonth(monthKey)),
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => _pickMonth(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppDateUtils.formatMonthLabel(monthKey),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_drop_down, size: 20),
                            ],
                          ),
                          if (!isCurrentMonth)
                            Text(
                              'Not current month',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: theme.colorScheme.primary,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Next month',
              onPressed: () => onChanged(AppDateUtils.nextMonth(monthKey)),
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthPickerDialog extends StatefulWidget {
  const _MonthPickerDialog({required this.initialMonthKey});

  final String initialMonthKey;

  @override
  State<_MonthPickerDialog> createState() => _MonthPickerDialogState();
}

class _MonthPickerDialogState extends State<_MonthPickerDialog> {
  late int _year;
  late int _selectedMonth;

  @override
  void initState() {
    super.initState();
    final parsed = AppDateUtils.parseMonthKey(widget.initialMonthKey);
    _year = parsed.year;
    _selectedMonth = parsed.month;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => setState(() => _year--),
            icon: const Icon(Icons.chevron_left),
          ),
          Text('$_year', style: theme.textTheme.titleLarge),
          IconButton(
            onPressed: () => setState(() => _year++),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
      content: SizedBox(
        width: 300,
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: 12,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.1,
          ),
          itemBuilder: (context, index) {
            final month = index + 1;
            final label = DateFormat('MMM').format(DateTime(_year, month));
            final isSelected = month == _selectedMonth;
            return ChoiceChip(
              label: Center(child: Text(label)),
              selected: isSelected,
              onSelected: (_) {
                Navigator.of(context).pop(
                  AppDateUtils.monthKeyFromDate(DateTime(_year, month)),
                );
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () =>
              Navigator.of(context).pop(AppDateUtils.currentMonthKey()),
          child: const Text('Current Month'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
