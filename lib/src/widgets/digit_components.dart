import 'package:digit_ui_components/digit_components.dart' as digit;
import 'package:digit_ui_components/widgets/atoms/pop_up_card.dart'
    as digit_popup_card;
import 'package:digit_ui_components/widgets/molecules/digit_card.dart'
    as digit_card;
import 'package:digit_ui_components/widgets/molecules/show_pop_up.dart'
    as digit_popup;
import 'package:digit_ui_components/widgets/atoms/text_block.dart'
    as digit_text_block;
import 'package:digit_ui_components/widgets/scrollable_content.dart'
    as digit_scrollable;
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

enum DigitButtonType { primary, secondary }

class DigitElevatedButton extends StatelessWidget {
  const DigitElevatedButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.prefixIcon,
    this.suffixIcon,
    this.type = DigitButtonType.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;

  /// Optional leading icon (Material); takes precedence over [icon] when both are set.
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final DigitButtonType type;

  @override
  Widget build(BuildContext context) {
    // digit_ui_components.DigitButton requires an onPressed callback; for a
    // disabled state we pass a no-op callback + `isDisabled: true`.
    final digitButtonType = type == DigitButtonType.secondary
        ? digit.DigitButtonType.secondary
        : digit.DigitButtonType.primary;

    return digit.DigitButton(
      label: label,
      onPressed: onPressed ?? () {},
      type: digitButtonType,
      size: digit.DigitButtonSize.medium,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      isDisabled: onPressed == null,
    );
  }
}

/// Backward compatible alias.
@Deprecated('Use DigitElevatedButton instead.')
class DigitButton extends StatelessWidget {
  const DigitButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.prefixIcon,
    this.suffixIcon,
    this.type = DigitButtonType.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final DigitButtonType type;

  @override
  Widget build(BuildContext context) {
    return DigitElevatedButton(
      label: label,
      onPressed: onPressed,
      icon: icon,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      type: type,
    );
  }
}

class DigitCard extends StatelessWidget {
  const DigitCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return digit_card.DigitCard(
      padding: padding,
      onPressed: onTap,
      cardType: digit.CardType.secondary,
      children: [child],
    );
  }
}

class DigitTextFormInput extends StatelessWidget {
  const DigitTextFormInput({
    super.key,
    this.controller,
    this.labelText,
    this.keyboardType,
    this.validator,
    this.maxLength,
    this.readOnly = false,
    this.onChanged,
  });

  final TextEditingController? controller;
  final String? labelText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final int? maxLength;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    // DIGIT input does its own validation internally; this wrapper keeps the
    // API compatibility but does not currently map `validator` -> DIGIT
    // validators.
    final label = labelText;

    Widget field = digit.DigitTextFormInput(
      controller: controller,
      // We render the label above the input (not as innerLabel/hint).
      innerLabel: null,
      keyboardType: keyboardType,
      maxLength: maxLength,
      readOnly: readOnly,
      onChange: onChanged,
      // ignore: invalid_use_of_protected_member
      // (validator is not used with DIGIT validations)
      errorMessage: null,
    );

    if (label == null || label.trim().isEmpty) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DigitText(
          label,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}

/// DIGIT + `reactive_forms` adapter for text inputs.
///
/// Note: This adapter uses a local `TextEditingController` and syncs it from
/// the reactive form control value.
class DigitReactiveTextField extends StatefulWidget {
  const DigitReactiveTextField({
    super.key,
    required this.formControlName,
    required this.labelText,
    this.keyboardType,
    this.maxLength,
    this.readOnly = false,
    this.validationMessages,
    this.showErrors,
  });

  final String formControlName;
  final String labelText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool readOnly;
  final Map<String, ValidationMessageFunction>? validationMessages;
  final ShowErrorsFunction? showErrors;

  @override
  State<DigitReactiveTextField> createState() => _DigitReactiveTextFieldState();
}

class _DigitReactiveTextFieldState extends State<DigitReactiveTextField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return digit.ReactiveWrapperField<String>(
      formControlName: widget.formControlName,
      validationMessages: widget.validationMessages,
      showErrors: widget.showErrors,
      builder: (field) {
        final value = (field.value ?? '').toString();

        // Keep controller in sync with the reactive value.
        if (_controller.text != value) {
          _controller.value = TextEditingValue(
            text: value,
            selection: TextSelection.collapsed(offset: value.length),
          );
        }

        final input = digit.DigitTextFormInput(
          controller: _controller,
          // We render the label above the input (not as innerLabel/hint).
          innerLabel: null,
          keyboardType: widget.keyboardType,
          maxLength: widget.maxLength,
          readOnly: widget.readOnly,
          errorMessage: field.errorText,
          onChange: (newValue) {
            field.didChange(newValue);
          },
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DigitText(
              widget.labelText,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            input,
          ],
        );
      },
    );
  }
}

/// DIGIT + `reactive_forms` adapter for dropdowns.
class DigitReactiveDropdownField<T> extends StatelessWidget {
  const DigitReactiveDropdownField({
    super.key,
    required this.formControlName,
    this.labelText,
    required this.items,
    required this.itemToCode,
    required this.itemToName,
    this.isSearchable = false,
    this.onChanged,
    this.validationMessages,
    this.showErrors,
  });

