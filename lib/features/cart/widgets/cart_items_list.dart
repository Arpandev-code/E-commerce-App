import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/widgets/cards/cart_item_card.dart';
import '../bloc/cart_bloc.dart';

import '../models/cart_model.dart';

/// Cart items list with selection checkboxes
class CartItemsList extends StatelessWidget {
  final List<CartModel> items;

  const CartItemsList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
      itemCount: items.length,
      separatorBuilder: (context, index) =>
          Divider(color: AppColors.surfaceLight, thickness: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        return CartItemCard(
          imageUrl: item.image,
          title: item.title,
          price: item.price,
          quantity: item.quantity,
          onQuantityChanged: (newQuantity) {
            context.read<CartBloc>().add(
              CartUpdateQuantityEvent(
                productId: item.id,
                quantity: newQuantity,
              ),
            );
          },
          onRemove: () {
            context.read<CartBloc>().add(CartRemoveEvent(productId: item.id));
          },
          isSelected: item.isSelected,
          onSelectionToggle: () {
            context.read<CartBloc>().add(
              CartToggleSelectionEvent(productId: item.id),
            );
          },
        );
      },
    );
  }
}
