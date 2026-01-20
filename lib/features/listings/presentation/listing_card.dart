import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_colors.dart';
import '../data/listing_model.dart';

class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
  });

  final Listing listing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.decimalPattern();
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                height: 72,
                width: 72,
                decoration: BoxDecoration(
                  color: AppColors.sand.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                  image: listing.photos.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(listing.photos.first),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: listing.photos.isEmpty
                    ? const Icon(Icons.pets, color: AppColors.deepGreen)
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${listing.animalType} · ${listing.breed}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${listing.region}, ${listing.settlement}',
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(color: AppColors.neutralGray),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${formatter.format(listing.priceKgs)} KGS',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
