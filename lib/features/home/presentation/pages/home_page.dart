import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// ======================================================
// CORE
// ======================================================

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/l10n/localization_extension.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/router/recipe_route_extra.dart';
import '../../../../core/utils/sized_box_extension.dart';

// ======================================================
// ACTIVITY
// ======================================================

import '../../../activity/presentation/bloc/activity_bloc.dart';
import '../../../activity/presentation/bloc/activity_event.dart';
import '../../../activity/presentation/pages/activity_page.dart';
import '../../../activity/presentation/widgets/activity_summary_card.dart';

// ======================================================
// AUTH
// ======================================================

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

// ======================================================
// MEAL
// ======================================================

import '../../../meal/presentation/bloc/meal_of_the_day/meal_of_the_day_bloc.dart';
import '../../../meal/presentation/widgets/meal_of_the_day_card.dart';

// ======================================================
// WATER REMINDER
// ======================================================

import '../../../water_reminder/presentation/widgets/water_reminder_card.dart';

// ======================================================
// HOME
// ======================================================

import '../bloc/home_bloc.dart';
import '../widgets/daily_goal_card.dart';
import '../widgets/guest_preview_section.dart';
import '../widgets/hydration_card.dart';
import '../widgets/photo_scan_cta_button.dart';
import '../widgets/recent_products_section.dart';

// ======================================================
// HOME PAGE
// ======================================================

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // ==================================================
        // HOME BLOC
        // ==================================================
        BlocProvider<HomeBloc>.value(value: AppRouter.homeBloc),

        // ==================================================
        // ACTIVITY BLOC
        // ==================================================
        BlocProvider<ActivityBloc>(create: (_) => sl<ActivityBloc>()),

        // ==================================================
        // MEAL OF THE DAY BLOC
        // ==================================================
        BlocProvider<MealOfTheDayBloc>(
          create: (_) =>
              sl<MealOfTheDayBloc>()..add(const MealOfTheDayRequested()),
        ),
      ],
      child: const _HomeView(),
    );
  }
}

// ======================================================
// HOME VIEW
// ======================================================

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  // ======================================================
  // INIT STATE
  // ======================================================

  @override
  void initState() {
    super.initState();

    // ==================================================
    // LOAD HOME DATA
    // ==================================================

    context.read<HomeBloc>().add(const HomeStarted());

    // ==================================================
    // LOAD ACTIVITY FOR AUTHENTICATED USER
    // ==================================================

    final authState = context.read<AuthBloc>().state;

    if (authState is AuthAuthenticated) {
      _loadActivity();
    }
  }

  // ======================================================
  // LOAD ACTIVITY
  // ======================================================

  void _loadActivity() {
    context.read<ActivityBloc>().add(const ActivityStarted());
  }

  // ======================================================
  // AUTH STATE CHANGED
  // ======================================================

  void _onAuthChanged(BuildContext context, AuthState authState) {
    if (authState is AuthAuthenticated) {
      context.read<HomeBloc>().add(const HomeStarted());

      _loadActivity();

      context.read<MealOfTheDayBloc>().add(const MealOfTheDayRequested());
    }
  }

  // ======================================================
  // OPEN ACTIVITY PAGE
  // ======================================================

  Future<void> _openActivityPage() async {
    final activityBloc = context.read<ActivityBloc>();

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider<ActivityBloc>.value(
          value: activityBloc,
          child: const ActivityPage(),
        ),
      ),
    );
  }

  // ======================================================
  // OPEN ALL MEALS PAGE
  // ======================================================

  void _openAllMealsPage() {
    context.push(AppRoutes.allMeals);
  }

  // ======================================================
  // BUILD
  // ======================================================

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            previous is! AuthAuthenticated && current is AuthAuthenticated,
        listener: _onAuthChanged,
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, authState) {
            // ==========================================
            // AUTH STATUS
            // ==========================================

            final isLoggedIn = authState is AuthAuthenticated;

            final name = isLoggedIn ? authState.user.firstName : null;

            // ==========================================
            // HOME STATE
            // ==========================================

            return BlocBuilder<HomeBloc, HomeState>(
              builder: (context, homeState) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ==================================
                      // HEADER
                      // ==================================
                      _Header(name: name),

                      24.hs,

                      // ==================================
                      // PHOTO SCAN CTA
                      // ==================================
                      PhotoScanCtaButton(
                        onTap: () async {
                          await context.push(AppRoutes.photoScan);

                          if (context.mounted) {
                            context.read<HomeBloc>().add(
                              const HomeRefreshRecent(),
                            );
                          }
                        },
                      ),

                      16.hs,

                      // ==================================
                      // GUEST / AUTH CONTENT
                      // ==================================
                      if (!isLoggedIn) ...[
                        // ================================
                        // GUEST PREVIEW
                        // ================================
                        const GuestPreviewSection(),
                      ] else ...[
                        // ================================
                        // DAILY NUTRITION GOAL
                        // ================================
                        DailyGoalCard(state: homeState),

                        16.hs,

                        // ================================
                        // ACTIVITY / PEDOMETER
                        // ================================
                        ActivitySummaryCard(onTap: _openActivityPage),

                        16.hs,

                        // ================================
                        // WATER REMINDER
                        // ================================
                        const WaterReminderCard(),

                        16.hs,

                        // ================================
                        // HYDRATION
                        // ================================
                        HydrationCard(state: homeState),

                        16.hs,

                        // ================================
                        // RECENT PRODUCTS
                        // ================================
                        RecentProductsSection(state: homeState),
                      ],

                      16.hs,

                      // ==================================
                      // HEALTHY MEALS SECTION
                      // ==================================
                      _MealsSectionHeader(onTap: _openAllMealsPage),

                      4.hs,

                      // ==================================
                      // MEAL OF THE DAY
                      // ==================================
                      MealOfTheDayCard(
                        onRecipePressed: (meal) {
                          context.push(
                            AppRoutes.recipe,
                            extra: RecipeRouteExtra(
                              meal: meal,
                              isMealOfTheDay: true,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// ======================================================
// HOME HEADER
// ======================================================

class _Header extends StatelessWidget {
  final String? name;

  const _Header({this.name});

  // ======================================================
  // GREETING
  // ======================================================

  String _getGreeting(BuildContext context) {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return context.l10n.homeGreetingMorning;
    }

    if (hour < 17) {
      return context.l10n.homeGreetingAfternoon;
    }

    return context.l10n.homeGreetingEvening;
  }

  // ======================================================
  // BUILD
  // ======================================================

  @override
  Widget build(BuildContext context) {
    final greeting = _getGreeting(context);

    final displayName = name?.trim().isNotEmpty == true
        ? name!.trim()
        : context.l10n.homeGuest;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: AppTextStyles.h3.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.15,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(text: '$greeting,\n'),
              TextSpan(text: displayName),
            ],
          ),
        ),

        6.hs,

        Text(
          context.l10n.homeTodayStoryReady,
          style: AppTextStyles.bodySmall.copyWith(color: Colors.grey.shade600),
        ),
      ],
    );
  }
}

// ======================================================
// MEALS SECTION HEADER
// ======================================================

class _MealsSectionHeader extends StatelessWidget {
  final VoidCallback onTap;

  const _MealsSectionHeader({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            context.l10n.homeHealthyMeals,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),

        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.allMealsTitle,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),

              4.ws,

              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
