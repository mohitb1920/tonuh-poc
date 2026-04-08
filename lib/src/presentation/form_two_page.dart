import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class FormTwoPage extends StatefulWidget {
  const FormTwoPage({super.key});

  @override
  State<FormTwoPage> createState() => _FormTwoPageState();
}

class _FormTwoPageState extends State<FormTwoPage> {
  static const _ageKey = 'age';
  static const _ageAtFirstPeriodKey = 'ageAtFirstPeriod';
  static const _irregularPeriodsKey = 'irregularPeriods';
  static const _ageAtFirstChildbirthKey = 'ageAtFirstChildbirth';
  static const _breastfeedingHistoryKey = 'breastfeedingHistory';
  static const _familyHistoryKey = 'familyHistory';
  static const _ethnicityKey = 'ethnicity';
  static const _minAgeValidationKey = 'minAge';
  static String _boolToCode(bool v) => v ? 'yes' : 'no';
  static String _boolToYesNo(bool v) => v ? 'Yes' : 'No';

  static const _ethnicityOptions = [
    'General',
    'Scheduled Caste',
    'Scheduled Tribe',
    'Other Backward Class',
    'Other',
  ];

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
      _ageKey: FormControl<String>(
        validators: [
          Validators.required,
          Validators.number(),
          Validators.delegate(_minAgeValidator),
        ],
      ),
      _ageAtFirstPeriodKey: FormControl<String>(
        validators: [Validators.required, Validators.number()],
      ),
      // Dropdowns: keep initial value null so the field is empty until user selects.
      _irregularPeriodsKey: FormControl<bool>(validators: [Validators.required]),
      _ageAtFirstChildbirthKey: FormControl<String>(),
      _breastfeedingHistoryKey:
          FormControl<String>(validators: [Validators.required]),
      _familyHistoryKey: FormControl<bool>(validators: [Validators.required]),
      _ethnicityKey: FormControl<String>(
        validators: [Validators.required],
      ),
    });
  }

  int _calculateRiskScore(FormGroup formGroup) {
    final age = int.tryParse('${formGroup.control(_ageKey).value ?? ''}') ?? 0;
    final ageAtFirstPeriod = int.tryParse(
            '${formGroup.control(_ageAtFirstPeriodKey).value ?? ''}') ??
        0;
    final irregularPeriods =
        formGroup.control(_irregularPeriodsKey).value as bool? ?? false;
    final familyHistory =
        formGroup.control(_familyHistoryKey).value as bool? ?? false;
    final breastfeeding =
        formGroup.control(_breastfeedingHistoryKey).value as String? ??
            'Less than 24 months';

    var score = 20 + Random().nextInt(35);
    if (age > 40) score += 10;
    if (ageAtFirstPeriod < 12) score += 10;
    if (irregularPeriods) score += 12;
    if (familyHistory) score += 15;
    if (breastfeeding == 'Less than 24 months') score += 8;
    return score.clamp(0, 100);
  }

  Future<void> _submit(FormGroup formGroup) async {
    final formBloc = context.read<FormBloc>();
    final connectivityResult = await Connectivity().checkConnectivity();
    final isOnline = connectivityResult.contains(ConnectivityResult.wifi) ||
        connectivityResult.contains(ConnectivityResult.mobile);
    if (!mounted) return;

    if (!isOnline) {
      await DigitFeedback.showInfoDialog(
        context,
        title: 'No internet',
        message: 'You are offline. Form-2 will be saved locally.',
      );
    }

    formGroup.markAllAsTouched();
    if (!formGroup.valid) return;

    final age = int.tryParse('${formGroup.control(_ageKey).value ?? ''}');
    final ageAtFirstPeriod =
        int.tryParse('${formGroup.control(_ageAtFirstPeriodKey).value ?? ''}');
    final ageAtFirstChildbirth = int.tryParse(
        '${formGroup.control(_ageAtFirstChildbirthKey).value ?? ''}');

    if (age == null || ageAtFirstPeriod == null) return;

    final riskScore = _calculateRiskScore(formGroup);
    final riskLevel = riskScore >= 60 ? 'High' : 'Low';

    if (!mounted) return;
    await DigitFeedback.showInfoDialog(
      context,
      title: 'Risk Score',
      message: 'Calculated risk score is $riskScore ($riskLevel).',
      actionLabel: 'Continue',
    );

    formBloc.add(
      AddFormTwoEntryRequested(
        age: age,
        ageAtFirstPeriod: ageAtFirstPeriod,
        irregularPeriods:
            formGroup.control(_irregularPeriodsKey).value as bool? ?? false,
        ageAtFirstChildbirth: ageAtFirstChildbirth,
        breastfeedingHistory:
            formGroup.control(_breastfeedingHistoryKey).value as String? ??
                'Less than 24 months',
        familyHistory:
            formGroup.control(_familyHistoryKey).value as bool? ?? false,
        ethnicity: formGroup.control(_ethnicityKey).value as String? ??
            _ethnicityOptions.first,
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
      title: 'Reproductive Form',
      body: ReactiveFormBuilder(
        form: _buildForm,
        builder: (context, formGroup, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                DigitReactiveTextField(
                  formControlName: _ageAtFirstPeriodKey,
                  labelText: 'Age at First Period',
                  keyboardType: TextInputType.number,
                  validationMessages: {
                    ValidationMessage.required: (_) =>
                        'Enter age at first period',
                    ValidationMessage.number: (_) => 'Enter valid number',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<bool>(
                  formControlName: _irregularPeriodsKey,
                  labelText: 'Irregular Periods',
                  items: [true, false],
                  itemToCode: _boolToCode,
                  itemToName: _boolToYesNo,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select an option',
                  },
                ),
                const SizedBox(height: 12),
                const DigitReactiveTextField(
                  formControlName: _ageAtFirstChildbirthKey,
                  keyboardType: TextInputType.number,
                  labelText: 'Age at First Childbirth (if applicable)',
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<String>(
                  formControlName: _breastfeedingHistoryKey,
                  labelText: 'Breastfeeding History',
                  items: const [
                    'Less than 24 months',
                    'Greater than 24 months',
                  ],
                  itemToCode: (v) => v,
                  itemToName: (v) => v,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select breastfeeding history',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<bool>(
                  formControlName: _familyHistoryKey,
                  labelText: 'Family History of Breast Cancer',
                  items: [true, false],
                  itemToCode: _boolToCode,
                  itemToName: _boolToYesNo,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select an option',
                  },
                ),
                const SizedBox(height: 12),
                DigitReactiveDropdownField<String>(
                  formControlName: _ethnicityKey,
                  labelText: 'Ethnicity',
                  items: _ethnicityOptions,
                  itemToCode: (v) => v,
                  itemToName: (v) => v,
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select ethnicity',
                  },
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
