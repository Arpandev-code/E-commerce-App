import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../common/themes/app_colors.dart';
import '../../../common/themes/app_text_styles.dart';
import '../../../common/widgets/loading/loading_indicator.dart';
import '../../../common/widgets/display/empty_state_widget.dart';
import '../../../common/widgets/error/error_widget.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/string_constants.dart';
import '../../../core/utils/debouncer.dart';
import '../bloc/products_bloc.dart';
import '../widgets/search_results_view.dart';

class ProductSearchScreen extends StatelessWidget {
  const ProductSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scoped ProductsBloc for search — does not pollute the global products state
    return BlocProvider(
      create: (_) => ProductsBloc()..add(ProductsSearchCleared()),
      child: const _ProductSearchBody(),
    );
  }
}

class _ProductSearchBody extends StatefulWidget {
  const _ProductSearchBody();

  @override
  State<_ProductSearchBody> createState() => _ProductSearchBodyState();
}

class _ProductSearchBodyState extends State<_ProductSearchBody> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocus;
  late final Debouncer _debouncer;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchFocus = FocusNode();
    _debouncer = Debouncer(delay: AppConstants.searchDebounce);
    // Auto-focus search field when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  void _onQueryChanged(String query) {
    _debouncer.run(() {
      context.read<ProductsBloc>().add(
        ProductsSearchQueryChanged(query: query),
      );
    });
  }

  void _onQuerySubmitted(String query) {
    _debouncer.cancel();
    _searchFocus.unfocus();
    context.read<ProductsBloc>().add(ProductsSearchQueryChanged(query: query));
  }

  void _onClear() {
    _searchController.clear();
    _debouncer.cancel();
    _searchFocus.requestFocus();
    context.read<ProductsBloc>().add(ProductsSearchCleared());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button and search field
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  bottom: BorderSide(color: AppColors.border, width: 0.5),
                ),
              ),
              child: Column(
                children: [
                  // Back button row
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back, size: 24.sp),
                          onPressed: () => Get.back(),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          style: IconButton.styleFrom(
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Search field
                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 12.h),
                    child: Container(
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(22.r),
                      ),
                      child: TextField(
                        controller: _searchController,
                        focusNode: _searchFocus,
                        onChanged: _onQueryChanged,
                        onSubmitted: _onQuerySubmitted,
                        style: AppTextStyles.bodyMedium,
                        decoration: InputDecoration(
                          hintText: 'Search products...',
                          hintStyle: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textHint,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            size: 22.sp,
                            color: AppColors.iconSecondary,
                          ),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(
                                    Icons.clear,
                                    size: 20.sp,
                                    color: AppColors.iconSecondary,
                                  ),
                                  onPressed: _onClear,
                                )
                              : null,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Search results or empty state
            Expanded(
              child: BlocBuilder<ProductsBloc, ProductsState>(
                builder: (context, state) {
                  if (state is ProductsSearchLoadingState) {
                    return const LoadingIndicator();
                  }
                  if (state is ProductsSearchLoadedState) {
                    return SearchResultsView(
                      results: state.results,
                      total: state.total,
                    );
                  }
                  if (state is ProductsSearchEmptyState) {
                    return EmptyStateWidget(
                      icon: Icons.search_off,
                      title: StringConstants.noProducts,
                      subtitle: 'Try a different search term',
                    );
                  }
                  if (state is ProductsSearchErrorState) {
                    return ErrorDisplayWidget(message: state.message);
                  }
                  // ProductsSearchInitialState - show recent searches
                  final recentSearches = state is ProductsSearchInitialState
                      ? state.recentSearches
                      : <String>[];
                  return _SearchInitialView(
                    recentSearches: recentSearches,
                    onSearchTap: (query) {
                      _searchController.text = query;
                      _onQuerySubmitted(query);
                    },
                    onClearRecent: () {
                      context.read<ProductsBloc>().add(
                        ProductsSearchClearRecent(),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Initial search view with recent searches
class _SearchInitialView extends StatelessWidget {
  final List<String> recentSearches;
  final Function(String) onSearchTap;
  final VoidCallback onClearRecent;

  const _SearchInitialView({
    required this.recentSearches,
    required this.onSearchTap,
    required this.onClearRecent,
  });

  @override
  Widget build(BuildContext context) {
    if (recentSearches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search,
              size: 64.sp,
              color: AppColors.iconSecondary.withOpacity(0.5),
            ),
            SizedBox(height: 16.h),
            Text(
              'Search for products',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent Searches', style: AppTextStyles.h6),
              TextButton(
                onPressed: onClearRecent,
                child: Text(
                  'Clear all',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ...recentSearches.map(
            (search) => ListTile(
              contentPadding: EdgeInsets.symmetric(
                horizontal: 12.w,
                vertical: 4.h,
              ),
              leading: Icon(
                Icons.history,
                color: AppColors.iconSecondary,
                size: 20.sp,
              ),
              title: Text(search, style: AppTextStyles.bodyMedium),
              trailing: Icon(
                Icons.north_west,
                size: 18.sp,
                color: AppColors.iconSecondary,
              ),
              onTap: () => onSearchTap(search),
            ),
          ),
        ],
      ),
    );
  }
}
