import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../../../core/utils/radius_extension.dart';
import '../../../../core/utils/sized_box_extension.dart';
import '../../domain/entities/meal_entity.dart';
import '../bloc/all_meals/all_meals_bloc.dart';
import '../widgets/meal_list_card.dart';
import '../widgets/meals_shimmer.dart';

class AllMealsPage extends StatefulWidget {
  final ValueChanged<MealEntity> onRecipePressed;

  const AllMealsPage({super.key, required this.onRecipePressed});

  @override
  State<AllMealsPage> createState() => _AllMealsPageState();
}

class _AllMealsPageState extends State<AllMealsPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _refreshMeals() async {
    final bloc = context.read<AllMealsBloc>();

    if (bloc.isClosed) return;

    var requestStarted = bloc.state.isLoading || bloc.state.isRefreshing;

    final completion = bloc.stream.firstWhere((state) {
      if (state.isLoading || state.isRefreshing) {
        requestStarted = true;
      }

      return requestStarted &&
          !state.isLoading &&
          !state.isRefreshing &&
          (state.isSuccess || state.isFailure);
    });

    if (!requestStarted) {
      bloc.add(const AllMealsRequested());
    }

    try {
      await completion;
    } on StateError {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,

      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.l10n.allMealsTitle,
          style: AppTextStyles.h2.copyWith(
            color: colors.onSurface,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        top: false,
        child: BlocConsumer<AllMealsBloc, AllMealsState>(
          listenWhen: (previous, current) {
            return !previous.refreshFailed && current.refreshFailed;
          },
          listener: (context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.l10n.allMealsLoadError)),
            );
          },
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: _buildSearchField(context, state),
                ),

                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: _refreshMeals,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final width = constraints.maxWidth;

                        final textScale =
                            MediaQuery.textScalerOf(context).scale(14) / 14;

                        final crossAxisCount = width < 340 || textScale > 1.4
                            ? 1
                            : width >= 700
                            ? 3
                            : 2;

                        final mainAxisExtent =
                            (crossAxisCount == 1 ? 320.0 : 245.0) +
                            (textScale > 1 ? (textScale - 1) * 130 : 0.0);

                        return CustomScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          slivers: _buildSlivers(
                            context,
                            state,
                            crossAxisCount,
                            mainAxisExtent,
                          ),
                        );
                      },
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

  Widget _buildSearchField(BuildContext context, AllMealsState state) {
    final colors = Theme.of(context).colorScheme;

    return TextField(
      controller: _searchController,
      textInputAction: TextInputAction.search,
      style: AppTextStyles.bodySmall.copyWith(
        color: colors.onSurface,
        fontSize: 14,
      ),
      onChanged: (value) {
        context.read<AllMealsBloc>().add(AllMealsSearchChanged(value));
      },
      onSubmitted: (_) {
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(
        hintText: context.l10n.allMealsSearchHint,
        hintStyle: AppTextStyles.bodySmall.copyWith(
          color: colors.onSurfaceVariant,
          fontSize: 14,
        ),

        prefixIcon: Icon(
          Icons.search_rounded,
          size: 22,
          color: colors.onSurfaceVariant,
        ),

        suffixIcon: state.searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();

                  context.read<AllMealsBloc>().add(
                    const AllMealsSearchChanged(''),
                  );
                },
                icon: Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: colors.onSurfaceVariant,
                ),
              )
            : null,

        filled: true,
        fillColor: colors.surface,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius: 16.br,
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: 16.br,
          borderSide: const BorderSide(color: AppColors.borderColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: 16.br,
          borderSide: const BorderSide(color: AppColors.primary, width: 1),
        ),
      ),
    );
  }

  List<Widget> _buildSlivers(
    BuildContext context,
    AllMealsState state,
    int crossAxisCount,
    double mainAxisExtent,
  ) {
    if (state.status == AllMealsStatus.initial || state.isLoading) {
      return [_buildLoadingGrid(crossAxisCount, mainAxisExtent)];
    }

    if (state.isFailure) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _buildMessage(
            context,
            icon: Icons.cloud_off_outlined,
            message: context.l10n.allMealsLoadError,
            showRetry: true,
          ),
        ),
      ];
    }

    if (state.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _buildMessage(
            context,
            icon: Icons.restaurant_outlined,
            message: context.l10n.allMealsEmpty,
          ),
        ),
      ];
    }

    final meals = state.filteredMeals;

    if (meals.isEmpty) {
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: _buildMessage(
            context,
            icon: Icons.search_off_rounded,
            message: context.l10n.allMealsNoResults,
          ),
        ),
      ];
    }

    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          child: Text(
            context.l10n.allMealsSubtitle,
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),

      _buildMealsGrid(meals, crossAxisCount, mainAxisExtent),
    ];
  }

  Widget _buildMealsGrid(
    List<MealEntity> meals,
    int crossAxisCount,
    double mainAxisExtent,
  ) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
          mainAxisExtent: mainAxisExtent,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          final meal = meals[index];

          return MealListCard(
            key: ValueKey(meal.id),
            meal: meal,
            onTap: () {
              FocusScope.of(context).unfocus();

              widget.onRecipePressed(meal);
            },
          );
        }, childCount: meals.length),
      ),
    );
  }

  Widget _buildLoadingGrid(int crossAxisCount, double mainAxisExtent) {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
          mainAxisExtent: mainAxisExtent,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          return const MealsShimmer();
        }, childCount: 6),
      ),
    );
  }

  Widget _buildMessage(
    BuildContext context, {
    required IconData icon,
    required String message,
    bool showRetry = false,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 38, color: AppColors.primary),
            ),

            20.hs,

            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: colors.onSurfaceVariant,
                fontSize: 15,
                height: 1.5,
              ),
            ),

            if (showRetry) ...[
              20.hs,

              TextButton(
                onPressed: () {
                  context.read<AllMealsBloc>().add(const AllMealsRequested());
                },
                child: Text(
                  context.l10n.allMealsRetry,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
