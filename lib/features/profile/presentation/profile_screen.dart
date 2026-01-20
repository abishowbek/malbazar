import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/presentation/sign_in_sheet.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final authState = ref.watch(authStateProvider);
    final user = authState.asData?.value;

    return AppScaffold(
      title: strings.profile,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user?.phoneNumber ?? strings.loginToContinue,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: strings.myListings,
              icon: Icons.list,
              onPressed:
                  user == null ? () => _showSignIn(context) : () => context.push('/profile/my-listings'),
            ),
            const SizedBox(height: 16),
            if (user != null)
              PrimaryButton(
                label: strings.signOut,
                icon: Icons.logout,
                onPressed: () => ref.read(authRepositoryProvider).signOut(),
              )
            else
              PrimaryButton(
                label: strings.signIn,
                icon: Icons.login,
                onPressed: () => _showSignIn(context),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _showSignIn(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const SignInSheet(),
    );
  }
}
