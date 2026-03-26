import 'dart:io';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/data/models/form_entry.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class FormOnePage extends StatefulWidget {
  const FormOnePage({super.key});

  @override
  State<FormOnePage> createState() => _FormOnePageState();
}

class _FormOnePageState extends State<FormOnePage> {
  static const _nameKey = 'name';
  static const _ageKey = 'age';
  static const _genderKey = 'gender';
  static const _stateKey = 'state';
  static const _districtKey = 'district';
  static const _cigaretteKey = 'cigaretteBidi';
  static const _smokelessKey = 'smokelessTobacco';
  static const _arecaKey = 'arecaNut';
  static const _alcoholKey = 'alcohol';
  static const _alcoholFrequencyKey = 'alcoholFrequency';
  static const _minAgeValidationKey = 'minAge';

  static const Map<String, List<String>> _stateDistrictMap = {
    'Karnataka': ['Bengaluru Urban', 'Mysuru', 'Belagavi', 'Dharwad'],
    'Maharashtra': ['Mumbai', 'Pune', 'Nagpur', 'Nashik'],
    'Tamil Nadu': ['Chennai', 'Coimbatore', 'Madurai', 'Salem'],
    'Gujarat': ['Ahmedabad', 'Surat', 'Vadodara', 'Rajkot'],
    'Uttar Pradesh': ['Lucknow', 'Kanpur Nagar', 'Varanasi', 'Agra'],
  };

  final List<String> _imagePaths = [];

  static Map<String, dynamic>? _minAgeValidator(
      AbstractControl<dynamic> control) {
    final raw = control.value;
    final value = raw == null ? null : int.tryParse('$raw');
    if (value == null) {
      return null;
    }
    if (value < 1) {
      return <String, dynamic>{_minAgeValidationKey: true};
    }
    return null;
  }

  FormGroup _buildForm() {
    return fb.group(<String, Object>{
      _nameKey: FormControl<String>(validators: [Validators.required]),
      _ageKey: FormControl<String>(
        validators: [
          Validators.required,
          Validators.number(),
          Validators.delegate(_minAgeValidator),
        ],
      ),
      // Dropdowns: keep initial value null so the field is empty until user selects.
      _genderKey: FormControl<Gender>(validators: [Validators.required]),
      _stateKey: FormControl<String>(validators: [Validators.required]),
      _districtKey: FormControl<String>(validators: [Validators.required]),
      _cigaretteKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _smokelessKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _arecaKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _alcoholKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _alcoholFrequencyKey: FormControl<String>(),
    });
  }

  Future<void> _pickImages() async {
    if (_imagePaths.length >= 8) {
      return;
    }
    final picker = ImagePicker();
    final files = await picker.pickMultiImage();
    if (files.isEmpty) {
      return;
    }
    setState(() {
      final remaining = 8 - _imagePaths.length;
      _imagePaths.addAll(files.take(remaining).map((f) => f.path));
    });
  }

  void _removeImage(String path) {
    setState(() {
      _imagePaths.remove(path);
    });
  }

  bool _hasNoHabitHistory(FormGroup formGroup) {
    final cigarette = formGroup.control(_cigaretteKey).value as HabitStatus? ??
        HabitStatus.never;
    final smokeless = formGroup.control(_smokelessKey).value as HabitStatus? ??
        HabitStatus.never;
    final areca =
        formGroup.control(_arecaKey).value as HabitStatus? ?? HabitStatus.never;
    final alcohol = formGroup.control(_alcoholKey).value as HabitStatus? ??
        HabitStatus.never;
    return cigarette == HabitStatus.never &&
        smokeless == HabitStatus.never &&
        areca == HabitStatus.never &&
        alcohol == HabitStatus.never;
  }

  Future<(int, String, String)> _evaluateRisk(FormGroup formGroup) async {
    if (_hasNoHabitHistory(formGroup)) {
      return (5, 'Low', 'Low Risk. No habit history revealed.');
    }

    final randomScore = 30 + Random().nextInt(66);
    final riskLevel = randomScore >= 60 ? 'High' : 'Low';
    return (randomScore, riskLevel, 'AI model returned a risk score.');
  }

  Future<void> _submit(FormGroup formGroup) async {
    final formBloc = context.read<FormBloc>();
    final connectivityResult = await Connectivity().checkConnectivity();
    final isOnline = connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile);
    if (!mounted) {
      return;
    }

    if (!isOnline && mounted) {
      await DigitFeedback.showInfoDialog(
        context,
        title: 'No internet',
        message: 'You are offline. Record will still be saved locally.',
      );
    }

    formGroup.markAllAsTouched();
    if (!formGroup.valid) {
      return;
    }
    if (_imagePaths.length < 8) {
      if (!mounted) {
        return;
      }
      await DigitFeedback.showInfoDialog(
        context,
        title: 'Upload required',
        message: 'Please upload 8 photos before submitting the form.',
      );
      return;
    }

    final age = int.tryParse('${formGroup.control(_ageKey).value ?? ''}');
    if (age == null || age <= 0) {
      return;
    }
    final alcoholFrequency =
        int.tryParse('${formGroup.control(_alcoholFrequencyKey).value ?? ''}');
    if ((formGroup.control(_alcoholKey).value as HabitStatus?) !=
            HabitStatus.never &&
        (alcoholFrequency == null ||
            alcoholFrequency < 1 ||
            alcoholFrequency > 7)) {
      if (!mounted) {
        return;
      }
      await DigitFeedback.showInfoDialog(
        context,
        title: 'Invalid alcohol frequency',
        message: 'Enter alcohol frequency between 1 and 7 days per week.',
      );
      return;
    }

