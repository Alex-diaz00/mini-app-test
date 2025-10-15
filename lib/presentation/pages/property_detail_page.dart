import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/di/injection.dart';
import '../bloc/property_detail/property_detail_bloc.dart';
import '../bloc/property_detail/property_detail_event.dart';
import '../bloc/property_detail/property_detail_state.dart';
import '../../l10n/app_localizations.dart';
import 'package:like_button/like_button.dart';

class PropertyDetailPage extends StatelessWidget {
  final int propertyId;

  const PropertyDetailPage({super.key, required this.propertyId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          PropertyDetailBloc(getIt(), getIt(), getIt())
            ..add(LoadPropertyDetail(propertyId)),
      child: Scaffold(
        body: BlocBuilder<PropertyDetailBloc, PropertyDetailState>(
          builder: (context, state) {
            if (state.status == PropertyDetailStatus.loading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.status == PropertyDetailStatus.failure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${AppLocalizations.of(context).errorPrefix} ${state.errorMessage}',
                      style: const TextStyle(fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<PropertyDetailBloc>().add(
                          LoadPropertyDetail(propertyId),
                        );
                      },
                      child: Text(AppLocalizations.of(context).retry),
                    ),
                  ],
                ),
              );
            }

            if (state.property == null) {
              return Center(
                child: Text(AppLocalizations.of(context).listEmpty),
              );
            }

            final property = state.property!;

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 300,
                  pinned: true,
                  leading: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: IconButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Hero(
                      tag: 'property-image-${property.id}',
                      child: CachedNetworkImage(
                        imageUrl: property.image,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: const Icon(
                            Icons.home,
                            size: 100,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          property.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.grey[600]),
                            const SizedBox(width: 4),
                            Text(
                              property.city,
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                            Spacer(),
                            BlocBuilder<
                              PropertyDetailBloc,
                              PropertyDetailState
                            >(
                              builder: (context, state) {
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: LikeButton(
                                    isLiked: state.isFavorite,
                                    size: 48,
                                    circleColor: const CircleColor(
                                      start: Color(0xfff48fb1),
                                      end: Color(0xfff06292),
                                    ),
                                    bubblesColor: const BubblesColor(
                                      dotPrimaryColor: Color(0xfff06292),
                                      dotSecondaryColor: Color(0xfff48fb1),
                                    ),
                                    likeBuilder: (bool isLiked) {
                                      return Icon(
                                        isLiked
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isLiked
                                            ? Colors.red
                                            : Colors.blue,
                                      );
                                    },
                                    onTap: (bool isLiked) async {
                                      final newLiked = !isLiked;
                                      context.read<PropertyDetailBloc>().add(
                                        const ToggleFavorite(),
                                      );
                                      return newLiked;
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.green[200]!),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.attach_money,
                                color: Colors.green[700],
                                size: 32,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '\$${property.price.toStringAsFixed(0)}${AppLocalizations.of(context).perMonth}',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          AppLocalizations.of(context).description,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          property.description,
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              context.read<PropertyDetailBloc>().add(
                                const ToggleFavorite(),
                              );
                            },
                            icon:
                                BlocBuilder<
                                  PropertyDetailBloc,
                                  PropertyDetailState
                                >(
                                  builder: (context, state) {
                                    return Icon(
                                      state.isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                    );
                                  },
                                ),
                            label:
                                BlocBuilder<
                                  PropertyDetailBloc,
                                  PropertyDetailState
                                >(
                                  builder: (context, state) {
                                    return Text(
                                      state.isFavorite
                                          ? AppLocalizations.of(
                                              context,
                                            ).removeFromFavorites
                                          : AppLocalizations.of(
                                              context,
                                            ).addToFavorites,
                                      style: const TextStyle(fontSize: 16),
                                    );
                                  },
                                ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).primaryColor,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
