import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/providers.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/sign_in_sheet.dart';
import '../../report/presentation/report_sheet.dart';
import '../data/listings_repository.dart';

class ListingDetailScreen extends ConsumerWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final String listingId;

  Future<void> _showSignIn(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const SignInSheet(),
    );
  }

  Future<void> _launchContact(
    BuildContext context,
    AppLocalizations strings,
    String url,
  ) async {
    final uri = Uri.parse(url);
    final opened =
        await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${strings.openFailed}: $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final authState = ref.watch(authStateProvider);
    final repo = ref.watch(listingsRepositoryProvider);
    return FutureBuilder(
      future: repo.fetchById(listingId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(strings.loading)),
          );
        }
        final listing = snapshot.data;
        if (listing == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(strings.noListings)),
          );
        }
        final price = NumberFormat.decimalPattern().format(listing.priceKgs);
        return AppScaffold(
          title: listing.animalType,
          actions: [
            IconButton(
              icon: const Icon(Icons.flag_outlined),
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                ),
                builder: (context) => const ReportSheet(),
              ),
            ),
          ],
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (listing.photos.isNotEmpty)
                SizedBox(
                  height: 220,
                  child: PageView(
                    children: listing.photos
                        .map(
                          (photo) => ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(photo, fit: BoxFit.cover),
                          ),
                        )
                        .toList(),
                  ),
                )
              else
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.pets, size: 64),
                ),
              const SizedBox(height: 16),
              Text(
                '${listing.breed} · ${listing.gender}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${listing.region}, ${listing.settlement}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Text(
                '$price KGS',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              _SpecRow(label: strings.age, value: listing.age),
              if (listing.weight != null)
                _SpecRow(label: strings.weight, value: listing.weight!),
              const SizedBox(height: 16),
              Text(listing.description),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final user = authState.asData?.value;
                        if (user == null) {
                          await _showSignIn(context);
                          return;
                        }
                        await _launchContact(
                          context,
                          strings,
                          'tel:${listing.sellerPhone}',
                        );
                      },
                      icon: const Icon(Icons.phone),
                      label: Text(strings.call),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final user = authState.asData?.value;
                        if (user == null) {
                          await _showSignIn(context);
                          return;
                        }
                        await _launchContact(
                          context,
                          strings,
                          'https://wa.me/${listing.sellerWhatsApp}',
                        );
                      },
                      icon: const Icon(Icons.chat),
                      label: Text(strings.whatsapp),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: Theme.of(context).textTheme.labelSmall,
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
