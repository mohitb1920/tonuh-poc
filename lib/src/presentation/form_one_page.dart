import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/data/models/form_enums.dart';
import 'package:tanuh_poc/src/services/form_one_combined_risk.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

enum _MultiImageSource { gallery, files }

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
      _cigaretteKey:
          FormControl<HabitStatus>(validators: [Validators.required]),
      _smokelessKey:
          FormControl<HabitStatus>(validators: [Validators.required]),
      _arecaKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _alcoholKey: FormControl<HabitStatus>(validators: [Validators.required]),
      _alcoholFrequencyKey: FormControl<String>(),
    });
  }

  Future<void> _pickImages() async {
    if (_imagePaths.length >= 8) {
      return;
    }
    if (!mounted) {
      return;
    }

    final source = await showModalBottomSheet<_MultiImageSource>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                'Select multiple images',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Gallery'),
              subtitle: const Text('Choose several photos at once'),
              onTap: () => Navigator.pop(ctx, _MultiImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.folder_open_outlined),
              title: const Text('Files'),
              subtitle: const Text('Browse and pick multiple image files'),
              onTap: () => Navigator.pop(ctx, _MultiImageSource.files),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (source == null || !mounted) {
      return;
    }

    final remaining = 8 - _imagePaths.length;
    final List<String> newPaths = [];

    switch (source) {
      case _MultiImageSource.gallery:
        final files = await ImagePicker().pickMultiImage();
        newPaths.addAll(files.map((f) => f.path));
        break;
      case _MultiImageSource.files:
        final result = await FilePicker.platform.pickFiles(
          type: FileType.image,
          allowMultiple: true,
          withData: false,
        );
        if (result != null) {
          for (final f in result.files) {
            final p = f.path;
            if (p != null && p.isNotEmpty) {
              newPaths.add(p);
            }
          }
        }
        break;
    }

    if (newPaths.isEmpty || !mounted) {
      return;
    }
    setState(() {
      for (final p in newPaths.take(remaining)) {
        if (!_imagePaths.contains(p)) {
          _imagePaths.add(p);
        }
      }
    });
  }

  void _removeImage(String path) {
    setState(() {
      _imagePaths.remove(path);
    });
  }

  /// Alcohol days/week for risk branching: [never] or missing frequency → 0.
  int _effectiveAlcoholFrequency(FormGroup formGroup) {
    final alcohol = formGroup.control(_alcoholKey).value as HabitStatus? ??
        HabitStatus.never;
    if (alcohol == HabitStatus.never) {
      return 0;
    }
    final parsed = int.tryParse(
      '${formGroup.control(_alcoholFrequencyKey).value ?? ''}',
    );
    return (parsed ?? 0).clamp(0, 7);
  }

  FormOneRiskInputs _riskInputsFromForm(FormGroup formGroup, int age) {
    return FormOneRiskInputs(
      age: age,
      gender: formGroup.control(_genderKey).value as Gender? ?? Gender.other,
      cigaretteBidi: formGroup.control(_cigaretteKey).value as HabitStatus? ??
          HabitStatus.never,
      smokelessTobacco:
          formGroup.control(_smokelessKey).value as HabitStatus? ??
              HabitStatus.never,
      arecaNut: formGroup.control(_arecaKey).value as HabitStatus? ??
          HabitStatus.never,
      alcohol: formGroup.control(_alcoholKey).value as HabitStatus? ??
          HabitStatus.never,
      alcoholFrequencyDays: _effectiveAlcoholFrequency(formGroup),
    );
  }

  Future<(int, String, String)> _evaluateRisk(
    FormGroup formGroup,
    List<String> imagePaths,
    int age,
  ) async {
    if (_effectiveAlcoholFrequency(formGroup) == 0) {
      return (
        0,
        'Low risk. No habit history revealed.',
        'Low risk. No habit history revealed.',
      );
    }
    return evaluateFormOneCombinedRisk(
      form: _riskInputsFromForm(formGroup, age),
      imagePaths: imagePaths,
    );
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
            alcoholFrequency < 0 ||
            alcoholFrequency > 7)) {
      if (!mounted) {
        return;
      }
      await DigitFeedback.showInfoDialog(
        context,
        title: 'Invalid alcohol frequency',
        message: 'Enter alcohol frequency between 0 and 7 days per week.',
      );
      return;
    }

    final runImageModel = _effectiveAlcoholFrequency(formGroup) > 0;
    var loadingShown = false;
    if (runImageModel && mounted) {
      loadingShown = true;
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => PopScope(
          canPop: false,
          child: Center(
            child: Card(
              margin: const EdgeInsets.all(32),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      'Scoring questionnaire and on-device MobileViT v2…',
                      style: Theme.of(ctx).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    late final (int, String, String) riskTuple;
    try {
      riskTuple = await _evaluateRisk(
        formGroup,
        List<String>.from(_imagePaths),
        age,
      );
    } finally {
      if (loadingShown && mounted) {
        final nav = Navigator.of(context);
        if (nav.canPop()) {
          nav.pop();
        }
      }
    }

    final (riskScore, riskLevel, _) = riskTuple;

    if (!mounted) {
      return;
    }
    // Material dialog keeps the form route mounted and uses a light dim (no blur) so
    // field values stay readable behind the popup.
    await _showRiskEvaluationDialog(
      riskScore: riskScore,
      riskLevel: riskLevel,
    );

    if (!mounted) {
      return;
    }

    final entryCountBefore = formBloc.state.totalRecordCount;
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

    await formBloc.stream.firstWhere(
      (s) => s.totalRecordCount > entryCountBefore,
    );

    if (!mounted) {
      return;
    }
    Navigator.of(context).pop();
  }

  /// Risk-only dialog: dimmed barrier without backdrop blur so the form stays visible.
  Future<void> _showRiskEvaluationDialog({
    required int riskScore,
    required String riskLevel,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.4),
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Risk Evaluation'),
          content: Text(
            'Risk score: $riskScore\nRisk level: $riskLevel',
            style: Theme.of(dialogContext).textTheme.bodyLarge,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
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
                  onChanged: (selectedState) {
                    if (selectedState == null) {
                      return;
                    }
                    final districts = _stateDistrictMap[selectedState]!;
                    formGroup.control(_districtKey).value = districts.first;
                  },
                  validationMessages: {
                    ValidationMessage.required: (_) => 'Select state',
                  },
                ),
                const SizedBox(height: 12),
                // Rebuild when state changes: ReactiveForm only listens to status, not values.
                ReactiveValueListenableBuilder<String>(
                  formControlName: _stateKey,
                  builder: (context, stateControl, _) {
                    final selectedState = stateControl.value;
                    final districts =
                        (_stateDistrictMap[selectedState] ?? const <String>[])
                            .cast<String>()
                            .toList();
                    return DigitReactiveDropdownField<String>(
                      formControlName: _districtKey,
                      labelText: 'District',
                      items: districts,
                      itemToCode: (v) => v,
                      itemToName: (v) => v,
                      validationMessages: {
                        ValidationMessage.required: (_) => 'Select district',
                      },
                    );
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
                const DigitReactiveTextField(
                  formControlName: _alcoholFrequencyKey,
                  labelText: 'Alcohol Frequency (days/week)',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                DigitElevatedButton(
                  label: 'Select multiple images (${_imagePaths.length}/8)',
                  onPressed: _pickImages,
                  prefixIcon: Icons.add_photo_alternate_outlined,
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
