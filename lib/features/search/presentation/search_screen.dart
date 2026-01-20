import 'package:flutter/material.dart';

import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return AppScaffold(
      title: strings.search,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(hintText: strings.search),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: Text(
                  strings.filters,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
