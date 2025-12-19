import 'package:flutter/material.dart';

import '../../../../core/constants/colors.dart';

class SsoProvider extends StatelessWidget {
  final bool enabled;
  final ValueChanged<String> onChanged;

  const SsoProvider({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: 'google',
      items: const [
        DropdownMenuItem(value: 'google', child: Text('Google')),
        DropdownMenuItem(value: 'microsoft', child: Text('Microsoft')),
      ],
      onChanged: enabled ? (v) => onChanged(v ?? 'google') : null,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.backgroundForTextField,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
