import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/controller/Home/home_cubit.dart';
import 'package:ecommerce_app/controller/favorites/fav_cubit.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ItemWidget extends StatelessWidget {
  final ItemModel itemmodel;

  const ItemWidget({super.key, required this.itemmodel});

  @override
  Widget build(BuildContext context) {
    final homeCubit = BlocProvider.of<HomeCubit>(context);

    return Container(
      margin: const EdgeInsets.all(6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: itemmodel.image,
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 150,
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.broken_image, size: 40),
                ),
              ),
              Positioned(
                top: 8.0,
                right: 8.0,
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white54,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: BlocBuilder<HomeCubit, HomeState>(
                      bloc: homeCubit,
                      buildWhen: (previous, current) =>
                          (current is SetFavoritesSuccess &&
                              current.productId == itemmodel.id) ||
                          (current is SetFavoritesError &&
                              current.productId == itemmodel.id) ||
                          (current is SetFavoritesLoading &&
                              current.productId == itemmodel.id),
                              
                    builder: (context, state) {
                      if (state is SetFavoritesLoading) {
                        return const CircularProgressIndicator.adaptive();
                      } else if (state is SetFavoritesSuccess) {
                        return state.isFavorite
                            ? InkWell(
                                onTap: () async =>
                                    await homeCubit.setFavorite(itemmodel),
                                child: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                ),
                              )
                            : InkWell(
                                onTap: () async =>
                                    await homeCubit.setFavorite(itemmodel),
                                child: const Icon(
                                  Icons.favorite_border,
                                ),
                              );
                      }
                      return InkWell(
                        onTap: () async =>
                            await homeCubit.setFavorite(itemmodel),
                        child: itemmodel.isFavorite
                            ? const Icon(
                                Icons.favorite,
                                color: Colors.red,
                              )
                            : const Icon(
                                Icons.favorite_border,
                              ),

                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            itemmodel.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            itemmodel.category,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodySmall!.copyWith(color: Colors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            '\$${itemmodel.price}',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.orange[700],
            ),
          ),
        ],
      ),
    );
  }
}