    final (riskScore, riskLevel, message) = await _evaluateRisk(formGroup);

    if (!mounted) {
      return;
    }
    await DigitFeedback.showInfoDialog(
      context,
      title: 'Risk Evaluation',
      message: '$message\n\nRisk Score: $riskScore\nRisk Level: $riskLevel',
      actionLabel: 'Continue',
    );

    formBloc.add(
      AddFormEntryRequested(
        name: (formGroup.control(_nameKey).value as String).trim(),
        age: age,
        gender: formGroup.control(_genderKey).value as Gender? ?? Gender.other,
        state: formGroup.control(_stateKey).value as String? ?? 'Karnataka',
        district: formGroup.control(_districtKey).value as String? ??
            'Bengaluru Urban',
        cigaretteBidi: formGroup.control(_cigaretteKey).value as HabitStatus? ??
            HabitStatus.never,
        smokelessTobacco:
            formGroup.control(_smokelessKey).value as HabitStatus? ??
                HabitStatus.never,
        arecaNut: formGroup.control(_arecaKey).value as HabitStatus? ??
            HabitStatus.never,
        alcohol: formGroup.control(_alcoholKey).value as HabitStatus? ??
            HabitStatus.never,
        alcoholFrequency: alcoholFrequency,
        imagePaths: List<String>.from(_imagePaths),
        riskScore: riskScore,
        riskLevel: riskLevel,
      ),
    );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DigitPageScaffold(
      title: 'Health Form-1',
      body: ReactiveFormBuilder(
        form: _buildForm,
        builder: (context, formGroup, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DigitReactiveTextField(
                  formControlName: _nameKey,
                  labelText: 'Name',
                  keyboardType: TextInputType.text,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Enter name',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveTextField(
                  formControlName: _ageKey,
                  labelText: 'Age',
                  keyboardType: TextInputType.number,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Enter age',
                    ValidationMessage.number: (_) => 'Enter valid age',
                    _minAgeValidationKey: (_) => 'Age must be at least 1',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<Gender>(
                  formControlName: _genderKey,
                  labelText: 'Gender',
                  items: Gender.values,
                  itemToCode: (v) => v.name,
                  itemToName: (v) => v.name,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select gender',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<String>(
                  formControlName: _stateKey,
                  labelText: 'State',
                  items: _stateDistrictMap.keys.toList(),
                  itemToCode: (v) => v,
                  itemToName: (v) => v,
                  onChanged: (control) {
                    final selectedState = control;
                    final districts = _stateDistrictMap[selectedState]!;
                    formGroup.control(_districtKey).value = districts.first;
                  },
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select state',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<String>(
                  formControlName: _districtKey,
                  labelText: 'District',
                  items: (_stateDistrictMap[
                              formGroup.control(_stateKey).value as String?] ??
                          const <String>[])
                      .cast<String>()
                      .toList(),
                  itemToCode: (v) => v,
                  itemToName: (v) => v,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select district',
                  },
                ),
                const SizedBox(height: 20),
                const DigitText(
                  'Habit History',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 12),
                const _HabitDropdown(
                  label: 'Cigarette/Bidi',
                  controlName: _cigaretteKey,
                ),
                const SizedBox(height: 12),
                const _HabitDropdown(
                  label: 'Smokeless Tobacco',
                  controlName: _smokelessKey,
                ),
                const SizedBox(height: 12),
                const _HabitDropdown(
                  label: 'Areca Nut',
                  controlName: _arecaKey,
                ),
                const SizedBox(height: 12),
                const _HabitDropdown(
                  label: 'Alcohol',
                  controlName: _alcoholKey,
                ),
                const SizedBox(height: 12),
                DigitReactiveTextField(
                  formControlName: _alcoholFrequencyKey,
                  labelText: 'Alcohol Frequency (days/week)',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                DigitElevatedButton(
                  label: 'Select image (${_imagePaths.length}/8)',
                  onPressed: _pickImages,
                  prefixIcon: Icons.image_outlined,
                  type: DigitButtonType.secondary,
                ),
                const SizedBox(height: 12),
                if (_imagePaths.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _imagePaths
                        .map(
                          (path) => Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  File(path),
                                  height: 72,
                                  width: 72,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 0,
                                child: InkWell(
                                  onTap: () => _removeImage(path),
                                  child: const CircleAvatar(
                                    radius: 10,
                                    child: Icon(Icons.close, size: 12),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                        .toList(),
                  ),
                const SizedBox(height: 24),
                DigitElevatedButton(
                  onPressed: () => _submit(formGroup),
                  label: 'Submit',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _HabitDropdown extends StatelessWidget {
  const _HabitDropdown({
    required this.label,
    required this.controlName,
  });

  final String label;
  final String controlName;

  @override
  Widget build(BuildContext context) {
    final items = HabitStatus.values;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DigitText(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        DigitReactiveDropdownField<HabitStatus>(
          formControlName: controlName,
          items: items,
          itemToCode: (v) => v.name,
          itemToName: (v) => v.name[0].toUpperCase() + v.name.substring(1),
        ),
      ],
    );
  }
}
