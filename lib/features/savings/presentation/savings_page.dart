import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/finflow_colors.dart';
import '../../../core/widgets/finflow_decorations.dart';

/// Savings & history — simplified from `savings_history/code.html`.
class SavingsPage extends StatelessWidget {
  const SavingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pad = MediaQuery.paddingOf(context);

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor: FinflowColors.surface,
          surfaceTintColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Text(
            'My Finances',
            style: GoogleFonts.notoSerif(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: FinflowColors.onSurface,
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
              color: FinflowColors.primary,
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(20 + pad.left, 8, 20 + pad.right, 120),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _GoalHero(theme: theme),
              const SizedBox(height: 28),
              Text(
                'Transaction History',
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              const _HistoryGroup(
                heading: 'Today',
                items: [
                  _HistoryItem(
                    icon: Icons.restaurant_outlined,
                    title: 'The Artisan Bistro',
                    subtitle: 'Dining',
                    amount: '-\$124.50',
                    badge: 'Pending',
                  ),
                  _HistoryItem(
                    icon: Icons.local_cafe_outlined,
                    title: 'Morning Ritual',
                    subtitle: 'Coffee',
                    amount: '-\$8.40',
                    badge: null,
                  ),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _GoalHero extends StatelessWidget {
  const _GoalHero({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FinflowColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: FinflowColors.ambientShadowStrong,
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -48,
            top: -48,
            child: IgnorePointer(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: FinflowColors.primary.withValues(alpha: 0.05),
                ),
              ),
            ),
          ),
          Positioned(
            left: -32,
            bottom: -32,
            child: IgnorePointer(
              child: Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: FinflowColors.tertiary.withValues(alpha: 0.05),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: FinflowColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.flight_takeoff, size: 18, color: FinflowColors.onSurfaceVariant),
                      const SizedBox(width: 6),
                      Text(
                        'Savings Goal',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: FinflowColors.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'European Summer',
                  style: GoogleFonts.notoSerif(
                    fontSize: 34,
                    fontWeight: FontWeight.w500,
                    color: FinflowColors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text.rich(
                  TextSpan(
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: FinflowColors.secondary,
                      fontSize: 17,
                    ),
                    children: [
                      const TextSpan(text: 'Target: '),
                      TextSpan(
                        text: '\$5,000',
                        style: GoogleFonts.notoSerif(
                          fontWeight: FontWeight.w600,
                          color: FinflowColors.onSurface,
                        ),
                      ),
                      const TextSpan(text: ' by July 2024'),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$3,200',
                      style: GoogleFonts.notoSerif(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: FinflowColors.primary,
                      ),
                    ),
                    Text(
                      '64%',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: FinflowColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: SizedBox(
                    height: 10,
                    child: Stack(
                      children: [
                        Container(color: FinflowColors.surfaceContainerHigh),
                        FractionallySizedBox(
                          widthFactor: 0.64,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: FinflowDecorations.primaryCtaGradient,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Align(
                  alignment: Alignment.centerRight,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: FinflowDecorations.primaryCtaGradient,
                      borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
                      boxShadow: [
                        BoxShadow(
                          color: FinflowColors.primaryGlow,
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(FinflowDecorations.radiusPill),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          child: Text(
                            'ADD FUNDS',
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontSize: 11,
                              letterSpacing: 2,
                              color: FinflowColors.onPrimary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryGroup extends StatelessWidget {
  const _HistoryGroup({required this.heading, required this.items});

  final String heading;
  final List<_HistoryItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 6, bottom: 10),
          child: Text(
            heading.toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 2,
              fontWeight: FontWeight.w700,
              color: FinflowColors.secondary,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: FinflowColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(FinflowDecorations.radiusSheet),
          ),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(height: 4),
                items[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _HistoryItem extends StatelessWidget {
  const _HistoryItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.badge,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: FinflowColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: FinflowColors.tertiary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Icon(icon, color: FinflowColors.tertiary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.bodyLarge),
                    Text(subtitle, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    amount,
                    style: GoogleFonts.notoSerif(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: FinflowColors.onSurface,
                    ),
                  ),
                  if (badge != null) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: FinflowColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badge!.toUpperCase(),
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 9,
                          letterSpacing: 1,
                          color: FinflowColors.secondary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
