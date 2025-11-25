import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/favorite_cubit/favorite_cubit.dart';
import 'package:ecommerce_app/view/pages/ProductDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<FavoriteCubit>();

    /// تحميل البيانات أول ما الصفحة تفتح
    WidgetsBinding.instance.addPostFrameCallback((_) {
      cubit.getFavorites();
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites"), centerTitle: true),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          if (state is SetFavoriteLoading || state is RemoveFavoriteLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SetFavoriteError) {
            return Center(child: Text(state.message));
          }

          if (state is SetFavoriteSuccess) {
            final items = state.items;

            if (items.isEmpty) {
              return const Center(child: Text("No favorites yet"));
            }

            return RefreshIndicator(
              onRefresh: () => cubit.getFavorites(),
              child: ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final product = items[index];
              
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator
                              .of(context,rootNavigator: true)
                              .pushNamed(
                                App_routes.productDetails,
                                arguments: product.id.toString(),
                              
                              );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            ListTile(
                              leading: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Colors.grey,
                                      blurRadius: 6,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: CachedNetworkImage(
                                  imageUrl: product.image,
                                  height: 50,
                                  width: 50,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              title: Text(product.title),
                              subtitle: Text("\$${product.description}"),
                              
                            
                              
                              trailing: IconButton(
                                icon: const Icon(Icons.favorite, color: Colors.red),
                                onPressed: () {
                                  cubit.removeFavorite(product.id);
                                },
                              ),
                            ),
                            Text("${product.price} \$", style: const TextStyle(fontWeight: FontWeight.bold),),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
