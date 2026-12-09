import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/padding_extension.dart';
import '../../../../core/utils/radius_extension.dart';
import '../../../../core/utils/sized_box_extension.dart';
import '../../../../shared/widgets/shimmer_box.dart';

class MealsShimmer extends StatelessWidget {
  const MealsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: 20.br,
        border: Border.all(color: AppColors.borderColor, width: 0.8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: SizedBox.expand(
              child: ShimmerBox(
                width: double.infinity,
                height: double.infinity,
                radius: 0,
              ),
            ),
          ),

          Padding(
            padding: 12.p,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(width: 60, height: 11, radius: 4),

                8.hs,

                const ShimmerBox(width: double.infinity, height: 16, radius: 4),

                6.hs,

                const ShimmerBox(width: 90, height: 16, radius: 4),

                12.hs,

                Row(
                  children: [
                    const Expanded(
                      child: ShimmerBox(
                        width: double.infinity,
                        height: 12,
                        radius: 4,
                      ),
                    ),

                    12.ws,

                    const Expanded(
                      child: ShimmerBox(
                        width: double.infinity,
                        height: 12,
                        radius: 4,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
