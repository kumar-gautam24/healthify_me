import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/core/theme/app_dimensions.dart';
import 'package:healthify_me/core/utils/date_utils.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_cubit.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_state.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/calendar_widget.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/day_log_view.dart';
import 'package:healthify_me/features/daily_log/presentation/widgets/add_entry_sheet.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({super.key});

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DailyLogCubit>().init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Daily Logs'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            onPressed: _goToToday,
            tooltip: 'Go to today',
          ),
        ],
      ),
      body: BlocBuilder<DailyLogCubit, DailyLogState>(
        builder: (context, state) {
          if (state is DailyLogLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is DailyLogLoaded) {
            return _LogsContent(state: state);
          }

          if (state is DailyLogError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline, size: 48, color: AppColors.error),
                  const SizedBox(height: 16),
                  Text(state.message, style: TextStyle(color: AppColors.error)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<DailyLogCubit>().init(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntry(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Add Entry'),
      ),
    );
  }

  void _goToToday() {
    final today = AppDateUtils.startOfDay(DateTime.now());
    context.read<DailyLogCubit>().selectDate(today);
    context.read<DailyLogCubit>().changeMonth(today);
  }

  void _showAddEntry(BuildContext context) {
    final state = context.read<DailyLogCubit>().state;
    if (state is! DailyLogLoaded) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<DailyLogCubit>(),
        child: AddEntrySheet(selectedDate: state.selectedDate),
      ),
    );
  }
}

class _LogsContent extends StatelessWidget {
  final DailyLogLoaded state;

  const _LogsContent({required this.state});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity == null) return;

        final cubit = context.read<DailyLogCubit>();
        if (details.primaryVelocity! > 0) {
          // Swipe right - previous month
          cubit.changeMonth(AppDateUtils.previousMonth(state.displayedMonth));
        } else if (details.primaryVelocity! < 0) {
          // Swipe left - next month
          cubit.changeMonth(AppDateUtils.nextMonth(state.displayedMonth));
        }
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMd),
              child: CalendarWidget(
                displayedMonth: state.displayedMonth,
                selectedDate: state.selectedDate,
                datesWithLogs: state.datesWithLogs,
                onDateSelected: (date) {
                  context.read<DailyLogCubit>().selectDate(date);
                },
                onMonthChanged: (month) {
                  context.read<DailyLogCubit>().changeMonth(month);
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.paddingMd,
                vertical: 8,
              ),
              child: _buildDateHeader(),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingMd,
            ),
            sliver: SliverToBoxAdapter(
              child: DayLogView(
                foodLogs: state.foodLogs,
                weightLog: state.weightLog,
                measurement: state.measurement,
                dailyEntry: state.dailyEntry,
                selectedDate: state.selectedDate,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  Widget _buildDateHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            AppDateUtils.formatRelative(state.selectedDate),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        if (state.totalCalories > 0)
          Text(
            '${state.totalCalories} cal',
            style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
          ),
        const Spacer(),
        if (state.junkFoodCount > 0)
          _buildBadge('🍔 ${state.junkFoodCount}', AppColors.error),
        if (state.healthyFoodCount > 0)
          _buildBadge('🥗 ${state.healthyFoodCount}', AppColors.success),
      ],
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
