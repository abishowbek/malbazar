import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class SignInSheet extends StatelessWidget {
  const SignInSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.loginToContinue,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            label: strings.signIn,
            icon: Icons.login,
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/profile/sign-in');
            },
          ),
        ],
      ),
    );
  }
}
