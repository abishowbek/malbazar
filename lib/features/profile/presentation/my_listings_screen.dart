import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../listings/data/listings_repository.dart';
import '../../listings/presentation/listing_card.dart';

class MyListingsScreen extends ConsumerWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final user = ref.watch(authStateProvider).asData?.value;
    if (user == null) {
      return AppScaffold(
        title: strings.myListings,
        body: EmptyState(message: strings.loginToContinue),
      );
    }
    final listingsStream = ref.watch(listingsStreamProvider);
    return AppScaffold(
      title: strings.myListings,
      body: listingsStream.when(
        data: (listings) {
          final myListings =
              listings.where((listing) => listing.sellerId == user.uid).toList();
          if (myListings.isEmpty) {
            return EmptyState(message: strings.noListings);
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: myListings.length,
            itemBuilder: (context, index) {
              final listing = myListings[index];
              return Column(
                children: [
                  ListingCard(
                    listing: listing,
                    onTap: () {},
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          // Экран редактирования можно добавить позже.
                        },
                        icon: const Icon(Icons.edit),
                        label: Text(strings.editListing),
                      ),
                      const Spacer(),
                      TextButton.icon(
                        onPressed: () async {
                          await ref
                              .read(listingsRepositoryProvider)
                              .deleteListing(listing.id);
                        },
                        icon: const Icon(Icons.delete_outline),
                        label: Text(strings.deleteListing),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => EmptyState(message: error.toString()),
      ),
    );
  }
}
