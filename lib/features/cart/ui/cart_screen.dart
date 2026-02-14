import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';

import '../../../common/widgets/display/empty_state_widget.dart';
import '../../../common/widgets/buttons/primary_button.dart';
import '../bloc/cart_bloc.dart';

import '../widgets/cart_header.dart';
import '../widgets/cart_location_bar.dart';
import '../widgets/cart_select_all_header.dart';
import '../widgets/cart_items_list.dart';
import 'package:get/get.dart';
import '../../../app/routes/app_routes.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CartBloc, CartState>(
      listener: (context, state) {
        if (state is CartItemRemovedState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Item removed from cart')),
          );
        }
        if (state is CartClearedState) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Cart cleared')));
        }
      },
      buildWhen: (previous, current) => current is! CartActionState,
      listenWhen: (previous, current) => current is CartActionState,
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFFF8F8F8), // Light gray background
          body: SafeArea(
            child: Column(
              children: [
                const CartHeader(),
                const CartLocationBar(),
                SizedBox(height: 16.h),
                Expanded(child: _buildBody(context, state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, CartState state) {
    if (state is CartFetchingSuccessfulState) {
      if (state.items.isEmpty) {
        return EmptyStateWidget(
          icon: Icons.shopping_cart_outlined,
          title: 'Your cart is empty',
          subtitle: 'Add items to start shopping!',
          actionLabel: 'Browse Products',
          onAction: () => Get.toNamed(AppRoutes.productList),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32.r),
            topRight: Radius.circular(32.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          children: [
            CartSelectAllHeader(
              itemCount: state.items.length,
              allItemsSelected: state.items.every((item) => item.isSelected),
            ),
            Expanded(child: CartItemsList(items: state.items)),

            // Checkout Button
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.borderLight)),
              ),
              child: PrimaryButton(
                text: 'Checkout',
                onPressed: () {},
                backgroundColor: const Color(0xFFC1DF2F), // Lime green
                textColor: Colors.black,
                height: 56.h,
              ),
            ),
          ],
        ),
      );
    }

    return const Center(child: CircularProgressIndicator());
  }
}
