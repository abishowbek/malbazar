import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/presentation/sign_in_sheet.dart';
import '../../listings/presentation/listing_card.dart';
import '../data/favorites_repository.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppLocalizations.of(context);
    final authState = ref.watch(authStateProvider);
    final user = authState.asData?.value;

    if (user == null) {
      return AppScaffold(
        title: strings.favorites,
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              EmptyState(message: strings.favoritesHint, icon: Icons.favorite),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  builder: (context) => const SignInSheet(),
                ),
                child: Text(strings.signIn),
              ),
            ],
          ),
        ),
      );
    }

    final favoritesStream = ref.watch(favoritesStreamProvider(user.uid));

    return AppScaffold(
      title: strings.favorites,
      body: favoritesStream.when(
        data: (listings) {
          if (listings.isEmpty) {
            return EmptyState(message: strings.noListings);
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: listings.length,
            itemBuilder: (context, index) {
              final listing = listings[index];
              return ListingCard(
                listing: listing,
                onTap: () => context.push('/listing/${listing.id}'),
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
