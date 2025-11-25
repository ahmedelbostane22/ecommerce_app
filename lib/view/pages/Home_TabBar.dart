import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/constant/App_routes.dart';
import 'package:ecommerce_app/controller/Home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:ecommerce_app/view/widgets/item_widget.dart';

class HomeTabbar extends StatelessWidget {
  const HomeTabbar({super.key});

  @override
  Widget build(BuildContext context) {
    final homeCubit = BlocProvider.of<HomeCubit>(context);
    return BlocBuilder<HomeCubit, HomeState>(
      bloc: homeCubit,
      buildWhen: (previous, current) => current is HomeLoading || current is HomeLoaded || current is HomeError,
      builder: (context, state) {
        if (state is HomeLoading) {

          return Center(child: const CircularProgressIndicator());
        } else if (state is HomeLoaded) {
          
          return SingleChildScrollView(
            child: Column(
              children: [
                FlutterCarousel.builder(
                  itemCount: state.banners.length,
                  itemBuilder:
                      (BuildContext context, int itemIndex, int pageViewIndex) {
                        final banner = state.banners[itemIndex];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: CachedNetworkImage(
                              imageUrl: state.banners[itemIndex].image,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                height: 200,
                                width: double.infinity,
                                color: Colors.grey[200],
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                height: 200,
                                color: Colors.grey[300],
                                child: const Icon(Icons.broken_image, size: 50),
                              ),
                            ),
                          ),
                        );
                      },
                  options: FlutterCarouselOptions(
                    height: 200,
                    autoPlay: true,
                    enlargeCenterPage: true,
                    viewportFraction: 0.9,
                    aspectRatio: 16 / 9,
                    initialPage: 0,
                  ),
                ),

                const SizedBox(height: 20),

                // 🔹 Title Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New arrivals',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      'View all',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.copyWith(color: Colors.grey),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // 🔹 Grid of items
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  // itemCount: state.items.length,
                  itemCount: state.products.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      
                      onTap: () =>
              
                          Navigator.of(context, rootNavigator: true).pushNamed(
                            App_routes.productDetails,
                            
                            // arguments: state.items[index].id.toString(),
                            arguments: state.products[index].id.toString(),
                          ),
                      child: SizedBox(
                        child: ItemWidget(
                          // itemmodel: state.items[index],
                          itemmodel: state.products[index],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }
        // Always return a widget if no state matches
        else if (state is HomeError) {
          return Center(child: Text('Error: ${state.message}'));
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
