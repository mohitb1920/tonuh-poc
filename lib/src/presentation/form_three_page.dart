import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:tanuh_poc/src/bloc/form_bloc.dart';
import 'package:tanuh_poc/src/bloc/form_event.dart';
import 'package:tanuh_poc/src/widgets/digit_components.dart';

class FormThreePage extends StatefulWidget {
  const FormThreePage({super.key});

  @override
  State<FormThreePage> createState() => _FormThreePageState();
}

class _FormThreePageState extends State<FormThreePage> {
  static const _questions = [
    'Little interest or pleasure in doing things',
    'Feeling down, depressed, or hopeless',
    'Trouble falling or staying asleep, or sleeping too much',
    'Feeling tired or having little energy',
    'Poor appetite or overeating',
    'Feeling bad about yourself',
    'Trouble concentrating on things',
    'Moving/speaking slowly or being restless',
    'Thoughts that you would be better off dead or self-harm',
  ];

  FormGroup _buildForm() {
    final controls = <String, Object>{};
    for (var i = 0; i < _questions.length; i++) {
      // Dropdown: keep initial value null so the field is empty until user selects.
      controls['q$i'] = FormControl<int>(validators: [Validators.required]);
    }
    return fb.group(controls);
  }

  String _severityFromScore(int score) {
    if (score <= 4) return 'Minimal';
    if (score <= 9) return 'Mild';
    if (score <= 14) return 'Moderate';
    if (score <= 19) return 'Moderately severe';
    return 'Severe';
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
        message: 'You are offline. Form-3 will be saved locally.',
      );
    }

    formGroup.markAllAsTouched();
    if (!formGroup.valid) return;

    final answers = List<int>.generate(
      _questions.length,
      (i) => formGroup.control('q$i').value as int? ?? 0,
    );
    final total = answers.fold<int>(0, (prev, e) => prev + e);
    final severity = _severityFromScore(total);

    if (!mounted) return;
    await DigitFeedback.showInfoDialog(
      context,
      title: 'PHQ-9 Result',
      message: 'Total Score: $total\nSeverity: $severity',
      actionLabel: 'Continue',
    );

    formBloc.add(
      AddFormThreeEntryRequested(
        answers: answers,
        totalScore: total,
        severity: severity,
      ),
    );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DigitPageScaffold(
      title: 'Health Form-3 (PHQ-9)',
      body: ReactiveFormBuilder(
        form: _buildForm,
        builder: (context, formGroup, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const DigitText(
                  'Over the last 2 weeks, how often have you been bothered by the following problems?',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                ...List.generate(_questions.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PhqQuestionTile(
                      index: index + 1,
                      question: _questions[index],
                      controlName: 'q$index',
                    ),
                  );
                }),
                const SizedBox(height: 8),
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

class _PhqQuestionTile extends StatelessWidget {
  const _PhqQuestionTile({
    required this.index,
    required this.question,
    required this.controlName,
  });

  final int index;
  final String question;
  final String controlName;

  @override
  Widget build(BuildContext context) {
    return DigitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DigitText(
            '$index. $question',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          // DigitText(
          //   'Select response (0-3)',
          //   style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          // ),
          // const SizedBox(height: 8),
          DigitReactiveDropdownField<int>(
            formControlName: controlName,
            items: const [0, 1, 2, 3],
            itemToCode: (v) => v.toString(),
            itemToName: (v) {
              switch (v) {
                case 0:
                  return 'Not at all - 0';
                case 1:
                  return 'Several days - 1';
                case 2:
                  return 'More than half the days - 2';
                case 3:
                  return 'Nearly every day - 3';
                default:
                  return v.toString();
              }
            },
            validationMessages: {
              ValidationMessage.required: (_) => 'Select an option',
            },
          ),
        ],
      ),
    );
  }
}
