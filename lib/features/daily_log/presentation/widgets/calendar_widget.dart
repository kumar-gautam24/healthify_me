import 'package:flutter/material.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/core/utils/date_utils.dart';

class CalendarWidget extends StatelessWidget {
  final DateTime displayedMonth;
  final DateTime selectedDate;
  final Set<DateTime> datesWithLogs;
  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<DateTime> onMonthChanged;

  const CalendarWidget({
    super.key,
    required this.displayedMonth,
    required this.selectedDate,
    required this.datesWithLogs,
    required this.onDateSelected,
    required this.onMonthChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [_buildHeader(), _buildWeekDays(), _buildDaysGrid()],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: Icon(Icons.chevron_left, color: AppColors.textPrimary),
            onPressed: () =>
                onMonthChanged(AppDateUtils.previousMonth(displayedMonth)),
          ),
          GestureDetector(
            onTap: () => onMonthChanged(DateTime.now()),
            child: Text(
              AppDateUtils.formatMonthYear(displayedMonth),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.chevron_right, color: AppColors.textPrimary),
            onPressed: () =>
                onMonthChanged(AppDateUtils.nextMonth(displayedMonth)),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekDays() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: AppDateUtils.weekDays.map((day) {
          return Expanded(
            child: Center(
              child: Text(
                day,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textHint,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDaysGrid() {
    final dates = AppDateUtils.getMonthDates(displayedMonth);
    final rows = (dates.length / 7).ceil();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: List.generate(rows, (rowIndex) {
          return Row(
            children: List.generate(7, (colIndex) {
              final index = rowIndex * 7 + colIndex;
              if (index >= dates.length) {
                return const Expanded(child: SizedBox());
              }
              return Expanded(child: _buildDayCell(dates[index]));
            }),
          );
        }),
      ),
    );
  }

  Widget _buildDayCell(DateTime? date) {
    if (date == null) return const SizedBox(height: 44);

    final isSelected = AppDateUtils.isSameDay(date, selectedDate);
    final isToday = AppDateUtils.isToday(date);
    final hasLog = datesWithLogs.any((d) => AppDateUtils.isSameDay(d, date));
    final isFuture = date.isAfter(DateTime.now());

    return GestureDetector(
      onTap: isFuture ? null : () => onDateSelected(date),
      child: Container(
        height: 44,
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : isToday
              ? AppColors.primary.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Text(
              '${date.day}',
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected || isToday
                    ? FontWeight.w600
                    : FontWeight.normal,
                color: isSelected
                    ? Colors.white
                    : isFuture
                    ? AppColors.textHint.withValues(alpha: 0.5)
                    : AppColors.textPrimary,
              ),
            ),
            if (hasLog && !isSelected)
              Positioned(
                bottom: 6,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
