import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class FiltersSheet extends StatelessWidget {
  const FiltersSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(strings.filters, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(hintText: strings.animalType),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(hintText: strings.region),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(hintText: strings.age),
            ),
            const SizedBox(height: 12),
            TextField(
              decoration: InputDecoration(hintText: strings.price),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(strings.save),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
