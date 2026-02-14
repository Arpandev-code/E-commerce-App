import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/cubits/carousel_cubit.dart';
import '../../cart/bloc/cart_bloc.dart';
import '../bloc/product_detail_cubit.dart';
import '../data/models/product_model.dart';
import '../widgets/detail_image_gallery.dart';
import '../widgets/detail_product_info.dart';
import '../widgets/detail_bottom_bar.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductDetailCubit()),
        BlocProvider(create: (_) => CarouselCubit()),
      ],
      child: _ProductDetailBody(product: product),
    );
  }
}

class _ProductDetailBody extends StatelessWidget {
  final ProductModel product;

  const _ProductDetailBody({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<CartBloc, CartState>(
        listenWhen: (previous, current) => current is CartActionState,
        listener: (context, state) {
          if (state is CartAdditionSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Added to cart!'),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                action: SnackBarAction(
                  label: 'View Cart',
                  textColor: Colors.white,
                  onPressed: () => Get.toNamed(AppRoutes.cart),
                ),
              ),
            );
          }
        },
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DetailImageGallery(product: product),
              DetailProductInfo(product: product),
              DetailBottomBar(product: product),
            ],
          ),
        ),
      ),
    );
  }
}