  final String formControlName;
  final String? labelText;
  final List<T> items;

  // Map reactive-form value -> digit dropdown item
  final String Function(T value) itemToCode;
  final String Function(T value) itemToName;

  final bool isSearchable;
  final void Function(T?)? onChanged;
  final Map<String, ValidationMessageFunction>? validationMessages;
  final ShowErrorsFunction? showErrors;

  @override
  Widget build(BuildContext context) {
    final codeToItem = <String, digit.DropdownItem>{};
    final codeToValue = <String, T>{};

    for (final v in items) {
      final code = itemToCode(v);
      final name = itemToName(v);
      codeToItem[code] = digit.DropdownItem(code: code, name: name);
      codeToValue[code] = v;
    }

    return digit.ReactiveWrapperField<T>(
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      builder: (field) {
        final currentValue = field.value;
        final currentCode =
            currentValue == null ? null : itemToCode(currentValue);
        final selectedOption =
            currentCode == null ? null : codeToItem[currentCode];

        final dropdown = digit.DigitDropdown<T>(
          items: codeToItem.values.toList(),
          selectedOption: selectedOption,
          isSearchable: isSearchable,
          readOnly: false,
          errorMessage: field.errorText,
          onSelect: (selectedItem) {
            final nextValue = codeToValue[selectedItem.code];
            field.didChange(nextValue);
            onChanged?.call(nextValue);
          },
        );

        final label = labelText;
        if (label == null || label.trim().isEmpty) {
          return dropdown;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DigitText(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            dropdown,
          ],
        );
      },
    );
  }
}

/// DIGIT + `reactive_forms` adapter for boolean switches (checkboxes).
class DigitReactiveCheckboxField extends StatelessWidget {
  const DigitReactiveCheckboxField({
    super.key,
    required this.formControlName,
    this.label,
    this.showErrors,
    this.validationMessages,
  });

  final String formControlName;
  final String? label;
  final ShowErrorsFunction? showErrors;
  final Map<String, ValidationMessageFunction>? validationMessages;

  @override
  Widget build(BuildContext context) {
    return digit.ReactiveWrapperField<bool>(
      formControlName: formControlName,
      validationMessages: validationMessages,
      showErrors: showErrors,
      builder: (field) {
        return digit.DigitCheckbox(
          label: label,
          value: field.value ?? false,
          onChanged: (newValue) => field.didChange(newValue),
        );
      },
    );
  }
}

class DigitPageScaffold extends StatelessWidget {
  const DigitPageScaffold({
    super.key,
    required this.title,
    required this.body,
    this.showBackButton = true,
  });

  final String title;
  final Widget body;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    void handleBack() {
      // Try rootNavigator first (as Digit components sometimes push/pop using
      // different navigator contexts), then fallback to the nearest one.
      final rootNavigator = Navigator.of(context, rootNavigator: true);
      if (rootNavigator.canPop()) {
        rootNavigator.pop();
        return;
      }

      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop();
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: DigitText(title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        leading: Navigator.canPop(context) && showBackButton
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.of(context).maybePop(),
              )
            : null,
      ),
      body: digit_scrollable.ScrollableContent(
        header: null, // ❌ remove DIGIT header
        children: [body],
      ),
    );

    // digit_scrollable.ScrollableContent(
    //   header: CustomHeaderMolecule(
    //     title: title,
    //     type: HeaderType.light,
    //     leadingDigitLogo: false,
    //     trailingDigitLogo: false,
    //     actionRequired: false,
    //     // With our local DIGIT fork, the mobile header lets a custom
    //     // `leadingWidget` handle its own taps (it won't be treated as a menu).
    //     onMenuTap: null,
    //     leadingWidget: showBackButton
    //         ? GestureDetector(
    //             behavior: HitTestBehavior.opaque,
    //             onTap: () {
    //               print("BACK CLICKED"); // debug
    //               Navigator.of(context).maybePop();
    //             },
    //             child: const Padding(
    //               padding: EdgeInsets.all(8.0),
    //               child: Icon(Icons.arrow_back),
    //             ),
    //           )
    //         : const SizedBox.shrink(),

    //     trailingWidget: null,
    //   ),
    //   children: [body],
    // );
  }
}

class DigitText extends StatelessWidget {
  const DigitText(
    this.data, {
    super.key,
    this.style,
  });

  final String data;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return digit_text_block.DigitTextBlock(
      description: data,
      descriptionStyle: style,
      // Avoid extra padding for "inline" text usage.
      padding: EdgeInsets.zero,
      spacing: 0,
    );
  }
}

class DigitSpacing extends StatelessWidget {
  const DigitSpacing(this.size, {super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: size, width: size);
  }
}

class DigitFeedback {
  static Future<void> showInfoDialog(
    BuildContext context, {
    required String title,
    required String message,
    String actionLabel = 'OK',
  }) {
    return digit_popup.showCustomPopup(
      context: context,
      builder: (ctx) => digit_popup_card.Popup(
        title: title,
        description: message,
        actions: [
          digit.DigitButton(
            label: actionLabel,
            onPressed: () => Navigator.of(ctx).pop(),
            type: digit.DigitButtonType.primary,
            size: digit.DigitButtonSize.medium,
          ),
        ],
      ),
    );
  }

  static void showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      ),
    );
  }
}
