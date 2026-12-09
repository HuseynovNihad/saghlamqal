import 'package:flutter/material.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../../../core/utils/radius_extension.dart';
import '../../../../core/utils/sized_box_extension.dart';
import '../../domain/entities/meal_entity.dart';
import '../widgets/circle_button.dart';
import '../widgets/recipe_divider.dart';
import '../widgets/section_title.dart';
import '../widgets/stats_row.dart';

class RecipePage extends StatelessWidget {
  final MealEntity meal;
  final bool isMealOfTheDay;

  const RecipePage({
    super.key,
    required this.meal,
    this.isMealOfTheDay = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),

                  const SizedBox(height: 18),

                  _buildMainStats(context),

                  const SizedBox(height: 12),

                  _buildMacroStats(context),

                  const SizedBox(height: 24),

                  const RecipeDivider(),

                  const SizedBox(height: 24),

                  _buildIngredients(context),

                  const SizedBox(height: 28),

                  _buildSteps(context),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: Colors.white,
      elevation: 0,
      leading: CircleButton(
        onTap: () {
          Navigator.of(context).pop();
        },
        child: const Icon(
          Icons.arrow_back_ios_new,
          size: 16,
          color: Colors.black87,
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Stack(
          fit: StackFit.expand,
          children: [
            _buildMealImage(),

            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black54],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMealImage() {
    if (meal.imageUrl.trim().isEmpty) {
      return _buildImagePlaceholder();
    }

    return Image.network(
      meal.imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) {
          return child;
        }

        return _buildImagePlaceholder();
      },
      errorBuilder: (context, error, stackTrace) {
        return _buildImagePlaceholder();
      },
    );
  }

  Widget _buildImagePlaceholder() {
    return Container(
      color: Colors.grey.shade100,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant_rounded,
        size: 48,
        color: Colors.grey.shade400,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final tag = isMealOfTheDay
        ? context.l10n.homeMealOfTheDayUpper
        : meal.tag.trim().isNotEmpty
        ? meal.tag.toUpperCase()
        : context.l10n.homeHealthyMeals;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tag,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
            fontSize: 10,
            letterSpacing: 1.1,
          ),
        ),

        8.hs,

        Text(
          meal.title,
          style: AppTextStyles.h2.copyWith(
            fontWeight: FontWeight.w700,
            height: 1.25,
          ),
        ),

        8.hs,

        Text(
          meal.description,
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.grey.shade600,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildMainStats(BuildContext context) {
    return StatsRow(
      cells: [
        StatCell(
          label: context.l10n.nutritionEnergyUpper,
          value: '${meal.kcal}',
          unit: context.l10n.unitKcal,
        ),
        StatCell(
          label: context.l10n.nutritionDurationUpper,
          value: '${meal.timeMinutes}',
          unit: context.l10n.unitMinuteShort,
        ),
        StatCell(
          label: context.l10n.nutritionServingUpper,
          value: '${meal.servings}',
          unit: context.l10n.unitPerson,
        ),
      ],
    );
  }

  Widget _buildMacroStats(BuildContext context) {
    return StatsRow(
      cells: [
        StatCell(
          label: context.l10n.nutritionProteinUpper,
          value: '${meal.protein}',
          unit: context.l10n.unitGram,
        ),
        StatCell(
          label: context.l10n.nutritionCarbohydrateUpper,
          value: '${meal.carbs}',
          unit: context.l10n.unitGram,
        ),
        StatCell(
          label: context.l10n.nutritionFatUpper,
          value: '${meal.fat}',
          unit: context.l10n.unitGram,
        ),
      ],
    );
  }

  Widget _buildIngredients(BuildContext context) {
    if (meal.ingredients.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          icon: AppAssets.ingredient,
          label: context.l10n.homeIngredients,
        ),

        12.hs,

        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor, width: 0.8),
            borderRadius: 16.br,
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: List.generate(meal.ingredients.length, (i) {
              final ingredient = meal.ingredients[i];
              final isEven = i % 2 == 0;

              return Container(
                color: isEven ? Colors.white : Colors.grey.shade50,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Text(
                        ingredient.name,
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          border: Border.all(
                            color: AppColors.borderColor,
                            width: 0.5,
                          ),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          ingredient.amount,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildSteps(BuildContext context) {
    if (meal.steps.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          icon: AppAssets.list,
          label: context.l10n.homePreparationSteps,
        ),

        12.hs,

        Column(
          children: List.generate(meal.steps.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        meal.steps[i],
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: 13.5,
                          color: Colors.black87,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}
