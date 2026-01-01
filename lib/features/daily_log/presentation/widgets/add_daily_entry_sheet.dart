import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/constants/symptoms.dart';
import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/features/daily_log/domain/entity/daily_entry_entity.dart';
import 'package:healthify_me/features/daily_log/presentation/cubit/daily_log_cubit.dart';

class AddDailyEntrySheet extends StatefulWidget {
  final DateTime selectedDate;

  const AddDailyEntrySheet({super.key, required this.selectedDate});

  @override
  State<AddDailyEntrySheet> createState() => _AddDailyEntrySheetState();
}

class _AddDailyEntrySheetState extends State<AddDailyEntrySheet> {
  final _sleepController = TextEditingController();
  final _sedentaryController = TextEditingController();
  final _stepsController = TextEditingController();
  final _notesController = TextEditingController();

  int _sleepQuality = 3;
  int _waterGlasses = 4;
  int _mood = 3;
  final Set<Symptom> _symptoms = {};

  @override
  void dispose() {
    _sleepController.dispose();
    _sedentaryController.dispose();
    _stepsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Sleep'),
                  _buildSleepSection(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Hydration'),
                  _buildWaterSection(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Activity'),
                  _buildSedentaryInput(),
                  const SizedBox(height: 12),
                  _buildStepsInput(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Mood'),
                  _buildMoodSelector(),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Symptoms'),
                  _buildSymptomsSection(),
                  const SizedBox(height: 16),
                  _buildNotesInput(),
                  const SizedBox(height: 24),
                  _buildSaveButton(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.background)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF9800).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.insights, color: Color(0xFFFF9800)),
          ),
          const SizedBox(width: 12),
          Text(
            'Daily Stats',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildSleepSection() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _sleepController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: TextStyle(color: AppColors.textPrimary),
                decoration: InputDecoration(
                  labelText: 'Hours slept',
                  prefixIcon: Icon(Icons.bedtime, color: AppColors.primary),
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              'Sleep quality:',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            const Spacer(),
            ...List.generate(5, (i) {
              final value = i + 1;
              final selected = _sleepQuality == value;
              return GestureDetector(
                onTap: () => setState(() => _sleepQuality = value),
                child: Container(
                  margin: const EdgeInsets.only(left: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '⭐' * value,
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }

  Widget _buildWaterSection() {
    return Row(
      children: [
        const Text('💧', style: TextStyle(fontSize: 24)),
        const SizedBox(width: 12),
        Expanded(
          child: Slider(
            value: _waterGlasses.toDouble(),
            min: 0,
            max: 15,
            divisions: 15,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _waterGlasses = v.toInt()),
          ),
        ),
        Container(
          width: 50,
          alignment: Alignment.center,
          child: Text(
            '$_waterGlasses',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ),
        Text('glasses', style: TextStyle(color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildSedentaryInput() {
    return TextFormField(
      controller: _sedentaryController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: 'Hours sitting/sedentary',
        prefixIcon: Icon(Icons.chair, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildStepsInput() {
    return TextFormField(
      controller: _stepsController,
      keyboardType: TextInputType.number,
      style: TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: 'Steps walked',
        hintText: 'e.g., 5000',
        prefixIcon: Icon(Icons.directions_walk, color: AppColors.primary),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildMoodSelector() {
    const emojis = ['😢', '😔', '😐', '🙂', '😁'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(5, (i) {
        final value = i + 1;
        final selected = _mood == value;
        return GestureDetector(
          onTap: () => setState(() => _mood = value),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.primary.withValues(alpha: 0.2)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
            child: Text(emojis[i], style: const TextStyle(fontSize: 28)),
          ),
        );
      }),
    );
  }

  Widget _buildSymptomsSection() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: Symptom.values.map((symptom) {
        final selected = _symptoms.contains(symptom);
        return FilterChip(
          label: Text(symptom.displayName),
          selected: selected,
          onSelected: (value) {
            setState(() {
              if (value) {
                _symptoms.add(symptom);
              } else {
                _symptoms.remove(symptom);
              }
            });
          },
          selectedColor: AppColors.error.withValues(alpha: 0.2),
          checkmarkColor: AppColors.error,
          backgroundColor: AppColors.background,
          labelStyle: TextStyle(
            fontSize: 13,
            color: selected ? AppColors.error : AppColors.textSecondary,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildNotesInput() {
    return TextFormField(
      controller: _notesController,
      maxLines: 2,
      style: TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: 'Notes (optional)',
        prefixIcon: Icon(Icons.note, color: AppColors.textHint),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _save,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF9800),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Save Daily Stats',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _save() {
    final entity = DailyEntryEntity(
      date: widget.selectedDate,
      sleepHours: double.tryParse(_sleepController.text),
      sleepQuality: _sleepQuality,
      sedentaryHours: double.tryParse(_sedentaryController.text),
      waterGlasses: _waterGlasses,
      steps: int.tryParse(_stepsController.text),
      symptoms: _symptoms.toList(),
      mood: _mood,
      notes: _notesController.text.isNotEmpty ? _notesController.text : null,
    );

    context.read<DailyLogCubit>().saveDailyEntry(entity);
    Navigator.pop(context);
  }
}
