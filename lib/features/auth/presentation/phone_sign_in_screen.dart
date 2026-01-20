import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_repository.dart';

class PhoneSignInScreen extends ConsumerStatefulWidget {
  const PhoneSignInScreen({super.key});

  @override
  ConsumerState<PhoneSignInScreen> createState() => _PhoneSignInScreenState();
}

class _PhoneSignInScreenState extends ConsumerState<PhoneSignInScreen> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();
  String? _verificationId;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _sendCode() async {
    setState(() => _isLoading = true);
    await ref.read(authRepositoryProvider).verifyPhone(
      phone: _phoneController.text,
      codeSent: (verificationId) {
        setState(() {
          _verificationId = verificationId;
          _isLoading = false;
        });
      },
      onError: (error) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error.message ?? strings.authError)),
        );
      },
    );
  }

  Future<void> _confirmCode() async {
    final verificationId = _verificationId;
    if (verificationId == null) return;
    setState(() => _isLoading = true);
    try {
      await ref.read(authRepositoryProvider).signInWithSmsCode(
            verificationId: verificationId,
            smsCode: _codeController.text,
          );
      if (mounted) Navigator.of(context).pop();
    } catch (error) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(strings.signIn)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(strings.phone, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(hintText: strings.phoneHint),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: strings.signIn,
              icon: Icons.sms,
              onPressed: _isLoading ? null : _sendCode,
            ),
            const SizedBox(height: 24),
            Text(strings.smsCode, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextField(
              controller: _codeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: strings.codeHint),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: strings.save,
              icon: Icons.verified,
              onPressed: _isLoading ? null : _confirmCode,
            ),
          ],
        ),
      ),
    );
  }
}
