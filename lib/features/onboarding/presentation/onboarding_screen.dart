import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/locale_provider.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../l10n/app_localizations.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  static const _onboardingKey = 'onboarding_complete';
  final _controller = PageController();
  int _pageIndex = 0;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
    if (mounted) context.go('/');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _finish,
                child: Text(strings.skip),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (value) => setState(() => _pageIndex = value),
                children: [
                  _OnboardingPage(
                    title: strings.onboardingTitle1,
                    subtitle: strings.selectLanguage,
                    child: _LanguageSelector(
                      strings: strings,
                      onSelect: (code) =>
                          ref.read(localeProvider.notifier).setLocale(code),
                    ),
                  ),
                  _OnboardingPage(
                    title: strings.onboardingTitle2,
                    subtitle: strings.onboardingTitle3,
                  ),
                  _OnboardingPage(
                    title: strings.onboardingTitle3,
                    subtitle: strings.onboardingTitle2,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: PrimaryButton(
                label: strings.onboardingCta,
                icon: Icons.arrow_forward,
                onPressed: _pageIndex == 2
                    ? _finish
                    : () => _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.title,
    required this.subtitle,
    this.child,
  });

  final String title;
  final String subtitle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (child != null) ...[
            const SizedBox(height: 24),
            child!,
          ],
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  const _LanguageSelector({required this.onSelect, required this.strings});

  final void Function(String code) onSelect;
  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _LanguageChip(label: strings.languageRu, code: 'ru', onSelect: onSelect),
        const SizedBox(width: 12),
        _LanguageChip(label: strings.languageKy, code: 'ky', onSelect: onSelect),
      ],
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.label,
    required this.code,
    required this.onSelect,
  });

  final String label;
  final String code;
  final void Function(String code) onSelect;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: () => onSelect(code),
    );
  }
}
