import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:validators/validators.dart';

import '../l10n/shared_l10n.dart';

class PhoneField extends StatelessWidget {
  const PhoneField({required this.controller, super.key});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      autofillHints: const [AutofillHints.username],
      textDirection: TextDirection.ltr,
      decoration: InputDecoration(
        labelText: l10n.phone,
        hintText: '07701234567',
        hintTextDirection: TextDirection.ltr,
        prefixIcon: const Icon(Icons.phone_outlined),
      ),
      validator: (value) => normalizeIraqiPhone(value ?? '') == null
          ? l10n.serverError('invalid_phone')
          : null,
    );
  }
}

class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.controller,
    this.label,
    this.isNew = false,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final String? label;

  /// Whether it is being chosen now, so the length rule applies.
  final bool isNew;
  final VoidCallback? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return TextFormField(
      controller: widget.controller,
      obscureText: _hidden,
      textDirection: TextDirection.ltr,
      autofillHints: [
        if (widget.isNew) AutofillHints.newPassword else AutofillHints.password,
      ],
      onFieldSubmitted: (_) => widget.onSubmitted?.call(),
      decoration: InputDecoration(
        labelText: widget.label ?? l10n.password,
        helperText: widget.isNew ? l10n.passwordRule : null,
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          onPressed: () => setState(() => _hidden = !_hidden),
          icon: Icon(
            _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          ),
          tooltip: _hidden ? l10n.showPassword : l10n.hidePassword,
        ),
      ),
      validator: (value) {
        if ((value ?? '').isEmpty) return l10n.fieldRequired;
        if (widget.isNew && value!.length < minPasswordLength) {
          return l10n.passwordRule;
        }
        return null;
      },
    );
  }
}

/// A plain text field with the validation most forms need.
class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.controller,
    required this.label,
    this.required = false,
    this.maxLength,
    this.maxLines = 1,
    this.helper,
    this.ltr = false,
    this.keyboardType,
    this.validator,
    this.onSubmitted,
    super.key,
  });

  final TextEditingController controller;
  final String label;
  final bool required;
  final int? maxLength;
  final int maxLines;
  final String? helper;
  final bool ltr;
  final TextInputType? keyboardType;
  final String? Function(String value)? validator;

  /// What the keyboard's enter key does.
  final VoidCallback? onSubmitted;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    onFieldSubmitted: onSubmitted == null ? null : (_) => onSubmitted!(),
    maxLines: maxLines,
    keyboardType: keyboardType,
    textDirection: ltr ? TextDirection.ltr : null,
    inputFormatters: [
      if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
    ],
    decoration: InputDecoration(
      labelText: label,
      helperText: helper,
      helperMaxLines: 3,
      alignLabelWithHint: maxLines > 1,
    ),
    validator: (value) {
      final text = (value ?? '').trim();
      if (text.isEmpty) {
        return required ? SharedL10n.of(context).fieldRequired : null;
      }
      return validator?.call(text);
    },
  );
}
