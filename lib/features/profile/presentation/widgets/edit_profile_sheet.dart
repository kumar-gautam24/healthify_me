import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:healthify_me/core/constants/symptoms.dart';
import 'package:healthify_me/core/theme/app_colors.dart';
import 'package:healthify_me/features/profile/domain/entity/profile_entity.dart';
import 'package:healthify_me/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:healthify_me/features/profile/presentation/cubit/profile_state.dart';

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key});

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _goalWeightController = TextEditingController();
  final _calorieController = TextEditingController();
  final _proteinController = TextEditingController();
  final _waterController = TextEditingController();

  Gender? _gender;
  ActivityLevel? _activityLevel;
  String? _profileId;
  DateTime? _createdAt;

  @override
  void initState() {
    super.initState();
    _loadCurrentProfile();
  }

  void _loadCurrentProfile() {
    final state = context.read<ProfileCubit>().state;
    if (state is ProfileLoaded) {
      final p = state.profile;
      _profileId = p.id;
      _createdAt = p.createdAt;
      _nameController.text = p.name ?? '';
      _ageController.text = p.age?.toString() ?? '';
      _heightController.text = p.heightCm?.toString() ?? '';
      _weightController.text = p.currentWeight?.toString() ?? '';
      _goalWeightController.text = p.goalWeight?.toString() ?? '';
      _calorieController.text = p.dailyCalorieGoal?.toString() ?? '';
      _proteinController.text = p.dailyProteinGoal?.toString() ?? '';
      _waterController.text = p.dailyWaterGoal?.toString() ?? '';
      _gender = p.gender;
      _activityLevel = p.activityLevel;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _goalWeightController.dispose();
    _calorieController.dispose();
    _proteinController.dispose();
    _waterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileSaved) {
          Navigator.pop(context);
        }
      },
      child: Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            _buildHandle(),
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('Personal Info'),
                      _buildTextField(_nameController, 'Name', Icons.person),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              _ageController,
                              'Age',
                              Icons.cake,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: _buildGenderDropdown()),
                        ],
                      ),
                      _buildTextField(
                        _heightController,
                        'Height (cm)',
                        Icons.height,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 16),
                      _buildSectionTitle('Weight'),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              _weightController,
                              'Current (kg)',
                              Icons.monitor_weight,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              _goalWeightController,
                              'Goal (kg)',
                              Icons.flag,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildSectionTitle('Activity Level'),
                      _buildActivityDropdown(),
                      const SizedBox(height: 16),
                      _buildSectionTitle('Daily Goals'),
                      _buildTextField(
                        _calorieController,
                        'Calorie Goal',
                        Icons.local_fire_department,
                        keyboardType: TextInputType.number,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _buildTextField(
                              _proteinController,
                              'Protein (g)',
                              Icons.egg,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              _waterController,
                              'Water (glasses)',
                              Icons.water_drop,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      _buildSaveButton(),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.textHint,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text(
            'Edit Profile',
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

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.textHint),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildGenderDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<Gender>(
        value: _gender,
        decoration: InputDecoration(
          labelText: 'Gender',
          prefixIcon: Icon(Icons.wc, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.textHint),
          ),
        ),
        dropdownColor: AppColors.surface,
        items: Gender.values
            .map((g) => DropdownMenuItem(value: g, child: Text(g.label)))
            .toList(),
        onChanged: (v) => setState(() => _gender = v),
      ),
    );
  }

  Widget _buildActivityDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<ActivityLevel>(
        value: _activityLevel,
        decoration: InputDecoration(
          labelText: 'Activity Level',
          prefixIcon: Icon(Icons.directions_run, color: AppColors.primary),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.textHint),
          ),
        ),
        dropdownColor: AppColors.surface,
        items: ActivityLevel.values
            .map(
              (a) => DropdownMenuItem(
                value: a,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(a.label),
                    Text(
                      a.description,
                      style: TextStyle(fontSize: 12, color: AppColors.textHint),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
        onChanged: (v) => setState(() => _activityLevel = v),
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _save,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Save Profile',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _save() {
    final profile = ProfileEntity(
      id: _profileId,
      name: _nameController.text.isNotEmpty ? _nameController.text : null,
      age: int.tryParse(_ageController.text),
      heightCm: double.tryParse(_heightController.text),
      gender: _gender,
      currentWeight: double.tryParse(_weightController.text),
      goalWeight: double.tryParse(_goalWeightController.text),
      dailyCalorieGoal: int.tryParse(_calorieController.text),
      dailyProteinGoal: int.tryParse(_proteinController.text),
      dailyWaterGoal: int.tryParse(_waterController.text),
      activityLevel: _activityLevel,
      createdAt: _createdAt,
    );

    context.read<ProfileCubit>().saveProfile(profile);
  }
}
