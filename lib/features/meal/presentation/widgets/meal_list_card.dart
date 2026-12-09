import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../../../core/utils/padding_extension.dart';
import '../../../../core/utils/radius_extension.dart';
import '../../../../core/utils/sized_box_extension.dart';
import '../../domain/entities/meal_entity.dart';

class MealListCard extends StatelessWidget {
  final MealEntity meal;
  final VoidCallback onTap;

  const MealListCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      borderRadius: 20.br,
      clipBehavior: Clip.antiAlias,
      shape: null,
      child: InkWell(
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: 20.br,
            border: Border.all(color: AppColors.borderColor, width: 0.8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SizedBox(
                  width: double.infinity,
                  child: _MealImage(imageUrl: meal.imageUrl),
                ),
              ),

              Padding(
                padding: 12.p,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      meal.tag,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                      ),
                    ),

                    6.hs,

                    Text(
                      meal.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: colors.onSurface,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        height: 1.3,
                      ),
                    ),

                    12.hs,

                    Wrap(
                      spacing: 12,
                      runSpacing: 6,
                      children: [
                        _MealInfo(
                          icon: Icons.local_fire_department_outlined,
                          value: '${meal.kcal} ${context.l10n.unitKcal}',
                          iconColor: Colors.orange,
                        ),
                        _MealInfo(
                          icon: Icons.access_time_rounded,
                          value:
                              '${meal.timeMinutes} ${context.l10n.unitMinuteShort}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealImage extends StatelessWidget {
  final String imageUrl;

  const _MealImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    if (imageUrl.trim().isEmpty) {
      return const _ImagePlaceholder();
    }

    return Image.network(
      imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) {
          return child;
        }

        return const _ImagePlaceholder();
      },
      errorBuilder: (context, error, stackTrace) {
        return const _ImagePlaceholder();
      },
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      color: colors.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.restaurant_rounded,
        size: 36,
        color: colors.onSurfaceVariant,
      ),
    );
  }
}

class _MealInfo extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color? iconColor;

  const _MealInfo({required this.icon, required this.value, this.iconColor});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: iconColor ?? color),

        4.ws,

        Text(
          value,
          style: AppTextStyles.bodySmall.copyWith(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
