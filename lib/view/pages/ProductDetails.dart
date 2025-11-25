import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/constant/AppColors.dart';
import 'package:ecommerce_app/model/item_model.dart';
import 'package:ecommerce_app/product_details.cubit/product_details_cubit.dart';
import 'package:ecommerce_app/view/widgets/counter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetails extends StatelessWidget {
  final String itemid;

  const ProductDetails({super.key, required this.itemid});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProductDetailsCubit>(
    
    );
    final size = MediaQuery.of(context).size;

    return BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
      bloc: BlocProvider.of<ProductDetailsCubit>(context),
      buildWhen: (previous, current) =>
          current is ProductDetailsLoaded ||
          current is ProductDetailsError ||
          current is ProductDetailsLoading,
      builder: (context, state) {
        if (state is ProductDetailsLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (state is ProductDetailsError) {
          return Scaffold(body: Center(child: Text(state.message)));
        } else if (state is ProductDetailsLoaded) {
          final item = state.item;

          return Scaffold(
            backgroundColor: Colors.white,
            extendBodyBehindAppBar: true,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text(
                item.title,
                style: const TextStyle(color: Colors.white),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  onPressed: () {},
                  icon:  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
            body: SingleChildScrollView(
              child: Stack(
                children: [
                  CachedNetworkImage(
                    imageUrl: item.image,
                    height: size.height * 0.50,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: size.height * 0.50,
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.broken_image, size: 40),
                  ),

                  // ======= تفاصيل المنتج =======
                  Padding(
                    padding: EdgeInsets.only(top: size.height * 0.42),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: const BoxDecoration(
                        color: AppColors.backgroundColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: Offset(0, -3),
                          ),
                        ],
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.title,
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: 150,
                                  child:
                                      BlocBuilder<
                                        ProductDetailsCubit,
                                        ProductDetailsState
                                      >(
                                        bloc:
                                            BlocProvider.of<
                                              ProductDetailsCubit
                                            >(context),
                                        buildWhen: (previous, current) =>
                                            current is ProductDetailsLoaded ||
                                            current is QuantityLoaded,
                                        builder: (context, state) {
                                          final cubit =
                                              BlocProvider.of<
                                                ProductDetailsCubit
                                              >(context);
                                          final quantity =
                                              (state is QuantityLoaded)
                                              ? state.quantity
                                              : cubit.getQuantity(item.id);

                                          return CounterWidget(
                                            value: quantity,
                                            itemid: item.id,
                                            cubit: cubit,
                                          );
                                        },
                                      ),
                                ),
                              ],
                            ),

                            // 🔹 التقييم
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber),
                                const SizedBox(width: 5),
                                Text(
                                  item.rating.toString(),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            const Text(
                              "Size",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),

                            BlocBuilder<
                              ProductDetailsCubit,
                              ProductDetailsState
                            >(
                              bloc: cubit,
                              buildWhen: (previous, current) =>
                                  current is SizeSelected,
                              builder: (context, state) {
                                String? selectedSize;
                                if (state is SizeSelected) {
                                  selectedSize = state.size.name;
                                }

                                return Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: ItemSize.values
                                      .map(
                                        (size) => InkWell(
                                          onTap: () {
                                            cubit.selectsize(size);
                                          },
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 200,
                                            ),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: selectedSize == size.name
                                                  ? AppColors.primaryColor
                                                  : Colors.grey[300],
                                              boxShadow:
                                                  selectedSize == size.name
                                                  ? [
                                                      BoxShadow(
                                                        color: Colors.amber
                                                            .withOpacity(0.4),
                                                        blurRadius: 10,
                                                      ),
                                                    ]
                                                  : [],
                                            ),
                                            padding: const EdgeInsets.all(20),
                                            child: Text(
                                              size.name.toUpperCase(),
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w500,
                                                color: selectedSize == size.name
                                                    ? Colors.white
                                                    : Colors.black,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                      .toList(),
                                );
                              },
                            ),

                            const SizedBox(height: 20),

                            Text(
                              item.description.isNotEmpty
                                  ? item.description
                                  : "لا توجد تفاصيل متاحة.",
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.black87,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 24),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Text.rich(
                                  TextSpan(
                                    children: [
                                      const TextSpan(
                                        text: "\$  ",
                                        style: TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "${item.price} ",
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                BlocBuilder<
                                  ProductDetailsCubit,
                                  ProductDetailsState
                                >(
                                  bloc: cubit,
                                  buildWhen: (previous, current) =>
                                      current is CartAdded ||
                                      current is ProductAddingToCart,
                                  builder: (context, state) {
                                    final isLoading =
                                        state is ProductAddingToCart;

                                    return ElevatedButton(
                                      onPressed: isLoading
                                          ? null
                                          : () {
                                              if (cubit.selectedSize != null) {
                                                cubit.addToCart(
                                                  item.id,
                                                  context,
                                                  
                                                  
                                                );
                                              } else {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      'يرجى تحديد حجم المنتج',
                                                    ),
                                                    backgroundColor: Colors.red,
                                                    duration: Duration(
                                                      seconds: 2,
                                                    ),
                                                  ),
                                                );
                                              }
                                            },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primaryColor,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                          vertical: 14,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      child: isLoading
                                          ? const SizedBox(
                                              width: 24,
                                              height: 24,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.shopping_bag_rounded,
                                                  size: 24,
                                                  color: Colors.white,
                                                ),
                                                SizedBox(width: 12),
                                                Text(
                                                  "Add to Cart",
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // لو مفيش أي حالة من الحالات فوق
        return const Scaffold(body: Center(child: Text('No data available')));
      },
    );
  }
}
